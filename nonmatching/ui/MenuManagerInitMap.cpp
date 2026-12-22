// Adapted from WCH commit 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/ui/MenuManager.cpp (MenuManager::initMap). Its MIT notice is
// retained in WCH-LICENSE.txt. Miami keeps the full screen width for the map,
// clears the side panel offset and derives the maximum zoom from the map
// texture width over 480 pixels.

extern "C" float acosf(float);
extern "C" double sqrt(double);

namespace glitch {
namespace core {
inline float squareroot(const float value)
{
    return static_cast<float>(sqrt(static_cast<double>(value)));
}

template<class T>
class vector2d {
public:
    vector2d(T nx, T ny) : X(nx), Y(ny) {}

    T X;
    T Y;
};

template<class T>
class vector3d {
public:
    vector3d() {}
    vector3d(T nx, T ny, T nz) : X(nx), Y(ny), Z(nz) {}
    vector3d(const vector3d<T>& other) : X(other.X), Y(other.Y), Z(other.Z) {}

    vector3d<T>& operator=(const vector3d<T>& other)
    {
        X = other.X;
        Y = other.Y;
        Z = other.Z;
        return *this;
    }

    T dotProduct(const vector3d<T>& other) const { return X * other.X + Y * other.Y + Z * other.Z; }
    T getLength() const { return squareroot(X * X + Y * Y + Z * Z); }

    T X;
    T Y;
    T Z;
};

template<class T>
inline const T& min_(const T& a, const T& b)
{
    return a < b ? a : b;
}

template<class T>
inline const T& max_(const T& a, const T& b)
{
    return a < b ? b : a;
}

template<class T>
inline T clamp(const T& value, const T& low, const T& high)
{
    return min_(max_(value, low), high);
}
}
}

class Application {
public:
    static Application* GetInstance();
    void GetScreenDimensions(int& width, int& height) const;
};

struct MapTexture {
    unsigned char unknown0[36];
    int width;
};

class Map {
public:
    static Map* getInstance();

    MapTexture* texture;
    float rotation;
    unsigned char unknown8[20 - 8];
    int screenX;
    int screenY;
};

class TargetMarker {
public:
    static TargetMarker* getInstance();

    unsigned char unknown0[12];
    float angle;
};

class Positioned {
public:
    virtual void unknown0();
    virtual void unknown1();
    virtual void unknown2();
    virtual void unknown3();
    virtual void unknown4();
    virtual void unknown5();
    virtual void unknown6();
    virtual void unknown7();
    virtual void unknown8();
    virtual void unknown9();
    virtual void unknown10();
    virtual void unknown11();
    virtual void unknown12();
    virtual void unknown13();
    virtual void unknown14();
    virtual void unknown15();
    virtual void unknown16();
    virtual void unknown17();
    virtual void unknown18();
    virtual void unknown19();
    virtual void unknown20();
    virtual void unknown21();
    virtual void unknown22();
    virtual glitch::core::vector3d<float> GetPosition() const;
    virtual void unknown24();
    virtual void unknown25();
    virtual glitch::core::vector3d<float> GetFront() const;
};

class Vehicle : public Positioned {
};

class PlayerBase {
public:
    virtual void unknown0();
    virtual void unknown1();
    virtual void unknown2();
    virtual void unknown3();
    virtual void unknown4();
    virtual void unknown5();
    virtual void unknown6();
    virtual void unknown7();
    virtual void unknown8();
    virtual void unknown9();
    virtual void unknown10();
    virtual void unknown11();
    virtual void unknown12();
    virtual void unknown13();
    virtual void unknown14();
    virtual void unknown15();
    virtual void unknown16();
    virtual Vehicle* getVehicle();
};

class Player : public PlayerBase, public Positioned {
public:
    static Player* s_player;
};

class MenuManager {
public:
    void initMap();
    void _positionMapOnPoint(glitch::core::vector2d<float>& point);

private:
    int unknown0;
    int mapWidth;
    int mapHeight;
    unsigned char unknownc[28 - 12];
    int mapPanel;
    int unknown20;
    float maximumZoom;
};

void MenuManager::initMap()
{
    int height, width;
    Application::GetInstance()->GetScreenDimensions(width, height);
    mapWidth = width;
    mapPanel = 0;
    mapHeight = height;
    maximumZoom = static_cast<float>(Map::getInstance()->texture->width) / 480.0f;
    Map::getInstance()->rotation = 0.0f;
    int panel = mapPanel;
    Map* map = Map::getInstance();
    map->screenX = panel;
    map->screenY = 0;

    Player* player = Player::s_player;
    glitch::core::vector3d<float> position = player->GetPosition();
    Vehicle* vehicle = player->getVehicle();
    if (vehicle)
        position = vehicle->GetPosition();
    glitch::core::vector2d<float> point(position.X, position.Y);
    _positionMapOnPoint(point);

    glitch::core::vector3d<float> front = player->GetFront();
    if (vehicle)
        front = vehicle->GetFront();
    const float length = front.getLength();
    const float dot = front.dotProduct(glitch::core::vector3d<float>(0.0f, 1.0f, 0.0f));
    float cosine = dot / length;
    float angle = acosf(glitch::core::clamp(cosine, -1.0f, 1.0f));
    if (!(front.X > 0.0f))
        angle = -angle;
    TargetMarker::getInstance()->angle = angle;
}
