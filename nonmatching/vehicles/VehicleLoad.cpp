// NONMATCHING: Vehicle::Load 0x34d7e0, see VehicleLoad.md.
// Function body for src/game/vehicles/Vehicle.cpp (unit tu-vehicle), which holds all types it uses.

// Fields of the definition record, the scene nodes of a vehicle that has no node pool, and the
// engine sounds.
void Vehicle::Load(const Structs::Vehicle& data)
{
    LevelObject::Load(data, 0);
    switch (GetMetatype()) {
    case 58:
    case 59:
    case 96:
    case 184:
        engineLoadFlag = false;
        break;
    }
    vehicleIndex = data.vehicleIndex;
    enterAnim = reinterpret_cast<unsigned char*>(data.enterAnim);
    exitAnim = reinterpret_cast<unsigned char*>(data.exitAnim);
    init3a8 = data.value16;
    controlType = data.controlType;
    init118 = data.value132;
    init8c = data.value112;
    forwardForce = data.forwardForce;
    reverseForce = data.reverseForce * data.reverseScale;
    init98 = data.mass;
    inita4 = init98 * 9.80665016174316;
    inita8 = data.value128;
    initac = data.value88;
    inita0 = data.value224;
    skidThreshold = data.skidThreshold;
    maxSpeed2a0 = static_cast<float>(data.maxSpeed) * 1000.0f / 3600.0f;
    defaultRadioStation = data.radioStation;
    inite8 = data.value204;
    initec = data.value192;
    initf0 = data.value196;
    initf4 = data.value200;
    trailWidth = data.trailWidth;
    initfc = data.value228;
    initb8 = data.value124;
    initb0 = data.value92;
    init108 = data.value208;
    init10c = data.value212;
    lowVehicle = data.lowVehicle;
    init144 = data.value68;
    damageFactor = data.damageFactor;
    maxHealth = data.maxHealth;
    health = data.health;
    achievementId = data.achievementId;
    init3b0 = data.value172;
    init3b4 = data.value160;
    init3b8 = data.value108;
    init3bc = data.value148;
    init3c0 = data.value144;
    init148 = data.value116;
    doorAnimSpeed = data.doorAnimSpeed;
    if (!hasSceneNodePool()) {
        GS3DStuff::SetColor(sceneNode, glitch::video::SColor(255, 102, 102, 102), GS3DStuff::Color3);
        GS3DStuff::SetColor(sceneNode, glitch::video::SColor(255, 229, 229, 229), GS3DStuff::Color2);
        Device* device = Application::GetInstance()->GetDevice();
        Vector3 angles;
        GetRotation().toEulerDegree(angles);
        rotationX = angles.X;
        rotationY = angles.Y;
        rotationZ = angles.Z;
        morphingMesh = static_cast<glitch::collada::CRootSceneNode*>(sceneNode)->morphing->mesh;
        leftDoorAnimator = glitch::collada::CColladaDatabase::constructAnimator(
            reinterpret_cast<const char*>(enterAnim), &glitch::collada::CColladaDatabase::DefaultFactory);
        rightDoorAnimator = glitch::collada::CColladaDatabase::constructAnimator(
            reinterpret_cast<const char*>(exitAnim), &glitch::collada::CColladaDatabase::DefaultFactory);
        leftDoorAnimator->getTimelineCtrl()->setLoop(false);
        leftDoorAnimator->getTimelineCtrl()->setCurrentTime(leftDoorAnimator->getTimelineCtrl()->endTime);
        sceneNode->addAnimator(leftDoorAnimator);
        leftDoorAnimator->drop();
        rightDoorAnimator->getTimelineCtrl()->setLoop(false);
        rightDoorAnimator->getTimelineCtrl()->setCurrentTime(rightDoorAnimator->getTimelineCtrl()->endTime);
        sceneNode->addAnimator(rightDoorAnimator);
        rightDoorAnimator->drop();
        leftDoorDummy = sceneNode->getSceneNodeFromUID("dummy_door_front_left-node");
        rightDoorDummy = sceneNode->getSceneNodeFromUID("dummy_door_front_right-node");
        node158 = sceneNode->getSceneNodeFromUID("player_sitting_position_00-node");
        node15c = sceneNode->getSceneNodeFromUID("player_sitting_position_01-node");
        repairMaterialNode = sceneNode->getSceneNodeFromUID("car_body-mesh-morpher-skin");
        enabledSceneNode = sceneNode->getSceneNodeFromUID("shadow-node");
        if (enabledSceneNode)
            enabledSceneNode->getFirstChild()->setRenderingLayer(1);
        loadExtraNodeElements();
        if (flags4 & 1)
            CreateBody();
        enableSkinning(false);
        enableBackfaceCulling(true);
        if (enabledSceneNode)
            device->sceneManager->root->addChild(enabledSceneNode);
    }
    loadExplosion();
    carSounds = new (CustomAlloc(572,
        "..\\..\\..\\project_vs2008/..\\sources\\Game\\Gangstar\\Vehicle\\Vehicle.cpp", 1068, 1)) CarSounds();
    if (carSounds) {
        carSoundParameters = new (CustomAlloc(sizeof(CarSoundParameters),
            "..\\..\\..\\project_vs2008/..\\sources\\Game\\Gangstar\\Vehicle\\Vehicle.cpp", 1072, 1)) CarSoundParameters();
        carSoundMode = 0;
        carSoundParameters->load = 0;
        soundMaximumSpeed = data.maxSpeed;
        loadCountdown = 0;
        InitNPCEngineSounds(data.npcEngineType);
        switch (data.engineType) {
        case 0: Init4CylNaSounds(); break;
        case 1: InitV6naSounds(); break;
        case 2: InitV6TurboSounds(); break;
        case 3: InitV8Z06Sounds(); break;
        case 4: InitSuperbikeSounds(); break;
        case 5: InitMotocrossSounds(); break;
        case 6: InitBoatSounds(); break;
        case 7: InitSpeedBoatSounds(); break;
        case 8: InitSwampBoatSounds(); break;
        case 10: InitV12LamborghiniSounds(); break;
        case 11: InitF450Sounds(); break;
        case 12: InitRUFSounds(); break;
        }
    }
    for (int i = 0; i < data.valueCount; ++i)
        customVector.push_back(data.values[i]);
    delete[] data.values;
}

