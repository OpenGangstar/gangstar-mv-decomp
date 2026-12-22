// Reconstructed from Miami retail assembly.
// CustomSceneNodeAnimatorSnapShot::PrepareForCapture allocates the capture
// buffer and a copy of the animator's current value table (tagged allocator,
// category 2), then captures the node.

void* CustomAlloc(unsigned int size, const char* source, int line, int category);

namespace glitch {
namespace scene { class ISceneNode; }
}

static const char customSceneNodeAnimatorSource[] =
    "..\\..\\..\\project_vs2008/..\\sources\\Game\\GLitchExtensions\\CustomSceneNodeAnimator.cpp";

class CustomSceneNodeAnimatorSnapShot {
public:
    virtual void method0();
    virtual void method4();
    virtual void method8();
    virtual void method12();
    virtual void method16();
    virtual void method20();
    virtual void method24();
    virtual void method28();
    virtual void method32();
    virtual void method36();
    virtual void beginCapture(glitch::scene::ISceneNode* node); // +40
    virtual void capture(glitch::scene::ISceneNode* node); // +44
    virtual void method48();
    virtual void method52();
    virtual void method56();
    virtual void method60();
    virtual void method64();
    virtual void method68();
    virtual void method72();
    virtual void method76();
    virtual void method80();
    virtual void method84();
    virtual void method88();
    virtual void method92();
    virtual void method96();
    virtual void method100();
    virtual void method104();
    virtual void method108();
    virtual int getValueCount();                 // +112
    virtual void method116();
    virtual unsigned int getCaptureSize();       // +120

    void PrepareForCapture(glitch::scene::ISceneNode* node);

private:
    unsigned char unknown4[36];
    int* m_values;                    // +40
    unsigned char unknown44[60];
    void* m_capture;                  // +104
    int* m_capturedValues;            // +108
};

void CustomSceneNodeAnimatorSnapShot::PrepareForCapture(glitch::scene::ISceneNode* node)
{
    beginCapture(node);
    m_capture = CustomAlloc(getCaptureSize(), customSceneNodeAnimatorSource, 319, 2);
    const int count = getValueCount();
    m_capturedValues = static_cast<int*>(
        CustomAlloc(count * sizeof(int), customSceneNodeAnimatorSource, 323, 2));
    for (int i = 0; i < count; ++i)
        m_capturedValues[i] = m_values[i];
    capture(node);
}
