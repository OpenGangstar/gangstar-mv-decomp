// MenuManager::_drawMap. Adapted from gangstar-wch-decomp
// 69988911f45f44aa0abe5305ed57be7161e1d984, src/game/ui/MenuManager.cpp:1048
// (see src/game/rendering/WCH-LICENSE.txt).
// Miami differences from WCH:
// - Map's scaled size is computed inline.
// - Vehicles without a driver are skipped.
// - Markers are shifted by Map::s_iPadOffSet times the screen scale.
// - Type 22 markers are positioned but never drawn.

namespace glitch {
namespace core {
template <typename T> struct vector3d {
    T X;
    T Y;
    T Z;
};
}
}

class Application {
public:
    static Application* GetInstance();
    void GetScreenScaleFactors(float& x, float& y) const;
};

struct MapTexture {
    unsigned char unknown0[36];
    int width;   // +36
    int height;  // +40
};

class Map {
public:
    static Map* getInstance();
    static int s_iPadOffSet;

    void getScaledSize(int& width, int& height) const
    {
        const MapTexture* image = texture;
        const float inverse = 1.0f / scale;
        width = static_cast<int>(image->width * inverse);
        height = static_cast<int>(inverse * image->height);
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

class LevelObject {
public:
    static signed char s_type[];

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

    unsigned char unknown4[12];
    void* driver;              // +16
    unsigned char unknown20[16];
    unsigned char typeIndex;   // +36
    unsigned char unknown37[43];
    int itemType;              // +80
};

class Shop : public LevelObject {
public:
    bool unlocked() const;
};

class Item : public LevelObject {
public:
    bool unlocked() const;
};

class GameObjectManager {
public:
    static bool isVehicle(const LevelObject* object);
};

class WantedLevelManager {
public:
    static WantedLevelManager* getInstance();

    void* unknown0;
    int wantedLevel;  // +4
};

class AnimObject {
public:
    void SetPosition(float x, float y, float z);
    void Draw();
};

class TargetMarker {
public:
    static TargetMarker* getInstance();
    void draw() const;

    unsigned char unknown0[20];
    int x;  // +20
};

struct DrawMapTrackingLink {
    DrawMapTrackingLink* next;
    DrawMapTrackingLink* previous;
};

struct DrawMapTrackingNode : DrawMapTrackingLink {
    LevelObject* object;  // +8
    AnimObject* marker;   // +12
};

struct MiniMap {
    unsigned char unknown0[92];
    DrawMapTrackingLink trackedObjects;  // +92
};

class CHudManager {
public:
    static CHudManager* s_hudManager;

    unsigned char unknown0[156];
    MiniMap* minimap;  // +156
};

class MenuManager {
public:
    void _drawMap() const;

private:
    unsigned char unknown0[12];
    int left;     // +12
    int top;      // +16
    int right;    // +20
    int bottom;   // +24
    int offsetX;  // +28
};

void MenuManager::_drawMap() const
{
    Application* application = Application::GetInstance();
    float scaleX = 0;
    float scaleY = 0;
    application->GetScreenScaleFactors(scaleX, scaleY);
    const Map* map = Map::getInstance();
    const float minX = map->minX;
    const float minY = map->minY;
    const float maxX = map->maxX;
    const float maxY = map->maxY;
    int width;
    int height;
    Map::getInstance()->getScaledSize(width, height);

    DrawMapTrackingLink* head = &CHudManager::s_hudManager->minimap->trackedObjects;
    DrawMapTrackingLink* link = head->next;
    while (link != head) {
        DrawMapTrackingNode* node = static_cast<DrawMapTrackingNode*>(link);
        LevelObject* object = node->object;
        switch (LevelObject::s_type[object->typeIndex]) {
        case 21:
            if (!static_cast<Shop*>(object)->unlocked()) {
                link = link->next;
                continue;
            }
            break;
        case 24:
            if (object->itemType == 5
                && (WantedLevelManager::getInstance()->wantedLevel <= 0
                    || !static_cast<Item*>(object)->unlocked())) {
                link = link->next;
                continue;
            }
            break;
        }
        if (!object->driver && GameObjectManager::isVehicle(object)) {
            link = link->next;
            continue;
        }

        const glitch::core::vector3d<float> position = object->GetPosition();
        const float positionY = position.Y;
        const int x = static_cast<int>(width * ((position.X - minX) / (maxX - minX)));
        if (__builtin_expect(left <= x, 1)) {
            const int y = static_cast<int>(height * ((-positionY - minY) / (maxY - minY)));
            if (__builtin_expect(top <= y && right >= x && bottom >= y, 1)) {
                AnimObject* marker = node->marker;
                marker->SetPosition(offsetX - left + x - Map::s_iPadOffSet * scaleX, y - top, 0);
                if (LevelObject::s_type[object->typeIndex] != 22)
                    marker->Draw();
            }
        }
        link = link->next;
    }

    TargetMarker* target = TargetMarker::getInstance();
    target->x = static_cast<int>(target->x - Map::s_iPadOffSet * scaleX);
    TargetMarker::getInstance()->draw();
}
