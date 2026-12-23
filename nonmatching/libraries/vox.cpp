// vox.cpp: Miami translation unit (retail file symbol index 41124).
// Reconstructed from Miami retail assembly: a non-negative time delta and
// wall-clock seconds from gettimeofday. Only these two game-time helpers are
// matched; the rest of this file is not reconstructed.

struct timeval {
    long tv_sec;
    long tv_usec;
};

extern "C" int gettimeofday(struct timeval* tv, void* tz);

double GetTimeDT(double previous, double current)
{
    double dt = current - previous;
    if (dt < 0.0)
        dt = 0.0;
    return dt;
}

double _GetTime()
{
    struct timeval tv;
    gettimeofday(&tv, 0);
    return tv.tv_usec / 1000000.0 + tv.tv_sec;
}
