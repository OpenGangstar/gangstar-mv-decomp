// Reconstructed from Miami retail assembly.

class Logs {
public:
    static void trace(const char* tag, const char* message);
};

class AccelerometerBase {
public:
    void _trace(const char* message) const;
};

void AccelerometerBase::_trace(const char* message) const
{
    Logs::trace("AccelerometerBase", message);
}
