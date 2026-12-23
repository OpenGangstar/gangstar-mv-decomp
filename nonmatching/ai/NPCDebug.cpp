// Near match for NPC::debug, written for the class view of src/game/ai/NPC.cpp: paste it
// before NPC::notifyAttacked in that file to compile it. See NPCDebug.md.

// Debug overlays: the attack ranges and the guard zone with its view cone.
void NPC::debug(glitch::video::IVideoDriver* driver)
{
    if (gDebugNPCAttackRange) {
        GS3DStuff::drawCircle(GetPosition(), 300.0f, 360, glitch::video::SColor(255, 255, 255, 255));
        if (getWeapon()) {
            GS3DStuff::drawCircle(GetPosition(), getWeapon()->getRange() * attackRange, 360,
                                  glitch::video::SColor(255, 255, 0, 0));
            GS3DStuff::drawCircle(GetPosition(), getWeapon()->getRange(), 360,
                                  glitch::video::SColor(255, 255, 0, 0));
        }
    }
    if (gDebugGuard && guardRadius > 0.0f && !isDead()) {
        {
            Vector3 center = getGuardZoneCenter();
            center.Z += 100.0f;
            GS3DStuff::drawCircle(center, guardRadius, 360, glitch::video::SColor(255, 255, 255, 255));
            Vector3 edge = center - glitch::core::quaternion(transformation.GetRotation())
                * Vector3(0.0f, guardRadius, 0.0f);
            GS3DStuff::draw3DLineBuffered(center, edge, glitch::video::SColor(255, 255, 255, 255));
        }
        {
            glitch::video::SColor color(255, 255, 255, 255);
            if (attacker) {
                color.g = 0;
                color.r = 0;
            }
            Vector3 position = GetPosition();
            position.Z += 100.0f;
            Vector3 front = GetFront();
            float range = getWeapon()->getRange();
            Vector3 end(position.X + front.X * range, position.Y + front.Y * range, position.Z);
            Vector3 side = end;
            side.rotateXYBy(guardAngle, position);
            GS3DStuff::draw3DLineBuffered(position, side, color);
            Vector3 otherSide = end;
            otherSide.rotateXYBy(-guardAngle, position);
            GS3DStuff::draw3DLineBuffered(position, otherSide, color);
            GS3DStuff::drawCircle(GetPosition(), guardRange, 360, color);
        }
    }
    Character::debug(driver);
}
