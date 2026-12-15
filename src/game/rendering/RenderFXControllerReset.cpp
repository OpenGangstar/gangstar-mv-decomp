// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984, src/game/rendering/menufx.cpp:806. See src/game/world/WCH-LICENSE.txt.

namespace gameswf {

class character;

template <typename T>
class smart_ptr {
public:
    void set_ref(T* value);

private:
    T* value;
};

}

class RenderFX {
public:
    // Partial Controller view; layout as in RenderFXControllerDestructor.cpp.
    class Controller {
    public:
        void Reset();

        float unknown0;
        float unknown4;
        float unknown8;
        int unknown12;
        gameswf::smart_ptr<gameswf::character> first;  // +0x10
        gameswf::smart_ptr<gameswf::character> second; // +0x14
        gameswf::smart_ptr<gameswf::character> third;  // +0x18
        gameswf::smart_ptr<gameswf::character> fourth; // +0x1c
        gameswf::smart_ptr<gameswf::character> fifth;  // +0x20
        bool enabled;
    };
};

void RenderFX::Controller::Reset()
{
    first.set_ref(0);
    second.set_ref(0);
    third.set_ref(0);
    fourth.set_ref(0);
    fifth.set_ref(0);
}
