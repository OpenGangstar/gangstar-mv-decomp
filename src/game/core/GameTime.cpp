// Reconstructed from Miami retail assembly: wall-clock seconds from
// gettimeofday and a non-negative time delta.

struct timeval {
    long tv_sec;
    long tv_usec;
};

extern "C" int gettimeofday(struct timeval* tv, void* tz);

double _GetTime()
{
    struct timeval tv;
    gettimeofday(&tv, 0);
    return tv.tv_usec / 1000000.0 + tv.tv_sec;
}

double GetTimeDT(double previous, double current)
{
    double dt = current - previous;
    if (dt < 0.0)
        dt = 0.0;
    return dt;
}
