// Reconstructed from Miami retail assembly.
// The metatype is resolved lazily from the object's name.

class GameObjectManager {
public:
    int GetMetatypeFromName(const char* name);

    static GameObjectManager* s_gom;
};

class LevelObject {
public:
    unsigned char GetMetatype();

private:
    char unknown0[28];
    const char* name; // +28
    char unknown32[4];
    unsigned char metatype; // +36
};

unsigned char LevelObject::GetMetatype()
{
    if (metatype == 0xff)
        metatype = GameObjectManager::s_gom->GetMetatypeFromName(name);
    return metatype;
}
