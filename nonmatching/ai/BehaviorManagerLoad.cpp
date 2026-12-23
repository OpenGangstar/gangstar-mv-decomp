// Near miss for BehaviorManager::load (0x2c97f8, 404 B). See
// BehaviorManagerLoad.md. Drop-in for src/game/ai/BehaviorManager.cpp:
// add these declarations and the function between loadBehavior and setup.

extern "C" int strcmp(const char* first, const char* second);

class FileSystemBase {
public:
    static FileSystemBase* s_fileSystemBase;

    virtual void unknownSlot0();
    virtual void unknownSlot1();
    virtual void unknownSlot2();
    virtual void unknownSlot3();
    virtual void unknownSlot4();
    virtual void close(IFileStream*& stream);           // +20
    virtual void unknownSlot6();
    virtual IFileStream* open(const char* filename);    // +28
};

// Behavior: resolveChildren() and `const char* name` at +0x3c.
// BehaviorManager: load returns bool; static Behavior *PLAYER, *CIVILIAN,
// *NOPATH, *DIE, *SHUTDOWN (retail .bss 0xaa5364-0xaa5377).

// Retail pooled this string into another file's literals.
static const char kPlayerName[] = "Player";

bool BehaviorManager::load(const char* file)
{
    FileSystemBase* fileSystem = FileSystemBase::s_fileSystemBase;
    IFileStream* stream = fileSystem->open(file);
    ReadField(stream, count);
    if (count) {
        behaviors = static_cast<Behavior**>(CustomAlloc(count * sizeof(Behavior*), BEHAVIOR_MANAGER_FILE, 70, 2));
        for (int i = 0; i < count; ++i) {
            behaviors[i] = loadBehavior(stream);
            if (strcmp(behaviors[i]->name, kPlayerName) == 0)
                PLAYER = behaviors[i];
            else if (strcmp(behaviors[i]->name, "Civilian") == 0)
                CIVILIAN = behaviors[i];
            else if (strcmp(behaviors[i]->name, "Agressive_noPath") == 0)
                NOPATH = behaviors[i];
            else if (strcmp(behaviors[i]->name, "Die") == 0)
                DIE = behaviors[i];
            else if (strcmp(behaviors[i]->name, "Shutdown") == 0)
                SHUTDOWN = behaviors[i];
        }
        for (int i = 0; i < count; ++i)
            behaviors[i]->resolveChildren();
    }
    fileSystem->close(stream);
    return true;
}
