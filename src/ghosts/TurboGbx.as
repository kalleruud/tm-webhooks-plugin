#if TURBO
// Turbo binary GBX v6, inline LZO1X bodies only. The original file, never this
// decoded view, is archived. See GBX.NET CGameUserFileList and CGameCtnGhost.
namespace RunGhost {
    const uint MaxBody = 16 * 1024 * 1024;

    uint Word(const string &in data, uint at)
    {
        if (at + 4 > uint(data.Length)) return 0xffffffff;
        return uint(data[at]) | (uint(data[at + 1]) << 8) |
            (uint(data[at + 2]) << 16) | (uint(data[at + 3]) << 24);
    }

    class Reader
    {
        string data;
        uint pos;

        uint Byte()
        {
            if (pos >= uint(data.Length)) {
                valid = false;
                return 0;
            }
            return data[pos++];
        }

        uint U32()
        {
            uint value = Word(data, pos);
            pos += 4;
            return value;
        }

        string TextField()
        {
            uint n = U32();
            if (n > 4096 || pos + n > uint(data.Length)) {
                valid = false;
                return "";
            }
            pos += n;
            return data.SubStr(pos - n, n);
        }

        bool valid = true;

        uint Count(uint op, uint mask)
        {
            if ((op & mask) != 0) return op & mask;
            uint n = mask;
            while (pos < uint(data.Length) && data[pos] == 0) {
                pos++;
                n += 255;
                if (n > MaxBody) return MaxBody + 1;
            }
            return n + Byte();
        }

        // https://docs.kernel.org/staging/lzo.html (version 0)
        string Unpack(const string &in file, uint kind)
        {
            if (file.Length < 33 || file.SubStr(0, 3) != "GBX" || file[3] != 6 ||
                file[5] != 66 || file[6] != 85 || file[7] != 67 || Word(file, 9) != kind) return "";
            uint header = Word(file, 13);
            if (header > uint(file.Length - 33) || Word(file, header + 21) != 0) return "";
            uint size = Word(file, header + 25);
            pos = header + 33;
            if (size == 0 || size > MaxBody || Word(file, header + 29) != uint(file.Length) - pos) return "";
            data = file;
            string dst = file;
            while (uint(dst.Length) < size) dst += dst;
            uint written = 0, state = 0, slice = 0;
            bool first = true;
            while (pos < uint(data.Length)) {
                uint op = Byte();
                uint literals;
                if (first && op > 17) {
                    literals = op - 17;
                } else if (op < 16 && state == 0) {
                    literals = Count(op, 15) + 3;
                } else {
                    uint distance, length;
                    literals = op & 3;
                    if (op < 16) {
                        distance = (state == 4 ? 2049 : 1) + (op >> 2) + 4 * Byte();
                        length = state == 4 ? 3 : 2;
                    } else if (op < 64) {
                        length = Count(op, op >= 32 ? 31 : 7) + 2;
                        uint pair = Byte();
                        pair += Byte() << 8;
                        literals = pair & 3;
                        distance = (pair >> 2) + (op >= 32 ? uint(1) : 16384 + ((op & 8) << 11));
                        if (op < 32 && distance == 16384) {
                            if (!valid || op != 17 || written != size || pos != uint(data.Length)) return "";
                            return dst.SubStr(0, size);
                        }
                    } else {
                        distance = 1 + ((op >> 2) & 7) + 8 * Byte();
                        length = (op >> 5) + 1;
                    }
                    if (!valid || distance > written || length > size - written) return "";
                    for (uint j = 0; j < length; j++) {
                        dst[written] = dst[written - distance];
                        written++;
                        if (++slice == 16384) { yield(); slice = 0; }
                    }
                }
                first = false;
                if (!valid || literals > size - written || pos + literals > uint(data.Length)) return "";
                state = literals < 4 ? literals : uint(4);
                for (uint j = 0; j < literals; j++) {
                    dst[written++] = data[pos++];
                    if (++slice == 16384) { yield(); slice = 0; }
                }
            }
            return "";
        }
    }

    class Slot
    {
        string file;
        string map;
        uint time;
        uint size;
    }

    // A promotion rewrites and renumbers old files. Compare logical records
    // across complete snapshots, never the newest filename or Arcade rank.
    array<Slot@>@ ReadIndex(const string &in raw)
    {
        Reader reader;
        reader.data = reader.Unpack(raw, 0x031b7000);
        reader.pos = 0;
        if (reader.data.Length < 16 || reader.U32() != 0x031b7000 || reader.U32() != 1) return null;
        uint count = reader.U32();
        if (count > 8192) return null;
        array<string> ids;
        array<Slot@> slots;
        for (uint i = 0; i < count; i++) {
            Slot slot;
            slot.file = reader.TextField();
            reader.pos += 9; // terminator and FILETIME
            slot.size = reader.U32();
            if (reader.U32() != 0) return null;
            uint kind = reader.U32();
            if (kind > 1) return null;
            string context;
            if (kind == 1) {
                context = reader.TextField();
                reader.pos++;
            }
            if (i == 0 && reader.U32() < 3) return null;
            uint id = reader.U32();
            uint index = id & 0x3fffffff;
            if (id == 0xffffffff) slot.map = "";
            else if ((id >> 30) == 1 || (id >> 30) == 2) {
                if (index == 0) {
                    slot.map = reader.TextField();
                    ids.InsertLast(slot.map);
                } else {
                    if (index > ids.Length) return null;
                    slot.map = ids[index - 1];
                }
            } else slot.map = tostring(id);
            if (kind == 0) {
                reader.TextField();
                reader.pos++;
            } else {
                slot.time = reader.U32();
                if (context.StartsWith("Arcade_") && Digits(context.SubStr(7)) &&
                    slot.file.ToLower().EndsWith(".ghost.gbx") &&
                    Digits(slot.file.SubStr(0, slot.file.Length - 10))) slots.InsertLast(slot);
            }
            if (!reader.valid) return null;
        }
        if (reader.U32() != 0xfacade01 || reader.pos != uint(reader.data.Length)) return null;
        return slots;
    }

    bool Digits(const string &in s)
    {
        if (s.Length == 0 || s.Length > 10) return false;
        for (uint i = 0; i < uint(s.Length); i++) if (s[i] < 48 || s[i] > 57) return false;
        return true;
    }

    int Unique(const string &in body, const string &in marker)
    {
        int first = body.IndexOf(marker);
        if (first < 0 || first != body.LastIndexOf(marker)) return -1;
        return first;
    }

    bool SameAttempt(Attempt@ a, Attempt@ b)
    {
        if (a.map != b.map || a.time != b.time || a.login != b.login ||
            a.respawns != b.respawns || a.splits.Length != b.splits.Length) return false;
        for (uint i = 0; i < a.splits.Length; i++) {
            if (a.splits[i] != b.splits[i]) return false;
        }
        return true;
    }

    int Match(Attempt@ result, const array<Finish@> &in candidates)
    {
        int match = -1;
        if (result is null) return -1;
        for (uint i = 0; i < candidates.Length; i++) {
            auto run = candidates[i];
            if (!SameAttempt(run, result)) continue;
            if (run.ambiguous || match >= 0) return -1;
            match = int(i);
        }
        return match;
    }

    bool Known(array<Slot@>@ slots, Slot@ entry)
    {
        for (uint i = 0; i < slots.Length; i++) {
            if (slots[i].map == entry.map && slots[i].time == entry.time) return true;
        }
        return false;
    }

    Attempt@ ReadResult(const string &in raw, bool replay)
    {
        Reader reader;
        string body = reader.Unpack(raw, replay ? 0x03093000 : 0x03092000);
        if (body.Length == 0) return null;
        if (replay) {
            int ghosts = Unique(body, "\x14\x30\x09\x03");
            if (ghosts < 0 || Word(body, ghosts + 8) != 1) return null;
        }
        // TMT v6 skippable chunks 005, 008, 00B followed by login and map.
        int finish = Unique(body, "\x05\x20\x09\x03PIKS");
        int spawns = Unique(body, "\x08\x20\x09\x03PIKS");
        int cp = Unique(body, "\x0b\x20\x09\x03PIKS");
        int login = Unique(body, "\x0f\x20\x09\x03");
        if (finish < 0 || spawns <= finish || cp <= spawns || login <= cp ||
            Word(body, finish + 8) != 4 || Word(body, spawns + 8) != 4) return null;
        Attempt result;
        result.time = Word(body, finish + 12);
        result.respawns = Word(body, spawns + 12);
        uint count = Word(body, cp + 12);
        if (count == 0 || count > 4096 || Word(body, cp + 8) != 4 + count * 8 ||
            uint(cp + 16) + count * 8 > uint(login)) return null;
        for (uint i = 0; i < count; i++) result.splits.InsertLast(Word(body, cp + 16 + i * 8));
        reader.data = body;
        reader.pos = login + 4;
        result.login = reader.TextField();
        if (reader.U32() != 0x03092010 || reader.U32() != 0x40000000) return null;
        result.map = reader.TextField();
        if (!reader.valid || result.login.Length == 0 || result.map.Length == 0 ||
            result.splits[count - 1] != result.time) return null;
        return result;
    }
}
#endif
