// Reconstructed from Miami retail assembly; names follow gangstar-wch-decomp
// 69988911f45f44aa0abe5305ed57be7161e1d984. See src/game/world/WCH-LICENSE.txt.

class Checkpoint;

class Race {
public:
    bool isPlayerWinner() const;
    int getState() const;
    void ready();
    void go();
    Checkpoint* getCheckpoint() const;

    int unknown0;
    Checkpoint* currentCheckpoint;  // +0x04
    Checkpoint* finishCheckpoint;   // +0x08
    int unknown12;
    int playerRank;                 // +0x10
    int state;                      // +0x14
};

bool Race::isPlayerWinner() const { return playerRank == 1; }

int Race::getState() const { return state; }

void Race::ready() { state = 1; }

void Race::go() { state = 2; }

Checkpoint* Race::getCheckpoint() const
{
    return currentCheckpoint ? currentCheckpoint : finishCheckpoint;
}
