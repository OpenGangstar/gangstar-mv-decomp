# Character::aiSetDestination(LevelObject*) (0x31c794, 280 B) - nonmatching

Source: `CharacterAiDestination.cpp`. Externals: GameObjectManager::isVehicle/isCharacter/isMoto/isBoat,
Character::isDriving.
Same size and the same instruction set. Only block placement differs: retail emits the
isVehicle/isDriving radius blocks (900/225/62500) at +0x6a..+0x96, before the passenger-vehicle
block (flags 0x400, getVehicle, seat). Ours emits the vehicle block first and the isDriving
blocks at the end.
Attempts (4): base form; inverted isDriving; isCharacter inverted with the non-character chain
first (larger); inverted 0x400/getVehicle condition. Three forms gave identical bytes.
