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

class Vehicle
{
public:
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
    virtual void v40(); virtual void v41(); virtual void v42(); virtual void v43();
    virtual void v44(); virtual void v45(); virtual void v46(); virtual void v47();
    virtual void v48(); virtual void v49(); virtual void v50(); virtual void v51();
    virtual void v52(); virtual void v53(); virtual void v54(); virtual void v55();
    virtual void v56(); virtual void v57(); virtual void v58(); virtual void v59();
    virtual void v60(); virtual void v61(); virtual void v62(); virtual void v63();
    virtual void v64(); virtual void v65(); virtual void v66(); virtual void v67();
    virtual void v68(); virtual void v69(); virtual void v70(); virtual void v71();
    virtual void v72(); virtual void v73(); virtual void v74(); virtual void v75();
    virtual void v76();
    virtual bool hasOccupants();

    void openDoorFromInside(bool left);
    void openDoor(bool left);
    void toggleInterior(bool show);
    void enableSkinning(bool enable);
    void setDoorAnim(const char* name, bool left);
    void showOccupants();
    glitch::core::vector3d<float> getDoorPosition(int door) const;

    char m_pad04[0x6c - 0x04];
    bool m_isPlayerVehicle;     // 0x6c
    char m_pad6d[0x3f4 - 0x6d];
    bool m_doorClosed[2];       // 0x3f4
    bool m_doorOpening[2];      // 0x3f6
    bool m_doorOpen[2];         // 0x3f8
};

static const char s_carExitCar[] = "car_exit_car";
static const char s_carOpenDoor[] = "car_open_door";

void Vehicle::openDoorFromInside(bool left)
{
    if (left)
        m_doorClosed[0] = false;
    else
        m_doorClosed[1] = false;
    toggleInterior(true);
    enableSkinning(true);
    setDoorAnim(s_carExitCar, left);
    if (m_isPlayerVehicle)
        SoundManager::getInstance()->fireAndForget(285, getDoorPosition(left ? 1 : 2));
    if (hasOccupants())
        showOccupants();
}

void Vehicle::openDoor(bool left)
{
    toggleInterior(true);
    enableSkinning(true);
    setDoorAnim(s_carOpenDoor, left);
    if (m_isPlayerVehicle)
        SoundManager::getInstance()->fireAndForget(285, getDoorPosition(left ? 1 : 2));
    if (left)
        m_doorOpen[0] = true;
    else
        m_doorOpen[1] = true;
    if (hasOccupants())
        showOccupants();
}
