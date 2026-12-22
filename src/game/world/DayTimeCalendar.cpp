// Reconstructed from Miami retail assembly.
// Partial Miami ABI view: DayTime clock in milliseconds at +8.

namespace glf {
struct Calendar {
    int year;        // +0
    int unknown4;
    int hour;        // +8
    int minute;      // +12
    int second;      // +16
    int millisecond; // +20
    int day;         // +24
    int month;       // +28
    int weekDay;     // +32
};
} // namespace glf

class DayTime {
public:
    int getHour() const;
    void getTime(glf::Calendar& calendar) const;

private:
    int unknown0;
    int state;      // +4
    long long time; // +8
};

void DayTime::getTime(glf::Calendar& calendar) const
{
    calendar.year = 0;
    calendar.day = 0;
    calendar.month = 0;
    calendar.weekDay = 0;
    calendar.hour = getHour();
    calendar.minute = (time % 3600000LL) / 60000LL;
    calendar.second = (time % 60000LL) / 1000LL;
    calendar.millisecond = time % 1000LL;
}
