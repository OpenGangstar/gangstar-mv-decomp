// Reconstructed from Miami retail assembly.

namespace glitch {
namespace core {

template <class T>
class vector3d
{
public:
    vector3d() : X(0), Y(0), Z(0) {}
    vector3d(const vector3d& other) : X(other.X), Y(other.Y), Z(other.Z) {}

    T X, Y, Z;
};

} // namespace core
} // namespace glitch

class SoundManager
{
public:
    static SoundManager* getInstance();
    void fireAndForget(int sound, const glitch::core::vector3d<float>* position, bool loop, int flags);
    void fireAndForget(int sound, const glitch::core::vector3d<float>& position)
    {
        fireAndForget(sound, &position, false, 0);
    }
};

class Character
{
public:
    virtual void characterVirtual();
};

class PlayerBase
{
public:
    virtual void playerBaseVirtual();
};

class Player : public PlayerBase, public Character
{
public:
    static Player* s_player;
};

class Vehicle
{
public:
    virtual void v0(); virtual void v1(); virtual void v2(); virtual void v3();
    virtual void v4(); virtual void v5(); virtual void v6(); virtual void v7();
    virtual void v8(); virtual void v9(); virtual void v10(); virtual void v11();
    virtual void v12(); virtual void v13(); virtual void v14(); virtual void v15();
    virtual void v16(); virtual void v17(); virtual void v18(); virtual void v19();
    virtual void v20(); virtual void v21(); virtual void v22();
    virtual glitch::core::vector3d<float> GetPosition() const;
    virtual void v24(); virtual void v25(); virtual void v26(); virtual void v27();
    virtual void v28(); virtual void v29(); virtual void v30(); virtual void v31();
    virtual void v32(); virtual void v33(); virtual void v34(); virtual void v35();
    virtual void v36(); virtual void v37(); virtual void v38(); virtual void v39();
    virtual void v40(); virtual void v41(); virtual void v42(); virtual void v43();
    virtual void v44(); virtual void v45(); virtual void v46(); virtual void v47();
    virtual void v48(); virtual void v49(); virtual void v50(); virtual void v51();
    virtual void v52();
    virtual int getLandingSound();

    bool isAirborne() const;
    bool hasAWheelDown() const;
    void _adjustEnginePitch(unsigned int gear);

    char m_pad04[0x180 - 0x04];
    unsigned int m_flags180;            // 0x180
    char m_pad184[0x1a8 - 0x184];
    bool m_x1a8;                        // 0x1a8
    char m_pad1a9[0x224 - 0x1a9];
    bool m_wasAirborne;                 // 0x224
    char m_pad225[0x280 - 0x225];
    Character* m_driver;                // 0x280
};

class Boat : public Vehicle
{
public:
    void playDriveSfx(unsigned int gear);
};

void Boat::playDriveSfx(unsigned int gear)
{
    if (!(m_flags180 & 0x10))
        return;
    Character* driver = m_driver;
    if (Player::s_player != driver)
        return;
    if (isAirborne() && !m_x1a8)
        m_wasAirborne = true;
    if (m_wasAirborne && hasAWheelDown())
    {
        m_wasAirborne = false;
        SoundManager::getInstance()->fireAndForget(getLandingSound(), GetPosition());
    }
    if (gear > 1)
        _adjustEnginePitch(gear);
}
