// Reconstructed from Miami retail assembly (StoryManager.cpp, 0x2cddf8-0x2ce4f8).
// West Coast Hustle has no StoryManager; partial Miami ABI view only.

class Mission {
public:
    void draw();
    void resumeFadeOut();
    void skipFadeOut();
    bool objective(int id, bool silent);
    void fail();
    bool start(int id, int duration, bool);
    bool end();
    void clearConditions();
};

class SaveGame {
public:
    SaveGame();
    ~SaveGame();
    static const char* GetDefaultFilename();
    void SampleAndSave(const char* filename);
    bool LoadAndApply(const char* filename);

private:
    unsigned char unknown[8];
};

class StoryManager {
public:
    static StoryManager* getInstance();
    void gameSave();
    void gameLoad(bool reset);

    void draw();
    void missionResumeFadeOut();
    void missionSkipFadeOut();
    void missionObjective(int id, bool silent);
    void missionFail();
    void missionStart(int id, int duration, bool flag);
    void missionStop();
    void clearFailConditions();
    void clearProtectList();
    void setDetected(bool detected);
    void gameReset(bool, int);

private:
    int unknown0;
    Mission* mission; // +4
};

void StoryManager::draw()
{
    if (mission)
        mission->draw();
}

void StoryManager::missionResumeFadeOut()
{
    if (mission)
        mission->resumeFadeOut();
}

void StoryManager::missionSkipFadeOut()
{
    if (mission)
        mission->skipFadeOut();
}

void StoryManager::missionObjective(int id, bool silent)
{
    if (mission)
        mission->objective(id, silent);
}

void StoryManager::missionFail()
{
    if (mission)
        mission->fail();
}

void StoryManager::missionStart(int id, int duration, bool flag)
{
    if (mission) {
        mission->start(id, duration, flag);
        setDetected(false);
    }
}

void StoryManager::gameSave()
{
    SaveGame game;
    game.SampleAndSave(SaveGame::GetDefaultFilename());
}

void StoryManager::gameLoad(bool reset)
{
    SaveGame game;
    if (reset || !game.LoadAndApply(SaveGame::GetDefaultFilename()))
        getInstance()->gameReset(false, -1);
}

void StoryManager::clearFailConditions()
{
    if (mission)
        mission->clearConditions();
    clearProtectList();
}

void StoryManager::missionStop()
{
    if (mission) {
        mission->end();
        clearProtectList();
    }
}
