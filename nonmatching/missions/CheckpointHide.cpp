// Nonmatching candidate for Checkpoint::hide (0x31dbdc, 76 bytes), see CheckpointHide.md.
// Compile with the class views in src/game/missions/Checkpoint.cpp.
void Checkpoint::hide()
{
    if (s_nodePoolID[typeId] != 255)
        dropSceneNode();
    flags &= ~FLAG_VISIBLE;
    node->removeObject(this);
    GameObjectManager::s_gom->Add(this, 1);
}
