// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/persistence/SaveGame.cpp:24. See src/game/world/WCH-LICENSE.txt.
// Persistence::Block::Size is a retail external.

class LevelObject;

class Persistence {
public:
    struct Block {
        virtual ~Block();
        virtual int Size() const;
        int id;
        int payloadSize;
    };
};

class SaveGame {
public:
    struct BlockV3D : public Persistence::Block {
        virtual int Size() const;
    };
    struct BlockAmmo : public Persistence::Block {
        virtual int Size() const;
    };
    struct BlockWeapon : public Persistence::Block {
        virtual int Size() const;
    };
    void SampleObject(LevelObject* object);
};

void SaveGame::SampleObject(LevelObject*) {}

int SaveGame::BlockV3D::Size() const { return Block::Size() + 12; }
int SaveGame::BlockAmmo::Size() const { return Block::Size() + 12; }
int SaveGame::BlockWeapon::Size() const { return Block::Size() + 17; }
