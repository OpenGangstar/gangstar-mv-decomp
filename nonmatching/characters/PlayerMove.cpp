// Reconstructed from Miami retail assembly; near miss, see PlayerMove.md.
// Fragment: it was compiled inside src/game/characters/Player.cpp, before Player::_SetTarget.
// Besides the declarations below, that file's class view needs CControlManager::isLocked() const
// and CameraManager::getLookAt() const and getPosition() const, both returning const Vector3&.

extern float gAutoDestinationCancelDot;
extern int gAutoDestinationCancelTimer;

namespace glitch {
namespace core {
class quaternion {
public:
    quaternion() : X(0.0f), Y(0.0f), Z(0.0f), W(1.0f) {}
    quaternion& operator=(const quaternion& other)
    {
        X = other.X;
        Y = other.Y;
        Z = other.Z;
        W = other.W;
        return *this;
    }
    quaternion& fromAngleAxis(float angle, const vector3d<float>& axis);
    vector3d<float> operator*(const vector3d<float>& vector) const;

    float X, Y, Z, W;
};
}
}

// While the player walks to an automatic destination, stick input only cancels the walk after it
// has pointed away from the destination for gAutoDestinationCancelTimer milliseconds.
void Player::move(float x, float y)
{
    if (Application::GetInstance()->controlManager->isLocked())
        return;
    moveX = x;
    stopFlag71c = y >= 1.0f;
    if (coverFlag) {
        if (y == 0.0f)
            return;
        Vector3 direction = (destination - GetPosition()).normalize();
        const Vector3& lookAt = CameraManager::getInstance()->getLookAt();
        Vector3 view = (lookAt - CameraManager::getInstance()->getPosition()).normalize();
        glitch::core::quaternion rotation;
        rotation = rotation.fromAngleAxis(-x, Vector3(0.0f, 0.0f, 1.0f));
        if (gAutoDestinationCancelDot >= direction.dotProduct(rotation * view)) {
            unsigned int time = Application::GetInstance()->device->timer->getTime();
            if (destinationCancelTime != 0) {
                if (time >= destinationCancelTime + gAutoDestinationCancelTimer) {
                    if (coverRange == 1) {
                        coverRange = 4;
                        coverFlag = false;
                    }
                    if ((stateFlags & 2) && !(movementFlags & 0x10000)) {
                        CHudManager::s_hudManager->activateScreen();
                        stopStealingVehicle();
                        drivingState = 0;
                        coverFlag = false;
                    }
                    destinationCancelTime = 0;
                }
            } else {
                destinationCancelTime = time;
            }
        } else {
            destinationCancelTime = 0;
        }
    } else {
        destinationCancelTime = 0;
    }
    if (!isDead())
        Character::move(x, y);
}
