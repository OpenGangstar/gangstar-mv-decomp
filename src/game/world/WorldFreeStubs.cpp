// Reconstructed from Miami retail assembly.

class Teleport {
public:
    static void PairUpTeleports();
};

class GameObjectManager {
public:
    void ConnectTeleportNodes();
};

void GameObjectManager::ConnectTeleportNodes()
{
    Teleport::PairUpTeleports();
}

class CCustomBatchGridSceneNode;

bool isSegmentLoaded(CCustomBatchGridSceneNode* node, void* segment)
{
    return true;
}
