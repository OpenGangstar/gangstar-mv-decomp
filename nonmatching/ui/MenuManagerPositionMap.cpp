// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/ui/MenuManager.cpp:1532. See src/game/world/WCH-LICENSE.txt.
// Nonmatching research source; see MenuManagerPositionMap.md.
//
// Miami adds screen-scale aware clamping: the view may scroll past the map
// texture by a third of its width (left) or an eighth of its height (top),
// and the far limits grow with the screen scale factors (480x320 base).

namespace glitch {
namespace core {
template <class T>
struct vector2d {
    T X;
    T Y;
};
}  // namespace core
}  // namespace glitch

class Application {
public:
    static Application* GetInstance();
    void GetScreenScaleFactors(float& x, float& y) const;
};

// Map texture view used for the minimap image; the integer size is at 36/40.
struct MapTexture {
    unsigned char unknown0[36];
    int width;   // 36
    int height;  // 40
};

// Partial Map storage confirmed by this routine.
class Map {
public:
    static Map* getInstance();

    MapTexture* texture;  // 0
    int unknown4;
    float scale;          // 8
    float offsetX;        // 12
    float offsetY;        // 16
    int unknown20;
    int unknown24;
    int left;             // 28
    int top;              // 32
    int right;            // 36
    int bottom;           // 40
    float minX;           // 44
    float minY;           // 48
    float maxX;           // 52
    float maxY;           // 56
};

// Partial storage view of the map viewport fields.
class MenuManager {
public:
    void _positionMapOnPoint(glitch::core::vector2d<float>& point);

private:
    const void* vtable;
    int width;    // 4
    int height;   // 8
    int left;     // 12
    int top;      // 16
    int right;    // 20
    int bottom;   // 24
    int unknown28;
    float zoom;   // 32
};

void MenuManager::_positionMapOnPoint(glitch::core::vector2d<float>& point)
{
    float scaleX = 0.0f;
    float scaleY = 0.0f;
    Application::GetInstance()->GetScreenScaleFactors(scaleX, scaleY);

    int marginX = width / 3;
    int marginY = height / 8;

    Map* map = Map::getInstance();
    float minX = map->minX;
    float minY = map->minY;
    float normalizedX = map->maxX;
    float maxY = map->maxY;
    normalizedX -= minX;
    normalizedX = (point.X - minX) / normalizedX;
    float normalizedY = (-point.Y - minY) / (maxY - minY);

    MapTexture* texture = Map::getInstance()->texture;
    float textureWidth = texture->width;
    int x = static_cast<int>(normalizedX * textureWidth);
    float textureHeight = texture->height;
    int y = static_cast<int>(normalizedY * textureHeight);

    x = static_cast<int>(x - width / (scaleX * 2.0f));
    y = static_cast<int>(y - height / (scaleY * 2.0f));

    if (x < -marginX) {
        x = -marginX;
    } else {
        textureWidth += (scaleX - 1.0f) * 480.0f;
        float slackX = marginX / 3;
        if (x + width > textureWidth + slackX)
            x = static_cast<int>(slackX + (textureWidth - width));
    }

    if (y < -marginY) {
        y = -marginY;
    } else {
        textureHeight += (scaleY - 1.0f) * 320.0f;
        float slackY = marginY;
        if (y + height > textureHeight + slackY)
            y = static_cast<int>(slackY + (textureHeight - height));
    }

    left = x;
    top = y;
    right = x + width;
    bottom = y + height;
    zoom = 1.0f;

    Map::getInstance()->scale = zoom;
    Map* offsets = Map::getInstance();
    offsets->offsetX = 0.0f;
    offsets->offsetY = 0.0f;
    Map* viewport = Map::getInstance();
    viewport->left = left;
    viewport->top = top;
    viewport->right = right;
    viewport->bottom = bottom;
}
