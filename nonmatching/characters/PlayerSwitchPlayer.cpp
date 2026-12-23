// Player::switchPlayer: hand control from the current player to another player.
// Reconstructed from the Miami listing (no West Coast Hustle counterpart). Nonmatching candidate;
// see the .md file next to this source. Written against the class views of
// src/game/characters/Player.cpp; the .md lists the declarations it adds.

void Player::switchPlayer(Player* player)
{
    if (s_player == player) {
        static_cast<AIController*>(static_cast<Character&>(*s_player).getAIController())->setBehavior(BehaviorManager::PLAYER);
        return;
    }
    if (s_player) {
        s_player->Stop();
        GameObjectManager::s_gom->Add(s_player, 0);
        if (s_player->getVehicle()) {
            Vector3 position = s_player->getVehicle()->GetPosition();
            s_player->moveOutOfVehicle(true);
            static_cast<Character&>(*s_player).SetPosition(position);
        }
        s_player->flag47d = false;
        s_player->stateFlags &= ~64u;
        s_player->unknown451 = false;
        s_player->unknown5a6 = false;
        s_player->unknown43c = -1;
        static_cast<AIController*>(static_cast<Character&>(*s_player).getAIController())->setBehavior(BehaviorManager::NOPATH);
        WeaponManager::s_weaponManager->unlimitedAmmo(*s_player->getWeaponInfos(), true);
    }

    s_player = player;
    Character* character = &static_cast<Character&>(*player);
    character->init();
    static_cast<AIController*>(character->getAIController())->setBehavior(BehaviorManager::PLAYER);
    player->skippedSlot = -1;
    player->switchContext(CONTEXT_0, false);
    if (player->vehicle) {
        player->moveTo(player->vehicle);
    } else {
        character->reparentToWorld();
        Application::GetInstance()->controlManager->exitVehicle(true);
        character->setAnimation2(83, 1.0f, false, 6, 125, 0);
        character->setAnimation2(91, 1.0f, false, 6, 125, 0);
    }
    player->flag47d = true;
    GameObjectManager::s_gom->Remove(character);
    Application::GetInstance()->controlManager->resetToPlayer();
    if (HudSpeedometer* speedometer = CHudManager::s_hudManager->speedometer)
        speedometer->owner = character;
    AnimationManager::getInstance()->getCombatAnimList(*character, *player->getWeapon());
    WeaponManager::s_weaponManager->unlimitedAmmo(*player->getWeaponInfos(), false);
}
