# Character::teleportTo(const LevelObject*) (0x319078, 252 B) - nonmatching

Source: `CharacterTeleport.cpp`. Externals: PhysicAttributes::Init, Weapon::show,
CControlManager::exitVehicle, ScriptManager::getInstance/isInCinematic, Application::GetInstance,
Character::isInAVehicle.
Same size. The only difference is one instruction pair before the vtable +392 playAnimation call:
retail sets r3 (`loop` = 0) before r0 (`this`), and ours sets r0 first. Player::ResetPlayerTest
has the same pattern.
Attempts (3): a direct dispatch call, an inline Vehicle::stop helper (fixed the vehicle block),
and an inline playAnimation wrapper.
