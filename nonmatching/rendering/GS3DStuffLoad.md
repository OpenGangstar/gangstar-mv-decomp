# GS3DStuff::load (0x297a44, 5176 B), not attempted

0 of 6 attempts used. This records what the retail listing shows. The source
below is a sketch that has never been compiled; the material block (step 5,
0xd4e to 0x1330) is only described.

`int load(int step, int& percent)` runs one loading step and returns the next
one. The frame is 0x204 bytes with a stack protector. Steps 0 and above 15 are
handled before the jump table at 0x5b81dc (16 entries).

```cpp
int GS3DStuff::load(int step, int& percent)
{
    Application* app = Application::GetInstance();
    DeviceView* device = app->device;
    IVideoDriver* driver = device->driver;              // sl
    CCustomSceneManager* scene = device->sceneManager;  // sb
    if (step == 0) {                                    // 0x96
        PrintMemStats();
        CHudManager::s_hudManager->showRetro(false);
        SceneNodeManager::getInstance()->setup();
        return 1;
    }
    if (step > 0) {
        percent += LoadingPercents[step - 1];
        LoadingPercents[step - 1] = 0;
    }
    CHudManager* hud = CHudManager::s_hudManager;
    hud->showRetro(false);
    switch (step) {
    case 1:                                             // 0xa14
        driver->slot32(0x100, true);
        driver->slot32(0x10, true);
        *(driver->unknown224 + 0x74) &= ~1;
        s_customResFactory = CUSTOM_NEW CCustomResFactory;      // 4 B, line 0x557
        CResFileManager::Inst->unknown36 = s_customResFactory;
        s_lastTime = device->timer->getTime();
        app->unknown179f0 = 100;
        return 2;
    case 2:                                             // 0x9e4
        GameObjectManager::Setup();
        LevelObject::setup();
        s_cityPartsNum = loadCityDesc(s_cityParts);
        s_curCityPart = 0;
        s_curCityStep = 0;
        city = 0;
        return 3;
    case 3: {                                           // 0x982
        WorldDescriptor world(s_cityParts[s_curCityPart]);
        if (s_curCityStep == 0)
            loadCityVisual(world);
        else
            loadCityGameObjects(world, true);
        ++s_curCityPart;
        if (s_curCityPart >= s_cityPartsNum) {
            s_curCityPart = 0;
            ++s_curCityStep;
        }
        return s_cityPartsNum > s_curCityPart && s_curCityStep <= 1 ? 3 : 4;
    }
    // case 4: 0x770, case 5: 0x4aa, below
    case 6:                                             // 0x464
        city = CColladaDatabase::constructScene(driver, "./miami_lod.bdae",
                                                CGameFactory::getInstance());
        scene->setLowResCity(city);
        scene->getLowResCitySceneManager()->setNearPlane(GetLowResFarPlane());
        scene->setOcean(gOceanScene);
        PrintMemStats();
        return 7;
    case 7:                                             // 0x398
        PhysicAttributes::LoadArrays("./nav_mesh_arrays.bin");
        PhysicAttributes::InitWorld();
        m_envZoneMgr = CUSTOM_NEW EnvZoneMgr;                   // 0x2c B, line 0x715
        EnvZoneMgr::Get()->StartAmbientSound();
        WeaponManager::s_weaponManager->init();
        BehaviorManager::setup();
        Character::loadAnimationFiles();
        gom = GameObjectManager::s_gom;
        for (int i = 0; i < s_cityPartsNum; ++i) {
            WorldDescriptor world(s_cityParts[i]);
            loadCityGameObjects(world, false);
            SAFE_DELETE_ARRAY(s_cityParts[i]);
        }
        SAFE_DELETE_ARRAY(s_cityParts);
        SpawnPoint::CreateAllSpawnInstances();
        SideMissionManager::init();
        return 8;
    case 8:                                             // 0x2f8
        SpawnZone::PostLoadAll();
        return 9;
    case 9:                                             // 0x2aa
        driver->slot32(0x10, false);
        skyBox = CUSTOM_NEW CustomSkyBoxSceneNode("./backgroundtex.tga", 0);  // 0x594 B, line 0x763
        scene->root->addChild(skyBox);
        driver->slot32(0x10, true);
        return 10;
    case 10:                                            // 0x27a
        sunGlow = SunMoonSetup(scene, sunNode, "./add-glow.tga");
        moonGlow = SunMoonSetup(scene, moonNode, "./add-glow-moon.tga");
        return 11;
    case 11: {                                          // 0x1ea
        // A checked cast from the Character base at +4 back to Player.
        Player* player = static_cast<Player*>(ScriptManager::getInstance()->findObject("Johnny_00"));
        player->slot4();
        player->controller()->setBehavior(BehaviorManager::PLAYER);   // slot 91 of the base at +4
        Player::s_player = player;
        Player::s_defaultPlayer = player;
        WeaponManager::s_weaponManager->unlimitedAmmo(player->slot36(), false);
        GameObjectManager::s_gom->slot2(Player::s_player);
        if (hud->miniMap)                                              // +156
            hud->miniMap->unknown100 = Player::s_player;
        return 12;
    }
    case 12:                                            // 0xb68
        for (int list = 0; list != 3; ++list) {
            for (LevelObject* o = gom->GetFirst(list); o; o = o->m_next) {
                if (o->getType() == 8)
                    o->slot44();
                else if (o->getType() == 24) {
                    if (o->unknown80 == 5 && hud->miniMap)
                        hud->miniMap->registerForMapTracking(o, false);
                } else if (o->getType() == 7)
                    WeaponManager::s_weaponManager->addWeapon(o, Player::s_player->slot36());
                CleanNode(o->sceneNode);
            }
        }
        return 13;
    case 13: {                                          // 0x198
        GSLoading::setGameLoaded(true);
        ScriptManager* scripts = ScriptManager::getInstance();
        ScriptManager::debugOn = false;
        static bool loaded;                             // .bss, GOT base + 0xd9b0
        if (!loaded) {
            static char sStoryBuffer[768000];
            MemBlock* block = StartBlock(sizeof sStoryBuffer, sStoryBuffer);
            StoryManager::getInstance()->state->load("./Missions.gmap");   // Mission::load
            scripts->loadScripts();
            scripts->loadDialogSounds();
            if (block)
                EndBlock(block);
            scripts->loadProps();
            loaded = true;
        }
        LevelObject::loadHighlights("./Highlights.array");
        Character::loadBloodObjects("./blood_puddle.bdae", "./p_blood_00.bdae");
        Character::loadWaterObjects("./p_water_00.bdae", "./p_water_00.bdae");
        CameraManager::getInstance();
        BehaviorManager::getInstance()->resolveScripts();
        return 14;
    }
    case 14:                                            // 0x124
        s_bulletManager = CUSTOM_NEW BulletTraceManager;        // 0x308 B, line 0x7f2
        scene->root->addChild(s_bulletManager);
        s_bulletManager->drop();
        s_TrailMgr = CUSTOM_NEW TrailMgr;                       // 0x174 B, line 0x7f5
        s_TrailMgr->Init(4, 60, 0, 600, 25.0f, 0.15f);
        WantedLevelManager::getInstance();
        return 15;
    case 15: {                                          // 0xb2
        if (ScriptManager::getInstance()->isInCinematic())
            hud->deactivateScreen();
        else
            hud->activateScreen();
        app->SetDrawAll(true);
        CControlManager* control = Application::GetInstance()->control;    // +0x179e4
        control->init();
        if (control->isLocked())
            control->unlock();
        const int playlist = MenuManager::getInstance()->getPlaylist();
        if (playlist >= -1) {
            SoundManager::getInstance()->useIPodRadio();
            SoundManager::getInstance()->setPlaylist(playlist);
        }
        if (g_useMetro) {
            m_metroMgr = CUSTOM_NEW MetroManager;               // 0x10 B, line 0x83b
            m_metroMgr->init();
        }
        hud->enable();
        return 16;
    }
    }
    return 16;
}
```

`CUSTOM_NEW` stands for `CustomAlloc(size, __FILE__, line, 1)`.

## Step 4 (0x770, returns 5)

Sets the far value of the camera from `gPhonePerf.value12` (slot 77 of the first
member of `CameraManager`), calls `CStreamTextureManager::Init`, and loads
`./miami_water.bdae` with `CLightFactory` into `gWaterScene` and
`./ocean.bdae` with `CGameFactory` into `gOceanScene`. For every `daem` node
of the ocean it gets the material (slot 33), clears bit 24 of the state word
at +4 of the technique's first pass and marks the pass dirty (byte +48) if the
bit was set. If the ocean has a node `ocean_lo-mesh`, it calls the node's slot
53 (`setAutomaticCulling` in our view) with 0x8c, loads the ocean again into
`gOceanScene2`, clears the flag byte at 0x677251 (`gDrawWaterNear`) and calls
slot 53 of the second copy's `ocean_lo-mesh` too. The second copy's material is
only assigned to the local that held the first one.

Without `g_loadBatch` it also loads `./miami.bdae` into `city` and calls slot
18 with false on every light node (`lght`). It then creates `sunNode` and
`moonNode` (`CDummyTransformationSceneNode`, 0x190 B, lines 0x5e5 and 0x5e6).
With `gUseDynamicLights` it loads `sun.bdae` into `lightNode`, creates
`usedLightNode` (`CLightSceneNode`, 0x158 B, line 0x5ec) and adds both to the
root. The sun and moon nodes are then attached to `sun_dummy-node` and
`moon_dummy-node`, looked up in `lightNode` with `gUseDynamicLights`, else in
`city`; without dynamic lights and with `g_loadBatch` this is skipped. Last comes `DayTime::init`.

## Step 5 (0x4aa, returns 6)

Without `gUseBatching` it only adds `city` to the root. Otherwise:

1. Create `s_batchMesh` (`CCustomBatchMeshExt`, 0x88 B, line 0x616) and
   `s_batchSceneNode` (`CCustomBatchGridSceneNode`, 0x218 B, line 0x618, cell
   size 48 by 48), and add the scene node to the root.
2. With `g_loadBatch`, load the batch file instead of compiling it (0xd4e to
   0x1330): read `g_batchFileName` with `g_isLoadingBatch` set, then give
   every material of the mesh a replacement. Its name is written to a
   `std::stringstream` from the texture's file name, `_` and the material
   index. Names with `alpha_atlas`, `vegetation`, `gloweffect`, `fence02` or
   `MetroMover_00` are tested with `strstr`. A second loop fixes the vertex
   streams of the segments.
3. Without it, compile the city with a stack `SCustomBatchCompileCallback`,
   run `PostBatchCompilationStep`, quantize the mesh and remove `city`.
4. Call `buildMaterialList`, then for each poolable stream texture find the
   material that uses its pool texture and store the material and its index.

## What makes it hard

The batch-loading part holds an inlined `basic_stringstream` constructor and
an inlined `operator<<(ostream&, const char*)` of STLport, with the sentry and
the padding branches. `GS3DStuff.cpp` has only hand-written views, so these
bodies need views that reproduce STLport's inlining first. The unit flag
`-finline-limit=100` (see `GS3DStuffCompileCallback.md`) should be settled
before that, because it changes which of these bodies are inlined.

Its strings follow those of `SCustomBatchCompileCallback::operator()` in the
pool, from 0x5b85d4 on, so both have to be selected together or the gap needs
named arrays.
