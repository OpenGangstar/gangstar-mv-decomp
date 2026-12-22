// Reconstructed from Miami retail assembly.
// Partial Miami ABI view: Player's primary base is at +0 and the Character
// base at +4; slot and field names are provisional.

namespace glitch {
namespace core {
template<class T> class vector3d {
public:
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}

    T X, Y, Z;
};
}
}

class Character;
typedef bool (*AnimationEndCallback)(Character*, ...);

// Both bases are really polymorphic so GCC emits the ARM this-adjusting
// thunk; each class declares a bodiless virtual first, so this TU emits no
// vtables.
class Character {
public:
    virtual void characterKey();
    virtual void moveOutOfVehicle(bool animated);
    virtual void characterSlot2(); virtual void characterSlot3(); virtual void characterSlot4(); virtual void characterSlot5(); virtual void characterSlot6(); virtual void characterSlot7(); virtual void characterSlot8(); virtual void characterSlot9(); virtual void characterSlot10(); virtual void characterSlot11(); virtual void characterSlot12(); virtual void characterSlot13(); virtual void characterSlot14(); virtual void characterSlot15(); virtual void characterSlot16(); virtual void characterSlot17(); virtual void characterSlot18(); virtual void characterSlot19(); virtual void characterSlot20(); virtual void characterSlot21(); virtual void characterSlot22(); virtual void characterSlot23(); virtual void characterSlot24(); virtual void characterSlot25(); virtual void characterSlot26(); virtual void characterSlot27(); virtual void characterSlot28(); virtual void characterSlot29(); virtual void characterSlot30(); virtual void characterSlot31(); virtual void characterSlot32(); virtual void characterSlot33(); virtual void characterSlot34(); virtual void characterSlot35(); virtual void characterSlot36(); virtual void characterSlot37(); virtual void characterSlot38(); virtual void characterSlot39(); virtual void characterSlot40(); virtual void characterSlot41(); virtual void characterSlot42(); virtual void characterSlot43(); virtual void characterSlot44(); virtual void characterSlot45(); virtual void characterSlot46(); virtual void characterSlot47(); virtual void characterSlot48(); virtual void characterSlot49(); virtual void characterSlot50(); virtual void characterSlot51(); virtual void characterSlot52(); virtual void characterSlot53(); virtual void characterSlot54(); virtual void characterSlot55(); virtual void characterSlot56(); virtual void characterSlot57(); virtual void characterSlot58(); virtual void characterSlot59(); virtual void characterSlot60(); virtual void characterSlot61(); virtual void characterSlot62(); virtual void characterSlot63(); virtual void characterSlot64(); virtual void characterSlot65(); virtual void characterSlot66(); virtual void characterSlot67(); virtual void characterSlot68(); virtual void characterSlot69(); virtual void characterSlot70(); virtual void characterSlot71(); virtual void characterSlot72(); virtual void characterSlot73();
    virtual void setUpVectorSlot(const glitch::core::vector3d<float>& up); // +296
    virtual void characterSlot75(); virtual void characterSlot76(); virtual void characterSlot77(); virtual void characterSlot78(); virtual void characterSlot79(); virtual void characterSlot80(); virtual void characterSlot81(); virtual void characterSlot82(); virtual void characterSlot83(); virtual void characterSlot84(); virtual void characterSlot85(); virtual void characterSlot86(); virtual void characterSlot87(); virtual void characterSlot88(); virtual void characterSlot89(); virtual void characterSlot90(); virtual void characterSlot91(); virtual void characterSlot92(); virtual void characterSlot93(); virtual void characterSlot94(); virtual void characterSlot95(); virtual void characterSlot96(); virtual void characterSlot97();
    virtual void playAnimationSlot(int anim, float speed, int loop, int blendIn, int blendOut,
        void* callback); // +392

    void resetCollisions();
    void getOutOfVehicle(bool first, bool second);
    void goToIdle();
    void playAnimation(int anim, float speed, int loop, int blendIn, int blendOut, void* callback)
    {
        playAnimationSlot(anim, speed, loop, blendIn, blendOut, callback);
    }
    void setUpVector(const glitch::core::vector3d<float>& up)
    {
        setUpVectorSlot(up);
    }
    void playAnimation(int anim, float speed, bool loop, int blendIn, int blendOut, void* callback)
    {
        playAnimationSlot(anim, speed, loop, blendIn, blendOut, callback);
    }
};

class PlayerPrimary {
public:
    virtual void primaryKey();
    virtual void primarySlot1(); virtual void primarySlot2(); virtual void primarySlot3(); virtual void primarySlot4(); virtual void primarySlot5(); virtual void primarySlot6(); virtual void primarySlot7(); virtual void primarySlot8(); virtual void primarySlot9(); virtual void primarySlot10(); virtual void primarySlot11(); virtual void primarySlot12();
    virtual void setControl(int control); // +52
    virtual void primarySlot14(); virtual void primarySlot15(); virtual void primarySlot16(); virtual void primarySlot17(); virtual void primarySlot18(); virtual void primarySlot19(); virtual void primarySlot20();
    virtual void onExitVehicle(); // +84
};

class Player : public PlayerPrimary, public Character {
public:
    virtual void primaryKey();
    virtual void moveOutOfVehicle(bool animated);

    void ResetPlayerTest(bool);

    void stopDriving(bool);
    void cleanDriving();

private:
    unsigned char unknown8[0x464 - 0x8];
    unsigned int drivingFlags;  // +0x464
    unsigned char unknown1128[0x674 - 0x468];
    int exitVehicle;            // +0x674
};

void Player::moveOutOfVehicle(bool animated)
{
    stopDriving(true);
    getOutOfVehicle(true, animated);
    onExitVehicle();
    cleanDriving();
    drivingFlags &= ~4u;
    exitVehicle = 0;
    resetCollisions();
    drivingFlags = 0;
    goToIdle();
    setControl(0);
}
