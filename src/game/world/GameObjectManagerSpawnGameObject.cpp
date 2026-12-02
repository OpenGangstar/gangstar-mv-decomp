// Adapted from MIT-licensed WCH GameObjectManager.cpp:414-420 at
// 69988911f45f44aa0abe5305ed57be7161e1d984. See WCH-LICENSE.txt.
// Miami uses the observed const getter rather than copying WCH's raw field40.
class LevelObject {
public:
    int getFrameActions() const;
};
class GameObjectManager {
public:
    LevelObject* CreateGameObjectFromMetatype(int metatype);
    void Add(LevelObject* object, int list);
    LevelObject* SpawnGameObject(int metatype);
};
void operator delete[](void*) throw();

LevelObject* GameObjectManager::SpawnGameObject(int metatype)
{
    LevelObject* object = CreateGameObjectFromMetatype(metatype);
    Add(object, object->getFrameActions());
    // Only the observed pointer slot at byte28 is represented. Its pointee
    // contents and the rest of LevelObject's allocation/layout remain opaque.
    char*& transientData = *reinterpret_cast<char**>(
        reinterpret_cast<unsigned char*>(object) + 28);
    delete[] transientData;
    transientData = 0;
    return object;
}
