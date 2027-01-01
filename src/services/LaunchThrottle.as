enum LaunchPedal { Unknown, Consumed, Released }

class LaunchThrottle
{
    uint enginePlayerId;
    uint startTime;
    LaunchPedal state = LaunchPedal::Unknown;
    private int pendingPressMs = -1;

    int TakeFirstPressMs()
    {
        int time = pendingPressMs;
        pendingPressMs = -1;
        return time;
    }

    void Observe(uint start, int raceTime, float pedal)
    {
        if (startTime != start) {
            startTime = start;
            state = LaunchPedal::Unknown;
            pendingPressMs = -1;
        }
        if (pedal < 0) return; // No vehicle reading.
        if (raceTime < 0) {
            // Turbo can briefly report zero as a held pedal crosses the start.
            state = pedal > 0 ? LaunchPedal::Consumed : LaunchPedal::Unknown;
            pendingPressMs = -1;
        } else if (pedal > 0) {
            if (state == LaunchPedal::Released && CaptureEnabled()) pendingPressMs = raceTime;
            state = LaunchPedal::Consumed;
        } else if (state == LaunchPedal::Unknown) {
            state = LaunchPedal::Released;
        }
    }
}
