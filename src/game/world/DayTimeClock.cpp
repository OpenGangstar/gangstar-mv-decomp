// Reconstructed from Miami retail assembly.
// Partial Miami ABI view: state +4, clock in milliseconds +8, previous clock
// +16, time scale +24, pause flag +28, fixed-hour flag/value +40/+44 and a
// countdown at +276.

class CustomSkyBoxSceneNode {
public:
    void setNightState(bool night);
};

class GS3DStuff {
public:
    static CustomSkyBoxSceneNode* getSkyBox();
};

class IVideoDriver;
IVideoDriver* GetVideoDriver();

class DayTime {
public:
    void setTime(int hour, int minute);
    int getHour() const;
    float getTime() const;
    bool TestTime(int hour, int minute) const;
    void stateChange();
    void update(double dt);
    void adjustTime();
    void UpdateInfo();

private:
    int unknown0;
    int state;               // +4
    long long time;          // +8
    long long previousTime;  // +16
    float timeScale;         // +24
    bool paused;             // +28
    unsigned char unknown29[11];
    bool useFixedHour;       // +40
    float fixedHour;         // +44
    unsigned char unknown48[228];
    int countdown;           // +276
};

void DayTime::setTime(int hour, int minute)
{
    time = (hour % 24) * 3600000 + (minute % 60) * 60000;
}

int DayTime::getHour() const
{
    return (time % 86400000LL) / 3600000LL;
}

float DayTime::getTime() const
{
    return (float)(time % 86400000LL) / 3600000.0f;
}

bool DayTime::TestTime(int hour, int minute) const
{
    long long value = ((hour + minute / 60) % 24) * 3600000 + (minute % 60) * 60000;
    return previousTime <= value && value <= time;
}

void DayTime::stateChange()
{
    CustomSkyBoxSceneNode* skyBox = GS3DStuff::getSkyBox();
    GetVideoDriver();
    skyBox->setNightState(state == 3);
}

void DayTime::update(double dt)
{
    if (dt > 100.0)
        dt = 100.0;
    adjustTime();
    if (!paused) {
        previousTime = time;
        long long previous = time;
        if (useFixedHour)
            time = (long long)(fixedHour * 3600000.0f);
        else
            time = previous + (long long)(dt * 120.0 * timeScale);
    }
    if (countdown > 0)
        countdown = (int)(countdown - dt);
    UpdateInfo();
}
