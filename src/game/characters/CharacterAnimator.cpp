// CharacterAnimator.cpp: one source for the retail translation unit CharacterAnimator.cpp
// (STT_FILE #13518, Game/Gangstar), verified in per-TU mode (miami_tu_v1). It merges the
// CharacterAnimator bodies of the former units CharacterAnimatorConstructor.cpp,
// AnimationTrivialCtors.cpp, AnimatorTinyAccessors.cpp, CharacterAnimatorQueries.cpp,
// CharacterMisc.cpp and CharacterAnimatorSubAnimation.cpp, and the unintegrated legacy-b
// units CharacterAnimatorSetMainAnimation.cpp and CharacterAnimatorSetAnimationClip.cpp, on
// one class view. Functions appear in retail address order.
//
// Reconstructed from Miami retail assembly (no West Coast Hustle counterpart for most
// bodies). Partial Miami ABI views only; field names are provisional.
//
// Layout: the animator embeds a Data::AnimationSet at offset 0 (its vtable is installed
// first; it has no virtual destructor, so ~CharacterAnimator is empty), the owning character
// at +0x2b8, the animation tree at +0x2d0 and its selector at +0x2d4, then five 32-byte
// animation clips from +0x2d8: +0x2f8 is the main clip and +0x318 the sub clip, which
// starts at animation -2. GCC 4.4 emits identical complete (C1) and base (C2) bodies.

namespace glitch {
namespace core {
template <typename T>
struct vector3d {
    vector3d() : X(0), Y(0), Z(0) {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d& other) : X(other.X), Y(other.Y), Z(other.Z) {}
    vector3d operator-(const vector3d& other) const
    {
        return vector3d(X - other.X, Y - other.Y, Z - other.Z);
    }
    vector3d operator-() const { return vector3d(-X, -Y, -Z); }
    vector3d& operator*=(T value)
    {
        X *= value;
        Y *= value;
        Z *= value;
        return *this;
    }
    T dotProduct(const vector3d& other) const
    {
        return X * other.X + Y * other.Y + Z * other.Z;
    }
    vector3d& normalize();
    vector3d& operator=(const vector3d& other)
    {
        X = other.X;
        Y = other.Y;
        Z = other.Z;
        return *this;
    }

    T X;
    T Y;
    T Z;
};
class quaternion {
public:
    vector3d<float> operator*(const vector3d<float>& value) const;
};
}
// Shared header static; its dynamic initialisation is the TU's static initializer.
namespace ps {
static const core::vector3d<float> vHalf(0.5f, 0.5f, 0.5f);
}
namespace scene {
// Partial view: only the position slots and the last slot are established.
class ISceneNode {
public:
    core::vector3d<float> getAbsolutePosition() const;

    virtual void v0(); virtual void v1(); virtual void v2(); virtual void v3();
    virtual void v4(); virtual void v5(); virtual void v6(); virtual void v7();
    virtual void v8(); virtual void v9(); virtual void v10(); virtual void v11();
    virtual void v12(); virtual void v13(); virtual void v14(); virtual void v15();
    virtual void v16(); virtual void v17(); virtual void v18(); virtual void v19();
    virtual void v20(); virtual void v21(); virtual void v22(); virtual void v23();
    virtual void v24(); virtual void v25(); virtual void v26(); virtual void v27();
    virtual void v28(); virtual void v29(); virtual void v30(); virtual void v31();
    virtual void v32(); virtual void v33(); virtual void v34(); virtual void v35();
    virtual void v36(); virtual void v37(); virtual void v38(); virtual void v39();
    virtual const core::vector3d<float>& getPosition() const;     // +0xa0
    virtual void setPosition(const core::vector3d<float>& value); // +0xa4
    virtual void v42(); virtual void v43();
    virtual void v44(); virtual void v45();
    virtual void updateAbsolutePosition(bool recursive); // +0xb8
};
}
}
class IStreamBase;

namespace Data {
class AnimationSet {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    unsigned char unknown4[0x2b8 - 4];
};
} // namespace Data

class Character;

class AnimationManager {
public:
    struct Clip {
        typedef bool (*EndCallback)(Character*, Clip);

        Clip()
            : loop(false), started(false), finished(false), mode(0), anim(-1), blendOut(125),
              speed(1.0f), requestedAnim(-1), clipId(-1), onEnd(0) {}

        bool loop;              // +0
        bool started;           // +1
        bool finished;          // +2
        int mode;               // +4
        int anim;               // +8
        int blendOut;           // +12
        float speed;            // +16
        int requestedAnim;      // +20
        int clipId;             // +24
        EndCallback onEnd;      // +28
    };

    struct Descriptor {
        unsigned char unknown0[20];
        int soundMap;           // +20
    };

    static AnimationManager* getInstance();
    static Descriptor* getAnimationDescriptor(int id);
    int getAnimation(const Data::AnimationSet& set, int animation) const;
    static bool isFullAnimation(int anim);
    static bool isSubAnimation(int anim);
    static int getFilter(const Data::AnimationSet& set, const Clip& main, const Clip& sub);
};

// Box2D body view.
struct b2Vec2 {
    b2Vec2(float x, float y) : x(x), y(y) {}

    float x;
    float y;
};

class b2Body {
public:
    enum { e_sleepFlag = 8 };

    void SetLinearVelocity(const b2Vec2& velocity) { m_linearVelocity = velocity; }
    void WakeUp()
    {
        m_flags &= ~e_sleepFlag;
        m_sleepTime = 0.0f;
    }

    unsigned short m_flags;     // +0
    unsigned char unknown2[62];
    b2Vec2 m_linearVelocity;    // +64
    unsigned char unknown72[68];
    float m_sleepTime;          // +140
};

// Surface the character pushes against, reached through its contact record.
struct ContactSurface {
    unsigned char unknown0[40];
    glitch::core::vector3d<float> edge;   // +40
    unsigned char unknown52[100];
    glitch::core::vector3d<float> normal; // +152
};
struct CharacterContact {
    unsigned char unknown0[44];
    bool active;                // +44
    ContactSurface* surface;    // +48
};

class Character {
public:
    virtual void v0(); virtual void v1(); virtual void v2(); virtual void v3();
    virtual void v4(); virtual void v5(); virtual void v6(); virtual void v7();
    virtual void v8(); virtual void v9(); virtual void v10(); virtual void v11();
    virtual void v12(); virtual void v13(); virtual void v14(); virtual void v15();
    virtual void v16(); virtual void v17(); virtual void v18(); virtual void v19();
    virtual void v20(); virtual void v21(); virtual void v22();
    virtual glitch::core::vector3d<float> getPosition() const;                 // +0x5c
    virtual const glitch::core::quaternion& getRotation() const;               // +0x60
    virtual void v25(); virtual void v26();
    virtual void setPosition(const glitch::core::vector3d<float>& value);      // +0x6c
    virtual void v28(); virtual void v29(); virtual void v30();
    virtual b2Body* getBody();                                                 // +0x7c
    virtual void v32(); virtual void v33(); virtual void v34(); virtual void v35();
    virtual void v36(); virtual void v37(); virtual void v38(); virtual void v39();
    virtual void v40(); virtual void v41(); virtual void v42(); virtual void v43();
    virtual void v44(); virtual void v45(); virtual void v46(); virtual void v47();
    virtual void v48(); virtual void v49(); virtual void v50(); virtual void v51();
    virtual void v52(); virtual void v53(); virtual void v54(); virtual void v55();
    virtual void v56(); virtual void v57(); virtual void v58(); virtual void v59();
    virtual void v60(); virtual void v61(); virtual void v62(); virtual void v63();
    virtual void v64(); virtual void v65(); virtual void v66(); virtual void v67();
    virtual bool v68();                                                        // +0x110

    int getAnimationDataBaseID();
    void updateSubAnimation();
    bool isCurrentPlayer() const;
    bool isInAVehicle() const;
    bool isContactIdle() const { return contact && !contact->active; }
    static bool onAnimationEnd(Character* character, AnimationManager::Clip clip);

    unsigned char unobserved4[12];
    glitch::scene::ISceneNode* sceneNode;      // +0x10
    int unobserved14;
    CharacterContact* contact;                 // +0x18
    unsigned char unobserved1c[0x10];
    Data::AnimationSet animationSet;           // +0x2c
    unsigned char unobserved2e4[4];
    glitch::scene::ISceneNode* rootNode;       // +0x2e8
    unsigned char unobserved2ec[0x45d - 0x2ec];
    bool motionLocked;                         // +0x45d
};

// Non-owning access. The inlined constructor leaves a label before the call made
// through it, which the retail block frequencies require.
template <class T>
class Handle {
public:
    explicit Handle(T* object) : object(object) {}
    T* operator->() const { return object; }

private:
    T* object;
};

class ScriptManager {
public:
    static ScriptManager* getInstance();
    bool isInCinematic() const;
};

class CharacterSFXManager {
public:
    static CharacterSFXManager* getInstance();
    void triggerAnimationMapSound(Character* character, int soundMap, int from, int to,
                                  bool looped) const;
};

// Playback position of one animator.
class Timeline {
public:
    virtual void v0(); virtual void v1(); virtual void v2(); virtual void v3();
    virtual void v4(); virtual void v5(); virtual void v6(); virtual void v7();
    virtual void v8(); virtual void v9(); virtual void v10();
    virtual int getStart() const; // +0x2c
    virtual int getEnd() const;   // +0x30
    int getTime() const { return time; }

    int time;                   // +4
};
class SceneNodeAnimator {
public:
    virtual void v0(); virtual void v1(); virtual void v2(); virtual void v3();
    virtual void v4(); virtual void v5(); virtual void v6(); virtual void v7();
    virtual void v8(); virtual void v9(); virtual void v10(); virtual void v11();
    virtual void v12(); virtual void v13(); virtual void v14(); virtual void v15();
    virtual void v16();
    virtual Timeline* getTimeline(); // +0x44
};

// Animator-tree dispatch is observed through raw function tables.
struct ControlDispatch {
    void* unknown0[4];
    void (*apply)(void*, glitch::scene::ISceneNode*, int);     // +16
};
struct Control {
    const ControlDispatch* dispatch;
};
struct TreeNodeDispatch {
    void* unknown0[2];
    Control* (*getControl)(void*);                              // +8
};
struct TreeNode {
    const TreeNodeDispatch* dispatch;
};

class AnimatorTreeSelector {
public:
    void switchAnimation(int database, AnimationManager::Clip* clip, int blend,
                         AnimationManager::Clip* subClip, int filter);
    void setMainScale(float scale);
    void setSubScale(float scale);
    bool update(int elapsed, int mainAnimation, int subAnimation);

    const void* vtable;
    TreeNode* nodes[6];         // +4
    int current;                // +28
    SceneNodeAnimator* mainAnimator; // +32
    SceneNodeAnimator* subAnimator;  // +36
};

class CharacterAnimator {
public:
    CharacterAnimator();
    ~CharacterAnimator();

    bool isMainAnimationEnded() const;
    bool isSubAnimationEnded() const;
    bool isAnimationEnded(bool main) const;
    void animate(glitch::scene::ISceneNode* node);
    void updateMotion(bool extract, bool store, int lockedAxes);
    bool updateAnimation(int elapsed);
    void resetMotion(glitch::scene::ISceneNode* node, int time);
    bool setSubAnimation(const AnimationManager::Clip& clip, int blend);
    bool setMainAnimation(const AnimationManager::Clip& clip, int blend);
    bool setAnimationClip(const AnimationManager::Clip& clip, int blend);
    bool isCurrentSubAnimation(int animation) const;
    bool isCurrentMainAnimation(int animation) const;
    bool isCurrentAnimation(int animation, bool main) const;

    Data::AnimationSet animationSet;           // 0x000
    Character* character;                      // 0x2b8
    glitch::scene::ISceneNode* motionNode;     // 0x2bc
    int unknown2c0;                            // 0x2c0
    int unknown2c4;                            // 0x2c4
    unsigned char unknown2c8[8];
    void* tree;                                // 0x2d0
    AnimatorTreeSelector* selector;            // 0x2d4
    AnimationManager::Clip clip0;              // 0x2d8
    AnimationManager::Clip mainClip;           // 0x2f8
    AnimationManager::Clip subClip;            // 0x318
    AnimationManager::Clip clip3;              // 0x338
    AnimationManager::Clip clip4;              // 0x358
    int motionTime;                            // 0x378
    bool unknown37c;                           // 0x37c
    bool unknown37d;                           // 0x37d
    float timeScale;                           // 0x380
    bool enabled;                              // 0x384
    int priority;                              // 0x388
    glitch::core::vector3d<float> motion;      // 0x38c
    glitch::core::vector3d<float> lastPosition; // 0x398
};

// ---------------------------------------------------------------------------
// Bodies, retail address order.

// The scene names of all animations, indexed by animation number.
const char* allAnimNames[] = {
    "bo__player__bike_dirt_handgun9pts_front",
    "bo__player__bike_dirt_handgun9pts_left",
    "bo__player__bike_dirt_handgun9pts_right",
    "bo__player__bike_dirt_idle",
    "bo__player__bike_dirt_turn_left",
    "bo__player__bike_dirt_turn_right",
    "bo__player__bike_dirt_wheelie_back",
    "bo__player__bike_dirt_wheelie_front",
    "bo__player__bike_handgun9pts_front",
    "bo__player__bike_handgun9pts_left",
    "bo__player__bike_handgun9pts_right",
    "bo__player__bike_harley_handgun9pts_front",
    "bo__player__bike_harley_handgun9pts_left",
    "bo__player__bike_harley_handgun9pts_right",
    "bo__player__bike_harley_idle",
    "bo__player__bike_harley_turn_left",
    "bo__player__bike_harley_turn_right",
    "bo__player__bike_harley_wheelie_back",
    "bo__player__bike_harley_wheelie_front",
    "bo__player__bike_idle",
    "bo__player__bike_turn_left",
    "bo__player__bike_turn_right",
    "bo__player__bike_wheelie_back",
    "bo__player__bike_wheelie_front",
    "bo__player__boat_handgun9pts_front",
    "bo__player__boat_handgun9pts_left",
    "bo__player__boat_handgun9pts_right",
    "fl__civilian_all__prostrate",
    "fl__female__sprint",
    "fl__female__sprint_armed2handed",
    "fl__npc__wavehand",
    "fl__player__bat_idle",
    "fl__player__bike_dirt_reverse",
    "fl__player__bike_harley_reverse",
    "fl__player__bike_reverse",
    "fl__player__boat_seated_idle",
    "fl__player__car_seated_idle_hi",
    "fl__player__car_seated_idle_low",
    "fl__player__car_try_open_door_left",
    "fl__player__cover_1handed_idle_left",
    "fl__player__cover_1handed_idle_left_look",
    "fl__player__cover_1handed_idle_right",
    "fl__player__cover_1handed_idle_right_look",
    "fl__player__cover_1handed_shoot_idle",
    "fl__player__cover_1handed_walk_left",
    "fl__player__cover_1handed_walk_right",
    "fl__player__cover_duals_shoot_idle",
    "fl__player__cover_flame_thrower_idle_left",
    "fl__player__cover_flame_thrower_idle_right",
    "fl__player__cover_flame_thrower_shoot_idle",
    "fl__player__cover_flame_thrower_walk_left",
    "fl__player__cover_flame_thrower_walk_right",
    "fl__player__cover_rifle_idle_left",
    "fl__player__cover_rifle_idle_left_look",
    "fl__player__cover_rifle_idle_right",
    "fl__player__cover_rifle_idle_right_look",
    "fl__player__cover_rifle_shoot_idle",
    "fl__player__cover_rifle_walk_left",
    "fl__player__cover_rifle_walk_right",
    "fl__player__cut_cellphonetalk_idle_01",
    "fl__player__cut_cellphonetalk_idle_02",
    "fl__player__cut_gesture_annoyed_idle_01",
    "fl__player__cut_gesture_annoyed_idle_02",
    "fl__player__cut_gesture_annoyed_idle_03",
    "fl__player__cut_gesture_praying_idle",
    "fl__player__dead_idle",
    "fl__player__down_idle",
    "fl__player__jumpdown_idle",
    "fl__player__melee_idle",
    "fl__player__outofbreath",
    "fl__player__prostrate_armed",
    "fl__player__sprint",
    "fl__player__sprint_armed2handed",
    "fl__player__swim",
    "fl__player__swim_idle",
    "fl__roscoe__idle_sit",
    "fo__civilian_all__car_hit_back_01",
    "fo__civilian_all__car_hit_back_02",
    "fo__civilian_all__car_hit_front",
    "fo__civilian_all__car_hit_left",
    "fo__civilian_all__car_hit_right",
    "fo__civilian_all__run_fall",
    "fo__civilian_all__walk_in_da_shit",
    "fo__player__bat_flinch_01",
    "fo__player__bat_flinch_01_return",
    "fo__player__bat_flinch_02",
    "fo__player__bat_flinch_02_return",
    "fo__player__bat_flinch_03",
    "fo__player__bat_hit_01",
    "fo__player__bat_hit_01_return",
    "fo__player__bat_hit_02",
    "fo__player__bat_hit_02_return",
    "fo__player__bat_hit_03",
    "fo__player__bat_kick_01",
    "fo__player__bike_dirt_eject",
    "fo__player__bike_dirt_mount_left",
    "fo__player__bike_dirt_mount_right",
    "fo__player__bike_dirt_stand_idle",
    "fo__player__bike_dirt_stand_idle_burnout",
    "fo__player__bike_dirt_unmount_left",
    "fo__player__bike_dirt_unmount_right",
    "fo__player__bike_eject",
    "fo__player__bike_harley_eject",
    "fo__player__bike_harley_mount_left",
    "fo__player__bike_harley_mount_right",
    "fo__player__bike_harley_stand_idle",
    "fo__player__bike_harley_stand_idle_burnout",
    "fo__player__bike_harley_unmount_left",
    "fo__player__bike_harley_unmount_right",
    "fo__player__bike_mount_left",
    "fo__player__bike_mount_right",
    "fo__player__bike_stand_idle",
    "fo__player__bike_stand_idle_burnout",
    "fo__player__bike_unmount_left",
    "fo__player__bike_unmount_right",
    "fo__player__car_close_door_from_inside_hi_left",
    "fo__player__car_close_door_from_inside_hi_right",
    "fo__player__car_close_door_from_inside_low_left",
    "fo__player__car_close_door_from_inside_low_right",
    "fo__player__car_close_door_left",
    "fo__player__car_close_door_right",
    "fo__player__car_eject_hi_left",
    "fo__player__car_eject_hi_right",
    "fo__player__car_eject_low_left",
    "fo__player__car_eject_low_right",
    "fo__player__car_enter_car_hi_left",
    "fo__player__car_enter_car_hi_right",
    "fo__player__car_enter_car_low_left",
    "fo__player__car_enter_car_low_right",
    "fo__player__car_exit_hi_left",
    "fo__player__car_exit_hi_right",
    "fo__player__car_exit_low_left",
    "fo__player__car_exit_low_right",
    "fo__player__car_open_door_left",
    "fo__player__car_open_door_right",
    "fo__player__car_throw_driver_out_hi_left",
    "fo__player__car_throw_driver_out_hi_right",
    "fo__player__car_throw_driver_out_low_left",
    "fo__player__car_throw_driver_out_low_right",
    "fo__player__car_thrown_out_hi_left",
    "fo__player__car_thrown_out_hi_right",
    "fo__player__car_thrown_out_low_left",
    "fo__player__car_thrown_out_low_right",
    "fo__player__climb1m",
    "fo__player__climb50cm",
    "fo__player__climb_from_water",
    "fo__player__combat_hand_block_01",
    "fo__player__combat_hand_kick_01",
    "fo__player__combat_hand_kick_02",
    "fo__player__cover_1handed_idle_left_to_1handed_shoot",
    "fo__player__cover_1handed_idle_left_to_duals_shoot",
    "fo__player__cover_1handed_idle_right_to_1handed_shoot",
    "fo__player__cover_1handed_idle_right_to_duals_shoot",
    "fo__player__cover_1handed_reload",
    "fo__player__cover_1handed_shoot",
    "fo__player__cover_1handed_shoot_to_1handed_idle_left",
    "fo__player__cover_duals_reload",
    "fo__player__cover_duals_shoot",
    "fo__player__cover_duals_shoot_to_1handed_idle_left",
    "fo__player__cover_flame_thrower_idle_left_to_flame_thrower_shoot",
    "fo__player__cover_flame_thrower_idle_right_to_flame_thrower_shoot",
    "fo__player__cover_flame_thrower_reload",
    "fo__player__cover_flame_thrower_shoot",
    "fo__player__cover_flame_thrower_shoot_to_flame_thrower_idle_left",
    "fo__player__cover_grenade_throw",
    "fo__player__cover_rifle_idle_left_to_rifle_shoot",
    "fo__player__cover_rifle_idle_right_to_rifle_shoot",
    "fo__player__cover_rifle_reload",
    "fo__player__cover_rifle_shoot",
    "fo__player__cover_rifle_shoot_to_rifle_idle_left",
    "fo__player__cut_cellphonetalk_answer",
    "fo__player__cut_cellphonetalk_hangup",
    "fo__player__cut_cellphonetalk_hardhand",
    "fo__player__cut_gesture_annoyed_to_idle",
    "fo__player__cut_gesture_comehere_02",
    "fo__player__cut_gesture_crackinghands",
    "fo__player__cut_gesture_crying_01",
    "fo__player__cut_gesture_crying_02",
    "fo__player__cut_gesture_handshake",
    "fo__player__cut_gesture_pickup",
    "fo__player__cut_gesture_piss_idle",
    "fo__player__cut_gesture_piss_start",
    "fo__player__cut_gesture_smoking",
    "fo__player__cut_gesture_talk_angryhand",
    "fo__player__cut_gesture_talk_rollingshoulders",
    "fo__player__cut_gesture_taunt",
    "fo__player__cut_gesture_whispering",
    "fo__player__down_kicked",
    "fo__player__down_to_idle",
    "fo__player__fire_roll",
    "fo__player__helico_eject",
    "fo__player__hurdle",
    "fo__player__idle_to_dead_01",
    "fo__player__idle_to_dead_02",
    "fo__player__jump_run",
    "fo__player__jump_walk",
    "fo__player__jumpdown_land",
    "fo__player__jumpdown_land_crash",
    "fo__player__jumpdown_land_roll",
    "fo__player__melee_flinch_01",
    "fo__player__melee_flinch_01_return",
    "fo__player__melee_flinch_02",
    "fo__player__melee_flinch_02_return",
    "fo__player__melee_flinch_03",
    "fo__player__melee_hit_01",
    "fo__player__melee_hit_01_return",
    "fo__player__melee_hit_02",
    "fo__player__melee_hit_02_return",
    "fo__player__melee_hit_03",
    "ml__civilian_female__idle",
    "ml__civilian_female__run",
    "ml__civilian_female__walk",
    "ml__civilian_male__idle",
    "ml__civilian_male__run",
    "ml__civilian_male__walk",
    "ml__player__backrun",
    "ml__player__backwalk",
    "ml__player__idle",
    "ml__player__run",
    "ml__player__walk",
    "mo__player__turn",
    "sl__civilian_all__hands_up",
    "sl__civilian_female__idle",
    "sl__civilian_female__idle_armed2handed",
    "sl__civilian_female__run",
    "sl__civilian_female__run_armed2handed",
    "sl__civilian_female__walk",
    "sl__civilian_female__walk_armed2handed",
    "sl__civilian_male__chat_cross_arms",
    "sl__civilian_male__idle",
    "sl__civilian_male__run",
    "sl__civilian_male__walk",
    "sl__player__backrun",
    "sl__player__backrun_armed2handed",
    "sl__player__backrun_bazooka",
    "sl__player__backrun_flame_thrower",
    "sl__player__backwalk",
    "sl__player__backwalk_armed2handed",
    "sl__player__backwalk_bazooka",
    "sl__player__backwalk_flame_thrower",
    "sl__player__fire_burn",
    "sl__player__idle",
    "sl__player__idle_armed2handed",
    "sl__player__idle_bazooka",
    "sl__player__idle_flame_thrower",
    "sl__player__run",
    "sl__player__run_armed2handed",
    "sl__player__run_bazooka",
    "sl__player__run_flame_thrower",
    "sl__player__walk",
    "sl__player__walk_armed2handed",
    "sl__player__walk_bazooka",
    "sl__player__walk_flame_thrower",
    "so__civilian_all__say_hello",
    "so__civilian_all__sneeze",
    "so__civilian_female__walk_put_hair_in_place",
    "so__player__camera_front",
    "so__player__combat_hand_idle",
    "so__player__cut_angry_armsonwaist",
    "so__player__cut_angry_disappointed",
    "so__player__cut_angry_idle",
    "so__player__cut_angry_point_and_crossarms",
    "so__player__cut_comehere_01",
    "so__player__cut_crackinghands",
    "so__player__cut_disagree",
    "so__player__cut_gesture_pointback",
    "so__player__cut_gesture_pointfront",
    "so__player__cut_gesture_pointleft",
    "so__player__cut_gesture_pointright",
    "so__player__cut_itch_shoulder",
    "so__player__cut_listen_agree",
    "so__player__cut_listen_angry_01",
    "so__player__cut_listen_angry_02",
    "so__player__cut_listen_angry_ashamed",
    "so__player__cut_listen_arms_crossed_idle",
    "so__player__cut_listen_bothhands",
    "so__player__cut_listen_happy_air_punch01",
    "so__player__cut_listen_happy_air_punch02",
    "so__player__cut_listen_happy_laughing",
    "so__player__cut_listen_happy_robbing_hands",
    "so__player__cut_listen_moving_head",
    "so__player__cut_listen_stressed_confuse",
    "so__player__cut_listen_stressed_itch_arm",
    "so__player__cut_listen_stressed_look_around",
    "so__player__cut_shrug_02",
    "so__player__cut_splutter",
    "so__player__cut_talk_angry_01",
    "so__player__cut_talk_angry_02",
    "so__player__cut_talk_angry_bothhands",
    "so__player__cut_talk_angry_bothhands_02",
    "so__player__cut_talk_bothhands_01",
    "so__player__cut_talk_bothhands_02",
    "so__player__cut_talk_bothhands_03",
    "so__player__cut_talk_bothhands_04",
    "so__player__cut_talk_bothhands_05",
    "so__player__cut_talk_happy_bothhands_02",
    "so__player__cut_talk_happy_bothhands_03",
    "so__player__cut_talk_happy_onehand",
    "so__player__cut_talk_onehand_01",
    "so__player__cut_talk_onehand_02",
    "so__player__cut_talk_onehand_03",
    "so__player__cut_talk_onehand_04",
    "so__player__cut_talk_stressed_look_around",
    "so__player__cut_talk_stressed_look_back",
    "so__player__cut_talk_stressed_look_left",
    "so__player__cut_talk_stressed_look_right",
    "so__player__fire_try_extinguish",
    "so__player__gun_1handed_reload",
    "so__player__gun_bazooka_reload",
    "so__player__gun_duals_reload",
    "so__player__gun_flame_thrower_reload",
    "so__player__gun_rifle_hi_reload",
    "so__player__gun_rifle_reload",
    "wo__player__duals9pts_down",
    "wo__player__duals9pts_front",
    "wo__player__duals9pts_left",
    "wo__player__duals9pts_left_down",
    "wo__player__duals9pts_left_up",
    "wo__player__duals9pts_right",
    "wo__player__duals9pts_right_down",
    "wo__player__duals9pts_right_up",
    "wo__player__duals9pts_up",
    "wo__player__flame_thrower_down",
    "wo__player__flame_thrower_front",
    "wo__player__flame_thrower_left",
    "wo__player__flame_thrower_left_down",
    "wo__player__flame_thrower_left_up",
    "wo__player__flame_thrower_right",
    "wo__player__flame_thrower_right_down",
    "wo__player__flame_thrower_right_up",
    "wo__player__flame_thrower_up",
    "wo__player__grenade_aim_down",
    "wo__player__grenade_aim_front",
    "wo__player__grenade_aim_left",
    "wo__player__grenade_aim_left_down",
    "wo__player__grenade_aim_left_up",
    "wo__player__grenade_aim_right",
    "wo__player__grenade_aim_right_down",
    "wo__player__grenade_aim_right_up",
    "wo__player__grenade_aim_up",
    "wo__player__grenade_throw_down",
    "wo__player__grenade_throw_front",
    "wo__player__grenade_throw_left",
    "wo__player__grenade_throw_left_down",
    "wo__player__grenade_throw_left_up",
    "wo__player__grenade_throw_right",
    "wo__player__grenade_throw_right_down",
    "wo__player__grenade_throw_right_up",
    "wo__player__grenade_throw_up",
    "wo__player__handgun9pts_down",
    "wo__player__handgun9pts_front",
    "wo__player__handgun9pts_left",
    "wo__player__handgun9pts_left_down",
    "wo__player__handgun9pts_left_up",
    "wo__player__handgun9pts_right",
    "wo__player__handgun9pts_right_down",
    "wo__player__handgun9pts_right_up",
    "wo__player__handgun9pts_up",
    "wo__player__rifle9pts_down",
    "wo__player__rifle9pts_front",
    "wo__player__rifle9pts_left",
    "wo__player__rifle9pts_left_down",
    "wo__player__rifle9pts_left_up",
    "wo__player__rifle9pts_right",
    "wo__player__rifle9pts_right_down",
    "wo__player__rifle9pts_right_up",
    "wo__player__rifle9pts_up",
    "wo__player__rifle_hi_9pts_down",
    "wo__player__rifle_hi_9pts_front",
    "wo__player__rifle_hi_9pts_left",
    "wo__player__rifle_hi_9pts_left_down",
    "wo__player__rifle_hi_9pts_left_up",
    "wo__player__rifle_hi_9pts_right",
    "wo__player__rifle_hi_9pts_right_down",
    "wo__player__rifle_hi_9pts_right_up",
    "wo__player__rifle_hi_9pts_up",
    "zz__game__last_animation",
    "fl__alligator__idle",
    "fl__alligator__run",
    "fl__alligator__swim",
    "fl__alligator__swim_idle",
    "fl__alligator__walk",
    "fo__alligator__attack_01",
    "fo__alligator__attack_02",
    "fo__alligator__bite",
    "fo__alligator__die",
    "fo__alligator__hurted",
    "zz__alligator__last_animation",
};

CharacterAnimator::CharacterAnimator()
    : motionNode(0), unknown2c0(0), unknown2c4(0), tree(0), selector(0), motionTime(0),
      unknown37c(false), unknown37d(false), timeScale(1.0f), enabled(true), priority(125)
{
    subClip.anim = -2;
}

CharacterAnimator::~CharacterAnimator()
{
}

bool CharacterAnimator::isMainAnimationEnded() const
{
    return mainClip.finished;
}

bool CharacterAnimator::isSubAnimationEnded() const
{
    return subClip.finished;
}

bool CharacterAnimator::isAnimationEnded(bool main) const
{
    if (main)
        return isMainAnimationEnded();
    return isSubAnimationEnded();
}

void CharacterAnimator::animate(glitch::scene::ISceneNode* node)
{
    TreeNode* current = selector->nodes[selector->current];
    Control* control = current->dispatch->getControl(current);
    control->dispatch->apply(control, node, motionTime);
}

// Takes the motion since the stored position from the motion node, stores its position,
// then zeroes the locked axes of the node.
void CharacterAnimator::updateMotion(bool extract, bool store, int lockedAxes)
{
    glitch::core::vector3d<float> position = motionNode->getPosition();
    if (extract) {
        glitch::core::vector3d<float> delta = position - lastPosition;
        delta.Z = 0.0f;
        motion = delta;
    }
    if (store)
        lastPosition = position;
    switch (lockedAxes) {
    case 0:
        break;
    case 1:
        position.X = 0.0f;
        break;
    case 2:
        position.Y = 0.0f;
        break;
    case 3:
        position.Z = 0.0f;
        break;
    case 4:
        position.X = 0.0f;
        position.Y = 0.0f;
        break;
    case 5:
        position.X = 0.0f;
        position.Z = 0.0f;
        break;
    case 6:
        position.Y = 0.0f;
        position.Z = 0.0f;
        break;
    case 7:
        position.X = 0.0f;
        position.Y = 0.0f;
        position.Z = 0.0f;
        break;
    }
    motionNode->setPosition(position);
}

void CharacterAnimator::resetMotion(glitch::scene::ISceneNode* node, int time)
{
    animate(node);
    updateMotion(false, true, time);
}

// Advances the animation tree by elapsed milliseconds, moves the character by the
// extracted motion, records which clips ended and reports them. Returns true once a
// main clip that does not loop has ended.
bool CharacterAnimator::updateAnimation(int elapsed)
{
    if (!tree)
        return true;
    const bool changed = selector->update(elapsed, mainClip.requestedAnim, subClip.requestedAnim);
    if (changed)
        unknown37c = true;
    if (motionNode && unknown37c) {
        const int lockedAxes = Handle<Character>(character)->v68() ? 4 : mainClip.mode == 8 ? 4 : 2;
        resetMotion(character->sceneNode, lockedAxes);
        unknown37c = false;
    }
    const float time = elapsed;
    motionTime = static_cast<int>(motionTime + time * timeScale);
    if (!selector->mainAnimator)
        return false;
    Timeline* main = selector->mainAnimator->getTimeline();
    Timeline* sub = selector->subAnimator ? selector->subAnimator->getTimeline() : 0;
    const int previousMain = main->getTime();
    const int previousSub = sub ? sub->getTime() : 0;
    animate(character->sceneNode);
    const int currentMain = main->getTime();
    const bool looped = previousMain > currentMain;

    if (character->isCurrentPlayer() && !ScriptManager::getInstance()->isInCinematic()) {
        const AnimationManager::Descriptor* descriptor =
            AnimationManager::getInstance()->getAnimationDescriptor(mainClip.clipId);
        if (descriptor->soundMap != -1) {
            const int from = previousMain - Handle<Timeline>(main)->getStart();
            const int to = currentMain - main->getStart();
            CharacterSFXManager::getInstance()->triggerAnimationMapSound(
                character, descriptor->soundMap, from, to, looped);
        }
    }

    if (sub) {
        const int currentSub = sub->getTime();
        const int end = sub->getEnd();
        subClip.finished = changed ? false : previousSub > currentSub || end - 1 <= currentSub;
    }

    const int mode = mainClip.mode;
    const bool vertical = mode == 9;
    if (mode == 9 || mainClip.mode == 7) {
        if (motionNode) {
            if (mode == 9)
                updateMotion(!looped, vertical, 4);
            else
                updateMotion(!looped, true, character->v68() ? 4 : 2);
        }
        if (looped) {
            // A restarted clip keeps the previous motion.
        } else {
            motion = character->getRotation() * motion;
            if (!character->isInAVehicle())
                Handle<glitch::scene::ISceneNode>(character->sceneNode)->updateAbsolutePosition(false);
            if (character->getBody() && !character->motionLocked) {
                if (character->isContactIdle()) {
                    Handle<Character>(character)->getBody()->SetLinearVelocity(
                        b2Vec2(motion.X / (time / 1000.0f) / 100.0f,
                               motion.Y / (time / 1000.0f) / 100.0f));
                } else {
                    glitch::core::vector3d<float> direction = -character->contact->surface->normal;
                    const ContactSurface* surface = character->contact->surface;
                    if (surface->edge.Z < -direction.Z) {
                        direction.X = surface->edge.X;
                        direction.Y = surface->edge.Y;
                    }
                    const glitch::core::vector3d<float> velocity(
                        motion.X / (time / 1000.0f) / 100.0f,
                        motion.Y / (time / 1000.0f) / 100.0f, 0.0f);
                    direction.Z = 0.0f;
                    direction.normalize();
                    const float dot = velocity.dotProduct(direction);
                    if (dot < 0.0f) {
                        direction *= dot;
                        character->getBody()->SetLinearVelocity(
                            b2Vec2(velocity.X - direction.X, velocity.Y - direction.Y));
                    } else {
                        character->getBody()->SetLinearVelocity(b2Vec2(velocity.X, velocity.Y));
                    }
                    character->contact->active = false;
                }
                character->getBody()->WakeUp();
            }
        }
    }

    const int end = main->getEnd();
    mainClip.finished = changed ? false : looped || end - 1 <= currentMain;

    if (subClip.finished) {
        if (subClip.onEnd)
            subClip.finished = !subClip.onEnd(character, subClip);
        else
            subClip.finished = !Character::onAnimationEnd(character, subClip);
    }
    if (mainClip.finished) {
        if (mainClip.mode == 8) {
            glitch::core::vector3d<float> position = character->rootNode->getAbsolutePosition();
            position.Z = character->getPosition().Z;
            character->setPosition(position);
            updateMotion(false, false, 4);
        }
        if (mainClip.onEnd)
            mainClip.finished = !mainClip.onEnd(character, mainClip);
        else
            mainClip.finished = !Character::onAnimationEnd(character, mainClip);
    }
    return !mainClip.loop && mainClip.finished;
}

// Animation -2 clears the sub layer, and -1 as the main animation means that none is set. A new
// sub clip starts as the main one when the main layer is empty.
bool CharacterAnimator::setSubAnimation(const AnimationManager::Clip& clip, int blend)
{
    const int current = subClip.anim;
    const int anim = clip.anim;
    if (anim != current) {
        if (mainClip.blendOut <= 0)
            blend = 0;
        if (anim != -2 || mainClip.anim == -1) {
            if (anim == -2 || mainClip.anim != -1) {
                subClip = clip;
                AnimatorTreeSelector* switcher = selector;
                const int database = character->getAnimationDataBaseID();
                const int filter = AnimationManager::getFilter(character->animationSet, mainClip, subClip);
                switcher->switchAnimation(database, &mainClip, blend, &subClip, filter);
            } else {
                mainClip = clip;
                if (AnimationManager::isSubAnimation(clip.clipId))
                    subClip = clip;
                selector->switchAnimation(character->getAnimationDataBaseID(), &mainClip, blend, 0, 0);
            }
        } else {
            selector->switchAnimation(character->getAnimationDataBaseID(), &mainClip, blend, 0, 0);
            subClip.anim = anim;
        }
        return true;
    }
    subClip.speed = clip.speed;
    selector->setSubScale(clip.speed);
    return false;
}

bool CharacterAnimator::setMainAnimation(const AnimationManager::Clip& clip, int blend)
{
    if (clip.anim == mainClip.anim) {
        mainClip.speed = clip.speed;
        selector->setMainScale(clip.speed);
        return false;
    }
    if (mainClip.mode == 8)
        blend = 0;
    mainClip = clip;
    if (AnimationManager::isFullAnimation(mainClip.clipId) || subClip.anim == -2) {
        subClip.anim = -2;
        selector->switchAnimation(character->getAnimationDataBaseID(), &mainClip, blend, 0, 0);
    } else {
        AnimatorTreeSelector* switcher = selector;
        const int database = character->getAnimationDataBaseID();
        const int filter = AnimationManager::getFilter(character->animationSet, mainClip, subClip);
        switcher->switchAnimation(database, &mainClip, blend, &subClip, filter);
    }
    return true;
}

bool CharacterAnimator::setAnimationClip(const AnimationManager::Clip& clip, int blend)
{
    if (!tree || clip.anim == -1)
        return false;
    const int scaledBlend = (int)((float)blend / timeScale);
    bool result;
    if (AnimationManager::isSubAnimation(clip.clipId)) {
        result = setSubAnimation(clip, scaledBlend);
    } else {
        result = setMainAnimation(clip, scaledBlend);
        if (result)
            character->updateSubAnimation();
    }
    return result;
}

bool CharacterAnimator::isCurrentSubAnimation(int animation) const
{
    const int current = subClip.clipId;
    const int requested = AnimationManager::getInstance()->getAnimation(animationSet, animation);
    return current - requested == 0;
}

bool CharacterAnimator::isCurrentMainAnimation(int animation) const
{
    if (animation >= 0)
        return mainClip.clipId == AnimationManager::getInstance()->getAnimation(animationSet, animation);
    return mainClip.anim == animation;
}

bool CharacterAnimator::isCurrentAnimation(int animation, bool main) const
{
    if (main)
        return isCurrentMainAnimation(animation);
    return isCurrentSubAnimation(animation);
}
