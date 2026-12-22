// MenuManager::updateMarkers. Reconstructed from Miami retail assembly; no
// WCH counterpart.
// - Places the TargetMarker at the player's (or the player's vehicle's)
//   map position and hides it when off screen.
// - Advances the animation of every flagged minimap marker.

namespace glitch {
namespace core {
template <typename T> struct vector3d {
    vector3d() : X(0), Y(0), Z(0) {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d<T>& other) : X(other.X), Y(other.Y), Z(other.Z) {}

    vector3d<T>& operator=(const vector3d<T>& other)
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
}
}

struct MapTexture {
    unsigned char unknown0[36];
    int width;   // +36
    int height;  // +40
};

struct ScaledSize {
    int width;
    int height;
};

class Map {
public:
    static Map* getInstance();

    void getScaledSize(ScaledSize& size) const
    {
        const MapTexture* image = texture;
        const int imageWidth = image->width;
        const int imageHeight = image->height;
        const float inverse = 1.0f / scale;
        size.width = static_cast<int>(imageWidth * inverse);
        size.height = static_cast<int>(inverse * imageHeight);
    }

    MapTexture* texture;  // +0
    int unknown4;         // +4
    float scale;          // +8
    unsigned char unknown12[32];
    float minX;           // +44
    float minY;           // +48
    float maxX;           // +52
    float maxY;           // +56
};

class Positioned {
public:
    virtual void slot0();
    virtual void slot1();
    virtual void slot2();
    virtual void slot3();
    virtual void slot4();
    virtual void slot5();
    virtual void slot6();
    virtual void slot7();
    virtual void slot8();
    virtual void slot9();
    virtual void slot10();
    virtual void slot11();
    virtual void slot12();
    virtual void slot13();
    virtual void slot14();
    virtual void slot15();
    virtual void slot16();
    virtual void slot17();
    virtual void slot18();
    virtual void slot19();
    virtual void slot20();
    virtual void slot21();
    virtual void slot22();
    virtual glitch::core::vector3d<float> GetPosition() const;  // +92
};

class PlayerBase {
public:
    virtual void slot0();
    virtual void slot1();
    virtual void slot2();
    virtual void slot3();
    virtual void slot4();
    virtual void slot5();
    virtual void slot6();
    virtual void slot7();
    virtual void slot8();
    virtual void slot9();
    virtual void slot10();
    virtual void slot11();
    virtual void slot12();
    virtual void slot13();
    virtual void slot14();
    virtual void slot15();
    virtual void slot16();
    virtual Positioned* getVehicle() const;  // +68
};

class Player : public PlayerBase, public Positioned {
public:
    static Player* s_player;
};

class AnimObject {
public:
    void UpdateFrame(float elapsed);
};

class TargetMarker {
public:
    static TargetMarker* getInstance();

    unsigned char unknown0[16];
    bool visible;  // +16
    int x;         // +20
    int y;         // +24
};

struct MarkerLink {
    MarkerLink* next;
    MarkerLink* previous;
};

struct MarkerNode : MarkerLink {
    void* object;        // +8
    AnimObject* marker;  // +12
    bool animated;       // +16
};

struct MiniMap {
    unsigned char unknown0[92];
    MarkerLink trackedObjects;  // +92
};

class CHudManager {
public:
    static CHudManager* s_hudManager;

    unsigned char unknown0[156];
    MiniMap* minimap;  // +156
};

class MenuManager {
public:
    void updateMarkers(int elapsed);

private:
    unsigned char unknown0[12];
    int left;     // +12
    int top;      // +16
    int right;    // +20
    int bottom;   // +24
    int offsetX;  // +28
};

void MenuManager::updateMarkers(int elapsed)
{
    Player* player = Player::s_player;
    glitch::core::vector3d<float> position = player->GetPosition();
    if (Positioned* vehicle = player->getVehicle())
        position = vehicle->GetPosition();

    const Map* map = Map::getInstance();
    const float minX = map->minX;
    const float minY = map->minY;
    const float maxX = map->maxX;
    const float maxY = map->maxY;
    const float relativeX = (position.X - minX) / (maxX - minX);
    const float relativeY = (-position.Y - minY) / (maxY - minY);
    ScaledSize size;
    Map::getInstance()->getScaledSize(size);
    const int x = static_cast<int>(size.width * relativeX);
    const int y = static_cast<int>(size.height * relativeY);
    if (x >= left && y >= top && x <= right && y <= bottom) {
        const int markerX = offsetX - left + x;
        TargetMarker* target = TargetMarker::getInstance();
        target->x = markerX;
        target->y = y - top;
        TargetMarker::getInstance()->visible = true;
    } else {
        TargetMarker::getInstance()->visible = false;
    }

    MarkerLink* head = &CHudManager::s_hudManager->minimap->trackedObjects;
    for (MarkerLink* link = head->next; link != head; link = link->next) {
        MarkerNode* node = static_cast<MarkerNode*>(link);
        if (node->animated)
            node->marker->UpdateFrame(elapsed);
    }
}
