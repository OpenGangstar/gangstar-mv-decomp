// Nonmatching candidates for Character::enable (0x310e4c) and Character::enterVehicle
// (0x3176fc). Compile with the class views of src/game/characters/CharacterVehicle.cpp.

void Character::enable()
{
    const int wasEnabled = asLevelObject()->isEnabled();
    asLevelObject()->enable();
    unknown1105 = false;
    unknown1119 = true;
    unknown1120 = 0;
    if (!wasEnabled) {
        dispatch->init(this);
        dispatch->setAnimation(this, 83, 1.0f, false, 1, 0, false);
        dispatch->setAnimation(this, 91, 1.0f, false, 1, 0, false);
    }
    physics->ResetPlaneGrounds();
}

void Character::enterVehicle(bool left, bool getIn, bool)
{
    unknown1080 = -1;
    unknown1076 = -1;
    unknown1084 = -1;
    if (!GameObjectManager::isBoat(reinterpret_cast<LevelObject*>(vehicle))) {
        Vehicle* target = vehicle;
        glitch::scene::ISceneNode* door = target->getNearestDoorDummy(dispatch->GetPosition(this));
        reparentNodeAndInheritOrientation(door, sceneNode);
    }
    AnimationManager::getInstance()->getDrivingAnimList(*this, *vehicle);
    if (vehicle->dispatch->hasDoors(vehicle) && vehicle->isDoorClosed(left))
        openVehicleDoor(left);
    else if (getIn)
        getInVehicle(*vehicle);
}
