// Reconstructed from Miami retail assembly; names follow gangstar-wch-decomp
// 69988911f45f44aa0abe5305ed57be7161e1d984. See src/game/world/WCH-LICENSE.txt.

namespace glitch {
namespace core {
template <class T> struct vector3d { T X, Y, Z; };
}
}
typedef glitch::core::vector3d<float> vector3df;

// Base Camera hooks that are empty in the retail build.
class Camera {
public:
    void enter();
    void exit();
    void updateAngles(int x, int y);
    void updatePosition(float elapsed, const vector3df& target, float distance,
                        vector3df& position, vector3df& lookAt, float height, float angle);
    void zoom(float amount);
    void goToSide(bool left);
};

void Camera::enter() {}
void Camera::exit() {}
void Camera::updateAngles(int, int) {}
void Camera::updatePosition(float, const vector3df&, float, vector3df&, vector3df&, float, float) {}
void Camera::zoom(float) {}
void Camera::goToSide(bool) {}
