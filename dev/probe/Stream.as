// Framing is separate from game values. See dev/receiver/protocol.mjs.
namespace RaceProbe {
    string receiverHost;
    const uint16 ReceiverPort = 8765;
    const uint MaxBytes = 4194304;
    // Keep the socket window small. Retain complete packets separately while
    // the receiver catches up, including the original Render and queue clocks.
    const uint MaxPendingBytes = 32 * 1024 * 1024;
    const uint MaxPendingFrames = 1024;
    array<MemoryBuffer@> pending;
    uint pendingBytes = 0;
    const uint MaxItems = 16384;
    const uint MaxObjects = 1800;
    const uint8 Missing = 1, Empty = 2, Unreadable = 3, Unsupported = 4, Excluded = 5, Limit = 6, WrongClass = 7;
    MemoryBuffer@ body;
    Net::Socket@ client;
    uint inFlight = 0, dropped = 0, objects = 0;
    uint64 nextConnect = 0, lastReply = 0;
    bool overflow = false, needsDictionary = true;
    bool prefixed = false;
    bool requested = false, configured = false;
    array<bool> selected;
    string status = "Off";

    // Read the pasted URL once at capture start. Never redirect an active
    // recording while the user is editing the setting.
    bool ConfigureReceiver(const string &in url) {
        const string prefix = "tcp://";
        const string suffix = ":" + ReceiverPort;
        if (!url.StartsWith(prefix) || !url.EndsWith(suffix) || url.Length <= prefix.Length + suffix.Length) return false;
        string host = url.SubStr(prefix.Length, url.Length - prefix.Length - suffix.Length);
        auto parts = host.Split(".");
        if (parts.Length != 4) return false;
        array<uint> octets(4);
        for (uint i = 0; i < 4; i++) {
            string part = parts[i];
            if (part.Length == 0 || part.Length > 3 || (part.Length > 1 && part[0] == 48)) return false;
            uint value = 0;
            for (uint j = 0; j < part.Length; j++) {
                uint8 digit = part[j];
                if (digit < 48 || digit > 57) return false;
                value = value * 10 + digit - 48;
            }
            if (value > 255) return false;
            octets[i] = value;
        }
        uint a = octets[0], b = octets[1];
        if (!(host == "127.0.0.1" || a == 10 || (a == 172 && b >= 16 && b <= 31)
            || (a == 192 && b == 168) || (a == 169 && b == 254)
            || (a == 100 && b >= 64 && b <= 127))) return false;
        receiverHost = host;
        return true;
    }

    void Close() {
        ResetQueues();
        if (pending.Length > 0 || inFlight > 0) {
            warn("[diagnostics] Closed with " + pending.Length + " unsent samples and " + inFlight + " unconfirmed bytes.");
            dropped += pending.Length;
        }
        pending.Resize(0);
        pendingBytes = 0;
        if (client !is null) client.Close();
        @client = null;
        @body = null;
        inFlight = 0;
        needsDictionary = true;
        requested = configured = false;
        selected.Resize(0);
    }

    void Disconnect() {
        Close();
        status = "Waiting for receiver";
        nextConnect = Time::Now + 1000;
    }

    bool WritePacket(MemoryBuffer@ packet) {
        uint n = uint(packet.GetSize());
        if (!client.Write(packet, n)) {
            Disconnect();
            return false;
        }
        if (inFlight == 0) lastReply = Time::Now;
        inFlight += n;
        return true;
    }

    // No game payload is sampled until this connection has a complete SEL1
    // reply. The receiver can only choose among the compiled, guarded reads.
    bool ConfigureCapture() {
        if (!requested) {
            StartFrame(5);
            uint n = uint(body.GetSize());
            body.Seek(0);
            body.Write(n);
            body.Seek(0);
            if (!client.Write(body, n)) { Disconnect(); return false; }
            @body = null;
            requested = true;
            lastReply = Time::Now;
            status = "Waiting for field selection";
            return false;
        }
        if (client.Available() < 16 + SelectionWords * 4) {
            if (Time::Now - lastReply > 5000) Disconnect();
            return false;
        }
        if (client.ReadUint32() != 0x314c4553 || client.ReadUint32() != Schema ||
            client.ReadUint32() != Game || client.ReadUint32() != SelectionWords) {
            Disconnect();
            return false;
        }
        selected.Resize(SelectionWords * 32);
        for (uint i = 0; i < SelectionWords; i++) {
            uint bits = client.ReadUint32();
            for (uint j = 0; j < 32; j++)
                selected[i * 32 + j] = (bits & (uint(1) << j)) != 0;
        }
        configured = true;
        return true;
    }

    bool Ready() {
        if (client is null) {
            if (Time::Now < nextConnect) return false;
            @client = Net::Socket();
            lastReply = Time::Now;
            status = "Connecting to receiver";
            if (!client.Connect(receiverHost, ReceiverPort)) Disconnect();
            return false;
        }
        if (client.IsHungUp()) {
            Disconnect();
            return false;
        }
        if (!client.IsReady()) {
            if (Time::Now - lastReply > 3000) Disconnect();
            return false;
        }
        if (!configured) return ConfigureCapture();
        for (uint i = 0; i < 128 && client.Available() >= 4; i++) {
            uint ack = client.ReadUint32();
            if (ack == 0 || ack > inFlight) {
                Disconnect();
                return false;
            }
            inFlight -= ack;
            lastReply = Time::Now;
        }
        // Check after reading replies in case the game itself was paused.
        if (inFlight > 0 && Time::Now - lastReply > 5000) {
            Disconnect();
            return false;
        }
        // Bound catch-up work on the render thread. Do not overtake a large packet.
        for (uint i = 0; i < 8 && pending.Length > 0; i++) {
            uint n = uint(pending[0].GetSize());
            if (n > MaxBytes - inFlight) break;
            if (!WritePacket(pending[0])) return false;
            pendingBytes -= n;
            pending.RemoveAt(0);
        }
        return true;
    }

    bool CheckWriter() {
        MemoryBuffer test;
        string marker = "TMW";
        test.Write(marker);
        prefixed = test.GetSize() == 7;
        test.Seek(0);
        if (prefixed && test.ReadUInt32() != 3) return false;
        if (test.ReadString(3) != marker || !test.AtEnd()) return false;
        test.Write(uint(0x12345678));
        test.Write(float(-1.25));
        test.Seek(prefixed ? 7 : 3);
        return test.ReadUInt8() == 0x78 && test.ReadUInt8() == 0x56 &&
            test.ReadUInt16() == 0x1234 && test.ReadUInt32() == 0xbfa00000;
    }

    void StartFrame(uint8 mode) {
        @body = MemoryBuffer();
        overflow = false;
        objects = 0;
        body.Write(uint(0)); // total size, patched before write
        body.Write(uint(0x31574d54)); // TMW1
        body.Write(Schema);
        body.Write(Game);
        body.Write(mode);
        body.Write(uint64(Time::FrameCount));
        body.Write(uint64(Time::Now));
        body.Write(dropped);
    }

    void EnumCode(uint16 cls, uint16 field, uint16 label, int code) {
        body.Write(cls);
        body.Write(field);
        body.Write(label);
        body.Write(code);
    }

    bool Send() {
        uint64 n = body.GetSize();
        if (overflow || n > MaxBytes) {
            dropped++;
            @body = null;
            return false;
        }
        body.Seek(0);
        body.Write(uint(n));
        body.Seek(0);
        bool accepted = false;
        if (pending.Length == 0 && n <= MaxBytes - inFlight) {
            accepted = WritePacket(body);
        } else if (pending.Length < MaxPendingFrames && n <= MaxPendingBytes - pendingBytes) {
            pending.InsertLast(body);
            pendingBytes += uint(n);
            accepted = true;
        }
        if (!accepted) dropped++;
        @body = null;
        return accepted;
    }

    bool Full() {
        if (!overflow && body.GetPosition() >= MaxBytes - 1024) overflow = true;
        return overflow;
    }

    void Rewind(uint64 mark) {
        body.Resize(mark);
        body.Seek(mark);
    }

    void Text(const string &in s) {
        if (uint64(s.Length) + body.GetPosition() + 4 > MaxBytes) {
            overflow = true;
            return;
        }
        if (!prefixed) body.Write(uint(s.Length));
        body.Write(s);
    }

    bool Wide(const wstring &in v) {
        // A wide value is eligible only if the binding can reproduce it exactly.
        string bytes = v;
        wstring check(bytes);
        if (check.Length != v.Length || check.opCmp(v) != 0) return false;
        Text(bytes);
        return true;
    }

    void Section(uint16 cls, const string &in path, uint8 state = 0) {
        if (!selected[cls] || Full()) return;
        body.Write(uint16(0));
        body.Write(cls);
        body.Write(state);
        Text(path);
    }

    void Skip(uint16 id, uint8 state) {
        body.Write(uint16(id | 0x8000));
        body.Write(state);
    }

    void Failure(uint64 mark, uint16 id, uint8 reason = Unreadable) {
        Rewind(mark);
        Skip(id, reason);
    }

    void Vector(const vec3 &in v) { body.Write(v.x); body.Write(v.y); body.Write(v.z); }
    void Vector(const vec2 &in v) { body.Write(v.x); body.Write(v.y); }
    void Vector(const int2 &in v) { body.Write(v.x); body.Write(v.y); }
    void Vector(const int3 &in v) { body.Write(v.x); body.Write(v.y); body.Write(v.z); }
#if TMNEXT
    void Vector(const nat3 &in v) { body.Write(v.x); body.Write(v.y); body.Write(v.z); }
#endif
    void Vector(const iso4 &in v) {
        body.Write(v.xx); body.Write(v.xy); body.Write(v.xz);
        body.Write(v.yx); body.Write(v.yy); body.Write(v.yz);
        body.Write(v.zx); body.Write(v.zy); body.Write(v.zz);
        body.Write(v.tx); body.Write(v.ty); body.Write(v.tz);
    }
}
