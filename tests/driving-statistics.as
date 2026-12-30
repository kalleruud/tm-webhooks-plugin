// Run with the AngelScript SDK sample runner: asrun tests/driving-statistics.as
#include "../src/services/DrivingStatistics.as"

DrivingSample@ Reading(int speed, int air, float distance, int skid, float skidDistance)
{
    DrivingSample@ sample = DrivingSample();
    sample.speedKmh = speed;
    sample.flyingMs = air;
    sample.flyingMeters = distance;
    sample.skiddingMs = skid;
    sample.skiddingMeters = skidDistance;
    return sample;
}

void main()
{
    DrivingStatistics a, b;
    a.Observe(null, false);
    a.Observe(DrivingSample(), false);
    if (a.HasReadings()) throw("Missing samples became zeroes");

    a.Observe(Reading(317, 3940, 379.1f, 0, 0), false);
    if (a.airTimeMs >= 0) throw("Counted time before capture");
    a.Observe(Reading(317, 3952, 380.2f, 0, 0), false);
    a.Observe(Reading(317, 0, 0, 0, 0), false);
    a.Observe(Reading(432, 0, 16.5f, 0, 0), false);
    b.Observe(Reading(0, 0, 0, 0, 0), false);
    if (!b.HasReadings() || b.peak.speedKmh != 0) throw("Lost measured zero");
    b.Observe(Reading(20, 0, 3, 0, 0), false);
    if (b.peak.flyingMeters != 3) throw("Flying distance can advance before flying duration");
    a.Observe(Reading(430, 0, 30.7f, 0, 0), false);
    if (a.peak.speedKmh != 432 || a.peak.flyingMs != 3952 || a.peak.flyingMeters != 380.2f)
        throw("Lost independent peaks on reset");
    if (b.peak.speedKmh != 20 || a.airTimeMs != 12)
        throw("Mixed player samples or counted the initial baseline");

    a.Observe(Reading(20, 8, 0, 40, 2), false);
    a.Observe(Reading(20, 8, 0, 40, 2), false);
    a.Observe(Reading(10, 90, 1, 80, 1), true);
    a.Observe(Reading(10, 95, 1, 90, 1), false);
    a.Observe(null, false);
    a.Observe(Reading(10, 120, 2, 100, 1), false);
    a.Observe(Reading(10, 125, 2, 110, 1), true);
    if (a.airTimeMs != 25 || a.skiddingTimeMs != 50)
        throw("Bridged a gap or respawn, or double-counted a sample");
    if (a.peak.speedKmh != 432 || a.peak.skiddingMs != 110 || a.peak.skiddingMeters != 2)
        throw("Lost peaks across a respawn");
}
