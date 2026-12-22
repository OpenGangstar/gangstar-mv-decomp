// SetOrientation(glf::Orientation): forward to the Android application object.
// Reconstructed from Miami retail assembly. Only the vtable byte offset 0x3c
// is observed on androidApp; the method name is provisional.

namespace glf { enum Orientation { ORIENTATION_UNKNOWN }; }

class AndroidApp {
public:
    virtual void slot0(); virtual void slot1(); virtual void slot2();
    virtual void slot3(); virtual void slot4(); virtual void slot5();
    virtual void slot6(); virtual void slot7(); virtual void slot8();
    virtual void slot9(); virtual void slot10(); virtual void slot11();
    virtual void slot12(); virtual void slot13(); virtual void slot14();
    virtual void setOrientation(glf::Orientation orientation);  // +0x3c
};

extern AndroidApp* androidApp;

void SetOrientation(glf::Orientation orientation)
{
    androidApp->setOrientation(orientation);
}
