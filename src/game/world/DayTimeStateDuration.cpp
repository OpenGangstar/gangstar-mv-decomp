// Reconstructed from Miami retail assembly.
// gDayStateInfos holds 12-byte records; +8 points at the duration.

struct DayStateInfo {
    const char* name;
    int unknown4;
    int* duration; // +8
};

extern DayStateInfo gDayStateInfos[];

class DayTime {
public:
    enum State {};
    int getStateDuration(State state) const;
};

int DayTime::getStateDuration(State state) const
{
    return *gDayStateInfos[state].duration;
}
