// ScriptManager::setState (0x307c60, 676 bytes): nonmatching.
// Excerpt: compile it inside src/game/scripting/ScriptManager.cpp (unit
// tu-script-manager), whose class view declares everything it uses. See the .md file.

void ScriptManager::setState(State state)
{
    if (cinematicState == state)
        return;
    Application* application = Application::GetInstance();
    switch (state) {
    case StateStartingBars:
        cinematicBars->animation = -1;
        // fall through
    case StateStarting: {
        bIsInOnlyCutScene = true;
        screenPressed = false;
        CHudManager* hud = CHudManager::s_hudManager;
        hud->hide();
        showSkipButton();
        Player::s_player->_SetTarget(0, false);
        Player::s_player->goToIdle();
        Player::s_player->unobservedPlayerSlot12(68, 0);
        Player::s_player->unobservedPlayerSlot6();
        hud->deactivateScreen();
        CameraManager::getInstance()->updateUpVector(0.0f);
        application->controlManager->lock();
        WantedLevelManager::getInstance()->storeWantedLevel();
        WantedLevelManager::getInstance()->resetWantedLevel();
        WantedLevelManager::getInstance()->lock(0);
        GS3DStuff::forceDespawn(3);
        GS3DStuff::forceDespawn(4);
        GS3DStuff::forceDespawn(5);
        GS3DStuff::forceDespawn(6);
        GS3DStuff::forceDespawn(8);
        GS3DStuff::forceDespawn(11);
        for (LevelObject* object = GameObjectManager::s_gom->GetFirst(0); object; object = object->next) {
            if (GameObjectManager::isCharacter(object))
                static_cast<Character*>(object)->stopFire();
        }
        Player::s_player->stopFire();
        enableCinematicCombat(false);
        MenuManager::getInstance()->forceCloseTutorial();
        Vehicle* vehicle = Player::s_player->vehicle;
        if (vehicle && vehicle->node && (vehicle->node->flags & 1) && vehicle->pedals)
            StoryManager::getInstance()->mission->getState();
        break;
    }
    case StateNone: {
        bIsInOnlyCutScene = false;
        CHudManager* hud = CHudManager::s_hudManager;
        hud->show();
        hud->activateScreen();
        Player::s_player->unobservedSlot96(-1, 1, 0, 6);
        application->controlManager->unlock();
        if ((StoryManager::getInstance()->flags & 1) &&
            StoryManager::getInstance()->mission->failureCount() > 0 && !s_bTutoCallContact &&
            Player::s_player == Player::s_defaultPlayer) {
            s_bTutoCallContact = true;
            MenuManager::getInstance()->setTutorialIds(STRING_TUTORIAL_CONTACT_1,
                                                       STRING_TUTORIAL_CONTACT_2);
            if (MenuManager::getInstance()->getDepth() > 0)
                MenuManager::getInstance()->popAll(false);
            MenuManager::getInstance()->showTutorial();
        }
        break;
    }
    case StateStopping:
    case StateStoppingBars:
        bIsInOnlyCutScene = false;
        bIsInCutScene = false;
        hideSkipButton();
        if (cineSkipped) {
            resumeBlockingCommands();
            cineSkipped = false;
        }
        WantedLevelManager::getInstance()->unlock();
        WantedLevelManager::getInstance()->restoreWantedLevel();
        Player::s_player->unknown715 = false;
        if (MenuManager::getInstance()->hasTutorialActive())
            MenuManager::getInstance()->showTutorial();
        break;
    default:
        break;
    }
    cinematicState = state;
}
