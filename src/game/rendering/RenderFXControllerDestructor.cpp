// Adapted from OpenGangstar/gangstar-wch-decomp at
// 69988911f45f44aa0abe5305ed57be7161e1d984, src/game/rendering/menufx.cpp
// and RenderFX.h. MIT notice in src/game/rendering/WCH-LICENSE.txt.

namespace gameswf {

class character;

class ref_counted {
public:
    void drop_ref();
};

// One pointer per member is corroborated by Miami Controller::Reset.
// The referenced object's reference-counting implementation stays external.
template <typename T>
class smart_ptr {
public:
    ~smart_ptr()
    {
        if (value)
            reinterpret_cast<ref_counted*>(value)->drop_ref();
    }

private:
    T* value;
};

}

class RenderFX {
public:
    // Isolated Controller layout. The four prefix field types follow WCH and
    // remain provisional in Miami. The five pointer offsets and 40-byte
    // stride are corroborated by the Miami callers and related methods.
    class Controller {
    public:
        ~Controller() __attribute__((weak));

        float unknown0;
        float unknown4;
        float unknown8;
        int unknown12;
        gameswf::smart_ptr<gameswf::character> first;
        gameswf::smart_ptr<gameswf::character> second;
        gameswf::smart_ptr<gameswf::character> third;
        gameswf::smart_ptr<gameswf::character> fourth;
        gameswf::smart_ptr<gameswf::character> fifth;
        bool enabled;
    };
};

typedef char RenderFXControllerSize[sizeof(RenderFX::Controller) == 40 ? 1 : -1];

RenderFX::Controller::~Controller()
{
}

