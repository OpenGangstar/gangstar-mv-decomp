// Nonmatching candidate; see SceneNodeManagerDropLoop.md.
// Uses the class views of src/game/world/SceneNodeManager.cpp plus
// `bool drop(int poolID, glitch::scene::ISceneNode* sceneNode);` in SceneNodeManager and
// `virtual void* getGameData();` as slot 50 (+200) of ISceneNode.

// Returns a scene node to its pool. The nodes in use are at the end of the vector.
bool SceneNodeManager::drop(int poolID, glitch::scene::ISceneNode* sceneNode)
{
    if (!sceneNode || poolID < 0 || static_cast<unsigned int>(poolID) >= pools.size())
        return false;
    Pool* pool = pools[poolID];
    const int size = pool->nodes.size();
    if (pool->usedCount == 0)
        return false;
    for (int i = size - 1; i >= size - pool->usedCount; --i) {
        if (pool->nodes[i]->sceneNode == sceneNode) {
            pool->nodes[i]->active = true;
            pool->lastExtendTime = pool->nodes[i]->creationTime =
                Application::GetInstance()->reportOwner->target->getRealTime();
            if (sceneNode->getGameData())
                pool->lastExtendTime = pool->nodes[i]->creationTime = 0;
            if (i != size - pool->usedCount) {
                Node* swap = pool->nodes[i];
                pool->nodes[i] = pool->nodes[size - pool->usedCount];
                pool->nodes[size - pool->usedCount] = swap;
            }
            --pool->usedCount;
            sceneNode->setVisible(false);
            return true;
        }
    }
    return false;
}
