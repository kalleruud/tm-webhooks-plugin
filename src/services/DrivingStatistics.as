// A missing reading must not turn into an observed zero.
class DrivingSample
{
    int speedKmh = -1;
    int flyingMs = -1;
    int skiddingMs = -1;
    float flyingMeters = -1;
    float skiddingMeters = -1;
}

class DrivingStatistics
{
    DrivingSample peak;
    int airTimeMs = -1;
    int skiddingTimeMs = -1;
    DrivingSample@ previous;

    // Count only increases between consecutive readings. A first reading
    // (including after a gap or respawn) establishes a new baseline.
    int Accumulate(int total, int before, int current)
    {
        if (before < 0 || current < before) return total;
        return (total < 0 ? 0 : total) + (current - before);
    }

    void Observe(DrivingSample@ sample, bool gap)
    {
        if (sample !is null) {
            if (sample.speedKmh > peak.speedKmh) peak.speedKmh = sample.speedKmh;
            if (sample.flyingMs > peak.flyingMs) peak.flyingMs = sample.flyingMs;
            if (sample.skiddingMs > peak.skiddingMs) peak.skiddingMs = sample.skiddingMs;
            // NaN fails the comparison. Exclude infinity too.
            const float maxFinite = 3.402823466e38f;
            if (sample.flyingMeters > peak.flyingMeters && sample.flyingMeters <= maxFinite)
                peak.flyingMeters = sample.flyingMeters;
            if (sample.skiddingMeters > peak.skiddingMeters && sample.skiddingMeters <= maxFinite)
                peak.skiddingMeters = sample.skiddingMeters;
            if (!gap && previous !is null) {
                airTimeMs = Accumulate(airTimeMs, previous.flyingMs, sample.flyingMs);
                skiddingTimeMs = Accumulate(skiddingTimeMs, previous.skiddingMs, sample.skiddingMs);
            }
        }
        @previous = sample;
    }

    bool HasReadings()
    {
        return peak.speedKmh >= 0 || peak.flyingMs >= 0 || peak.skiddingMs >= 0 ||
            peak.flyingMeters >= 0 || peak.skiddingMeters >= 0;
    }
}
