// Reconstructed from Miami retail assembly (debug profiles).
// DP_Bike keys: '1', '2', '3'/'4' spawn spawn points 66, 137 and 75 on key
// release; key 66 toggles a flag at +0x450 of the object returned by the
// player's primary vtable slot 17 on key press; keys 104/98 move the static
// lean value v by +/-0.05 (clamped to +/-1) into Player+0x44c; key 101 plays
// animation 156 and resets v and h. The body is inline in the header (WEAK).

namespace glitch {
struct SEvent {
    struct SKeyInput {
        wchar_t Char;
        int Key;
        bool PressedDown;
        bool Shift;
        bool Control;
    };
};
namespace core {
template <class T> class vector3d {
public:
    T X, Y, Z;
};
class quaternion;
}
namespace scene {
class ISceneNode;
}
}

typedef glitch::core::vector3d<float> BikeVector;

// LevelObject virtual prefix through GetPosition (slots 0-23); slots 24-97 unnamed; slot 98 (+392) from the
// retail call. Prefix from
// src/game/core/FollowCameraUpdate.cpp.
class LevelObject {
public:
    virtual glitch::scene::ISceneNode* grabSceneNode(int, void***);
    virtual void dropSceneNode();
    virtual void setupSceneNode(int, glitch::scene::ISceneNode*, int, void**);
    virtual ~LevelObject();
    virtual void aiSetSource(LevelObject*);
    virtual LevelObject* aiGetSource() const;
    virtual void aiSetDestination(LevelObject*);
    virtual LevelObject* aiGetDestination() const;
    virtual void aiSetTarget(LevelObject*);
    virtual LevelObject* aiGetTarget() const;
    virtual void aiSetVehicle(LevelObject*);
    virtual LevelObject* aiGetVehicle() const;
    virtual int getProperty(int) const;
    virtual void setProperty(int, int);
    virtual BikeVector getTargetingOffset() const;
    virtual void WarmUp();
    virtual void OnSpawn();
    virtual void OnDespawn();
    virtual void setSpawnType(int);
    virtual int getSpawnType();
    virtual unsigned short GetMatID() const;
    virtual unsigned short GetTriID() const;
    virtual BikeVector GetPosition() const;
    virtual void unknownSlot24();
    virtual void unknownSlot25();
    virtual void unknownSlot26();
    virtual void unknownSlot27();
    virtual void unknownSlot28();
    virtual void unknownSlot29();
    virtual void unknownSlot30();
    virtual void unknownSlot31();
    virtual void unknownSlot32();
    virtual void unknownSlot33();
    virtual void unknownSlot34();
    virtual void unknownSlot35();
    virtual void unknownSlot36();
    virtual void unknownSlot37();
    virtual void unknownSlot38();
    virtual void unknownSlot39();
    virtual void unknownSlot40();
    virtual void unknownSlot41();
    virtual void unknownSlot42();
    virtual void unknownSlot43();
    virtual void unknownSlot44();
    virtual void unknownSlot45();
    virtual void unknownSlot46();
    virtual void unknownSlot47();
    virtual void unknownSlot48();
    virtual void unknownSlot49();
    virtual void unknownSlot50();
    virtual void unknownSlot51();
    virtual void unknownSlot52();
    virtual void unknownSlot53();
    virtual void unknownSlot54();
    virtual void unknownSlot55();
    virtual void unknownSlot56();
    virtual void unknownSlot57();
    virtual void unknownSlot58();
    virtual void unknownSlot59();
    virtual void unknownSlot60();
    virtual void unknownSlot61();
    virtual void unknownSlot62();
    virtual void unknownSlot63();
    virtual void unknownSlot64();
    virtual void unknownSlot65();
    virtual void unknownSlot66();
    virtual void unknownSlot67();
    virtual void unknownSlot68();
    virtual void unknownSlot69();
    virtual void unknownSlot70();
    virtual void unknownSlot71();
    virtual void unknownSlot72();
    virtual void unknownSlot73();
    virtual void unknownSlot74();
    virtual void unknownSlot75();
    virtual void unknownSlot76();
    virtual void unknownSlot77();
    virtual void unknownSlot78();
    virtual void unknownSlot79();
    virtual void unknownSlot80();
    virtual void unknownSlot81();
    virtual void unknownSlot82();
    virtual void unknownSlot83();
    virtual void unknownSlot84();
    virtual void unknownSlot85();
    virtual void unknownSlot86();
    virtual void unknownSlot87();
    virtual void unknownSlot88();
    virtual void unknownSlot89();
    virtual void unknownSlot90();
    virtual void unknownSlot91();
    virtual void unknownSlot92();
    virtual void unknownSlot93();
    virtual void unknownSlot94();
    virtual void unknownSlot95();
    virtual void unknownSlot96();
    virtual void unknownSlot97();
    virtual void playAnimation(int anim, float speed, int a, int b, int c, int d);
};

class Character : public LevelObject {
public:
    void lean(int anim, float x, float y);

    unsigned char unobserved4[0x448 - 4];
    float leanAmount;           // +0x448 (+0x44c in Player)
};

struct BikeSettings {
    unsigned char unobserved0[0x450];
    bool flag;                  // +0x450
};

class IMapTrackable {
public:
    virtual int getMarkerType() = 0;
    virtual void unknownTrackable1() = 0;
    virtual void unknownTrackable2() = 0;
    virtual void unknownTrackable3() = 0;
    virtual void unknownTrackable4() = 0;
    virtual void unknownTrackable5() = 0;
    virtual void unknownTrackable6() = 0;
    virtual void unknownTrackable7() = 0;
    virtual void unknownTrackable8() = 0;
    virtual void unknownTrackable9() = 0;
    virtual void unknownTrackable10() = 0;
    virtual void unknownTrackable11() = 0;
    virtual void unknownTrackable12() = 0;
    virtual void unknownTrackable13() = 0;
    virtual void unknownTrackable14() = 0;
    virtual void unknownTrackable15() = 0;
    virtual void unknownTrackable16() = 0;
    virtual BikeSettings* getBikeSettings() = 0;   // slot 17 (+68)
};

class Player : public IMapTrackable, public Character {
public:
    static Player* s_player;
};

class SpawnPoint {
public:
    static Character* spawn(int id);
};

class DebugProfile {
public:
    virtual void activate();
    void onKeyboardInput(glitch::SEvent::SKeyInput input);

    bool active;                // +4
    const char* name;           // +8
};

class DP_Bike : public DebugProfile {
public:
    void onKeyboardInput(glitch::SEvent::SKeyInput input);
};

inline __attribute__((used)) void DP_Bike::onKeyboardInput(glitch::SEvent::SKeyInput input)
{
    static float v;
    static float h;
    DebugProfile::onKeyboardInput(input);
    bool released = !input.PressedDown;
    switch (input.Key) {
    case 104:
        v += 0.05f;
        if (v > 1.0f)
            v = 1.0f;
        Player::s_player->leanAmount = v;
        break;
    case '3':
    case '4':
        if (released)
            SpawnPoint::spawn(75);
        break;
    case 66:
        if (input.PressedDown)
            Player::s_player->getBikeSettings()->flag = !Player::s_player->getBikeSettings()->flag;
        break;
    case 98:
        v -= 0.05f;
        if (v < -1.0f)
            v = -1.0f;
        Player::s_player->leanAmount = v;
        break;
    case '1':
        if (released)
            SpawnPoint::spawn(66);
        break;
    case '2':
        if (released)
            SpawnPoint::spawn(137);
        break;
    case 101:
        Player::s_player->playAnimation(156, 1.0f, 0, 6, 125, 0);
        v = 0;
        h = 0;
        Player::s_player->lean(156, v, h);
        break;
    }
}
