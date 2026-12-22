// Reconstructed from Miami retail assembly.
// Free functions that forward to the Android application object.
// Method names are provisional; only the vtable offsets are observed.

class AndroidApp {
public:
    virtual void slot0();
    virtual void slot1();
    virtual void update();                          // +8
    virtual void destroy();                         // +12
    virtual void slot4();
    virtual void slot5();
    virtual void slot6();
    virtual void slot7();
    virtual void slot8();
    virtual void slot9();
    virtual void keyPress(int key);                 // +40
    virtual void slot11();
    virtual void resumeFromInterrupt();             // +48
    virtual void onInternalInterrupt(bool start);   // +52
};

extern AndroidApp* androidApp;

void AndroidDestroy()
{
    androidApp->destroy();
}

void AndroidUpdate()
{
    androidApp->update();
}

void DeviceKeyPress(int key)
{
    androidApp->keyPress(key);
}

void ResumeFromInt()
{
    androidApp->resumeFromInterrupt();
}

void OnInternalInterrupt(bool start)
{
    androidApp->onInternalInterrupt(start);
}
