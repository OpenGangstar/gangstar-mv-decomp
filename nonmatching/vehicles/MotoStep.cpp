// Moto::step (_ZN4Moto4stepEv), Miami retail 0x3448e8, 2228 bytes. Near match, not compiled by any unit.
// Adapted from gangstar-wch-decomp Vehicle::step; see src/game/world/WCH-LICENSE.txt.
// Insert before Moto::Moto() in src/game/vehicles/Moto.cpp, which already has the declarations; see
// MotoStep.md. Best form measured: same size, one spill slot differs (sp+4 instead of sp+8).

static inline Vector3 upVector(const glitch::core::matrix4& matrix)
{
    return Vector3(matrix[8], matrix[9], matrix[10]);
}

static inline Vector3 crossProduct(const Vector3& forward, const Vector3& right)
{
    return Vector3(-forward.Y * right.Z + forward.Z * right.Y,
        -forward.Z * right.X + right.Z * forward.X,
        right.Y * -forward.X + forward.Y * right.X);
}

// One frame of the bike: load transfer moves the two suspension offsets, their difference pitches the
// body, and the shadow is laid on the ground heights under the wheels. Adapted from West Coast Hustle's
// Vehicle::step for two wheels.
void Moto::step()
{
    if (!isEnabled())
        return;
    turnAmount = 0.0f;
    if (driver && driver->isCurrentPlayer())
        UpdateCarTireTrails(1, 192);
    flags &= ~15u;
    previousVelocity = velocity;
    velocity = Vector3(body->m_linearVelocity.x, body->m_linearVelocity.y, velocity.Z);
    rotationZ = body->m_angle * -glitch::core::RADTODEG;
    _setYaw(rotationZ * glitch::core::DEGTORAD);

    const float m = mass;
    const float weight = m * 140.0f * 9.8f;
    const float damping = m * (velocity - previousVelocity).dotProduct(basisY) * 50.0f;
    const float stiffness = suspensionDown + suspensionUp;
    const float rearLoad = (weight + damping) * 0.5f * (1.0f / 280.0f) / -9.8f + wheels[1].f38;
    const float rear = stiffness * rearLoad / m / 3.0f;
    const float frontLoad = (weight - damping) * 0.5f * (1.0f / 280.0f) / -9.8f + wheels[0].f38;
    wheels[0].f3c += frontLoad * stiffness / m / 3.0f * 50.0f;
    wheels[1].f3c += rear * 50.0f;
    wheels[0].f3c = glitch::core::clamp(wheels[0].f3c, -suspensionDown, suspensionUp);
    wheels[1].f3c = glitch::core::clamp(wheels[1].f3c, -suspensionDown, suspensionUp);

    Vector3 forward = (wheels[0].wheelPosition + upVector(sceneNode->getAbsoluteTransformation()) * wheels[0].f3c)
        - (wheels[1].wheelPosition + upVector(sceneNode->getAbsoluteTransformation()) * wheels[1].f3c);
    Vector3 side = forward;
    side.rotateXYBy(-90.0, Vector3(0.0f, 0.0f, 0.0f));
    forward.normalize();
    side.normalize();
    Vector3 flatForward = wheels[0].wheelPosition - wheels[1].wheelPosition;
    Vector3 flatSide = flatForward;
    flatSide.rotateXYBy(-90.0, Vector3(0.0f, 0.0f, 0.0f));
    flatForward.normalize();
    flatSide.normalize();
    Vector3 normal = crossProduct(flatForward, flatSide);
    normal.normalize();
    pitchAngle = glitch::core::clamp(
        -acosf(glitch::core::clamp(forward.dotProduct(flatForward), -1.0f, 1.0f)), -0.9f, 0.9f);
    if (forward.dotProduct(normal) < 0.0f)
        pitchAngle = -pitchAngle;

    if (!isDead()) {
        bodyNode->setPosition(Vector3(0.0f, 0.0f, (wheels[0].f3c + wheels[1].f3c) * 0.5f));
        bodyNode->setRotation(glitch::core::quaternion(Vector3(-pitchAngle, 0.0f, 0.0f)));
    } else {
        bodyNode->setPosition(Vector3(0.0f, 0.0f, 0.0f));
        bodyNode->setRotation(glitch::core::quaternion(0.0f, 0.0f, 0.0f));
    }
    wheels[0].node->setPosition(wheels[0].position + Vector3(0.0f, 0.0f, wheelSpacing + wheels[0].f28));
    wheels[1].node->setPosition(wheels[1].position + Vector3(0.0f, 0.0f, wheelSpacing + wheels[1].f28));

    Vector3 ground = GetPosition();
    ground.Z = groundHeight + 3.0f;
    enabledSceneNode->setPosition(ground);
    const Vector3 surface = physics->material->normal;
    glitch::core::quaternion yaw;
    glitch::core::quaternion tilt;
    if (surface.dotProduct(Vector3(0.0f, 0.0f, 1.0f)) <= -1.0f)
        tilt.fromAngleAxis(glitch::core::PI, Vector3(0.0f, 0.0f, 1.0f));
    else
        tilt.rotationFromTo(physics->material->normal, Vector3(0.0f, 0.0f, 1.0f));
    yaw.fromAngleAxis(rotationZ * glitch::core::DEGTORAD, Vector3(0.0f, 0.0f, 1.0f));

    const Vector3 frontGround(-wheels[0].wheelPosition.X, -wheels[0].wheelPosition.Y, -wheels[0].f24);
    flatForward = Vector3(frontGround.X + wheels[1].wheelPosition.X, frontGround.Y + wheels[1].wheelPosition.Y,
        frontGround.Z + wheels[1].f24);
    flatSide = flatForward;
    flatSide.rotateXYBy(-90.0, Vector3(0.0f, 0.0f, 0.0f));
    flatForward.normalize();
    flatSide.normalize();
    normal = crossProduct(flatForward, flatSide);
    normal.normalize();
    glitch::core::matrix4 orientation;
    orientation[0] = flatSide.X;
    orientation[1] = flatSide.Y;
    orientation[2] = flatSide.Z;
    orientation[4] = flatForward.X;
    orientation[5] = flatForward.Y;
    orientation[6] = flatForward.Z;
    orientation[8] = normal.X;
    orientation[9] = normal.Y;
    orientation[10] = normal.Z;
    enabledSceneNode->setRotation(glitch::core::quaternion(orientation));
    for (int i = 0; i < wheelCount; ++i)
        wheels[i].f24 = 0.0f;
    accelerationAmount = 0.0f;
}
