// Reconstructed from Miami retail assembly.
// Application constructor (near match, see ApplicationConstructor.md). Application derives from glf::App
// and from glitch::IEventReceiver, which sits at +0x17998.

void CustomFree(void* pointer, int flags);

extern bool bNoScale;

namespace glitch {

struct SEvent;

class IReferenceCounted {
public:
    void drop() const;
};

class IEventReceiver {
public:
    virtual ~IEventReceiver() {}
    virtual bool onEvent(const SEvent& event) = 0;
};

}

namespace glf {

class App {
public:
    enum CreationFlag {};

    App(CreationFlag flag);
    virtual ~App();
    // Remaining primary slots: the Application vtable has 20 primary entries,
    // the last of them its own onEvent.
    virtual void slot02();
    virtual void slot03();
    virtual void slot04();
    virtual void slot05();
    virtual void slot06();
    virtual void slot07();
    virtual void slot08();
    virtual void slot09();
    virtual void slot10();
    virtual void slot11();
    virtual void slot12();
    virtual void slot13();
    virtual void slot14();
    virtual void slot15();
    virtual void slot16();
    virtual void slot17();
    virtual void slot18();

private:
    unsigned char unknown00004[0x17998 - 4];
};

}

class FileManager {
public:
    static void Destroy();
};

class DebugObject {
public:
    virtual ~DebugObject();
};

extern DebugObject* gGlobalTweaks;
extern DebugObject* gPlayerDebugs;
extern DebugObject* gNPCDebugs;
extern DebugObject* gOptimTweaks;

struct ListNodeBase {
    ListNodeBase* next;
    ListNodeBase* prev;
};

// STLport-style list with the custom allocator: only the sentinel node is
// stored in the object.
class NodeList {
public:
    NodeList()
    {
        node.next = &node;
        node.prev = &node;
    }

    ~NodeList() { clear(); }

    void clear()
    {
        ListNodeBase* end = &node;
        ListNodeBase* current = end->next;
        while (current != end) {
            ListNodeBase* temp = current;
            current = current->next;
            CustomFree(temp, 0);
        }
        node.next = end;
        node.prev = end;
    }

private:
    ListNodeBase node;
};

class Application : public glf::App, public glitch::IEventReceiver {
public:
    Application();
    virtual bool onEvent(const glitch::SEvent& event);
    virtual ~Application();

private:
    NodeList list1799c;                     // +0x1799c
    NodeList list179a4;                     // +0x179a4
    NodeList list179ac;                     // +0x179ac
    NodeList list179b4;                     // +0x179b4
    glitch::IReferenceCounted* device;      // +0x179bc
    int unknown179c0[3];
    int value179cc;                         // +0x179cc
    int value179d0;                         // +0x179d0
    int value179d4;                         // +0x179d4
    int value179d8;                         // +0x179d8
    int value179dc;                         // +0x179dc
    int value179e0;                         // +0x179e0
    int value179e4;                         // +0x179e4
    bool flag179e8;                         // +0x179e8
    int unknown179ec[3];
    float value179f8;                       // +0x179f8
    int value179fc;                         // +0x179fc
    bool flag17a00;                         // +0x17a00
    bool flag17a01;                         // +0x17a01
    bool flag17a02;                         // +0x17a02
    glitch::IReferenceCounted* object17a04; // +0x17a04
    bool flag17a08;                         // +0x17a08
    int value17a0c;                         // +0x17a0c
};

extern Application* gApplication;

Application::Application()
    : glf::App((glf::App::CreationFlag)0)
{
    value179cc = 0;
    value179d0 = 0;
    value179d4 = 0;
    value179d8 = 0;
    value179dc = 0;
    value179e4 = 0;
    flag179e8 = false;
    value179f8 = 0.0f;
    value179fc = 0;
    flag17a00 = false;
    flag17a01 = true;
    object17a04 = 0;
    flag17a08 = false;
    gApplication = this;
    flag17a02 = false;
    value17a0c = 0;
    bNoScale = false;
}
