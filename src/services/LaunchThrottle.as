enum LaunchPedal { Unknown, Consumed, Released }

class LaunchThrottle
{
    uint startTime;
    LaunchPedal state = LaunchPedal::Unknown;
    private int pendingPressMs = -1;

    // Next can detect a press before it confirms a replacement spawn.
    private const VehicleSnapshot@ pendingVehicle;

    int TakeFirstPressMs(const VehicleSnapshot@ &out vehicle = void)
    {
        int time = pendingPressMs;
        @vehicle = pendingVehicle;
        @pendingVehicle = null;
        pendingPressMs = -1;
        return time;
    }

    void Observe(uint start, int raceTime, float pedal, const VehicleSnapshot@ vehicle = null, int pedalStartTime = 0)
    {
        if (startTime != start) {
            startTime = start;
            state = LaunchPedal::Unknown;
            pendingPressMs = -1;
            @pendingVehicle = null;
        }
        // In Next, the pedal can belong to a new car before MLFeed catches up.
        if (pedalStartTime > 0 && uint(pedalStartTime) != start) return;
        if (pedal < 0) return; // No vehicle reading.
        if (raceTime < 0) {
            // Turbo can briefly report zero as a held pedal crosses the start.
            state = pedal > 0 ? LaunchPedal::Consumed : LaunchPedal::Unknown;
            pendingPressMs = -1;
            @pendingVehicle = null;
        } else if (pedal > 0) {
            if (state == LaunchPedal::Released && CaptureEnabled()) {
                pendingPressMs = raceTime;
                @pendingVehicle = vehicle;
            }
            state = LaunchPedal::Consumed;
        } else if (state == LaunchPedal::Unknown) {
            state = LaunchPedal::Released;
        }
    }
}
