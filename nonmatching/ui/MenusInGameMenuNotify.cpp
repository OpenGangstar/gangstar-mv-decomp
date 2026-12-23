// Fragment for the tu-menu-state unit; MenusInGameMenuNotify.md lists the declarations it needs.

// Closing the menu from a deeper level, or the pending mission sound, plays the close sound.
bool Menus::InGameMenu::Notify(const MenuWidget* widget, int event)
{
    MenuManager* manager = MenuManager::getInstance();
    if (widget != manager->getWidgetByIndex(1) || event != 1)
        return false;
    const int menuDepth = manager->isInGameMenu();
    const int depth = GetDepth();
    if (menuDepth < depth || (gMissionSoundHack && !Application::s_isInIGMFirst)) {
        gMissionSoundHack = false;
        SoundManager::getInstance()->fireAndForget(93, 0, false, 0);
    }
    manager->pop(false);
    if (Player::s_player && Player::s_player->getVehicle()
        && LevelObject::s_type[Player::s_player->getVehicle()->typeIndex] == 6) {
        SoundManager* sound = SoundManager::getInstance();
        sound->overrideEnabled = true;
        sound->playEx(1734, 0, true, 1.0f, 0, true, 1.0f, 0);
        sound->overrideEnabled = false;
    }
    return true;
}
