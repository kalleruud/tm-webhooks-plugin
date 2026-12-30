// Run with the AngelScript SDK sample runner: asrun tests/first-throttle.as
#include "../src/services/LaunchThrottle.as"

// The standalone runner has no Openplanet vehicle bindings.
class VehicleSnapshot {}

bool capture = true;
bool CaptureEnabled() { return capture; }

void main()
{
    LaunchThrottle a, b;

    // A held countdown can be followed by several zero frames at launch.
    a.Observe(1, -10, 1);
    a.Observe(1, -1, -1);
    a.Observe(1, 0, 0);
    a.Observe(1, 5, 0);
    a.Observe(1, 10, 0.01f);
    a.Observe(1, 15, 0);
    a.Observe(1, 20, 1);
    if (a.TakeFirstPressMs() >= 0) throw("Held launch re-armed");

    // A different player released before the start.
    b.Observe(1, -10, 1);
    b.Observe(1, -1, 0);
    b.Observe(1, 0, 0);
    b.Observe(1, 5, -1);
    if (b.TakeFirstPressMs() >= 0) throw("Countdown or unavailable input counted");
    VehicleSnapshot atPress, later;
    b.Observe(1, 10, 0.001f, atPress);
    b.Observe(1, 15, 0);
    b.Observe(1, 20, 1, later);
    const VehicleSnapshot@ sample;
    if (b.TakeFirstPressMs(sample) != 10 || a.TakeFirstPressMs() >= 0) throw("Lost independent press time");
    if (sample !is atPress) throw("Replaced the press sample while waiting for a spawn");
    if (b.TakeFirstPressMs(sample) >= 0 || sample !is null) throw("Replayed the press sample");

    // The same player can return after the tracker lost the whole roster.
    b.Observe(1, 30, 0);
    if (b.TakeFirstPressMs() >= 0) throw("Replayed a handed-off press");
    b.Observe(1, 40, 1);
    if (b.TakeFirstPressMs() >= 0) throw("Handing off a press re-armed it");

    // A restart resets each player. Missing vehicle state cannot arm a press.
    b.Observe(2, 0, -1);
    b.Observe(2, 5, 1);
    b.Observe(2, 10, 0);
    b.Observe(2, 15, 1);
    if (b.TakeFirstPressMs() >= 0) throw("First valid sample was held");
    a.Observe(2, 0, -1);
    a.Observe(2, 5, 0);
    a.Observe(2, 10, 1);
    if (a.TakeFirstPressMs() != 10) throw("Did not re-arm for new attempt");

    a.Observe(3, 0, 0);
    capture = false;
    a.Observe(3, 10, 1);
    a.Observe(3, 20, 0);
    capture = true;
    a.Observe(3, 30, 0);
    a.Observe(3, 40, 1);
    if (a.TakeFirstPressMs() >= 0) throw("Replayed a press from disabled capture");

    // The Next script switches attempts while MLFeed still reports the old one.
    a.Observe(4, 0, 0, atPress, 4);
    a.Observe(4, 20, 1, null, 5);
    if (a.TakeFirstPressMs() >= 0) throw("Restart pedal counted for the previous attempt");
    a.Observe(5, 0, 1, later, 5);
    if (a.TakeFirstPressMs() >= 0) throw("Held restart counted as a new press");
}
