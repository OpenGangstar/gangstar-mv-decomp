// Reconstructed from Miami retail assembly.
// chapterIntroEndCallback advances MenuManager's chapter-intro state (+516):
// 0 -> 1, 1 -> 2, 2 -> 3 (and swaps the intro texture).

namespace gameswf {
class character;
struct render_state;
struct fn_call;

class root {
public:
    void flush_buffered_text();
};
}  // namespace gameswf

class MenuManager {
public:
    static MenuManager* getInstance();
    void swapTexture(bool second);

    unsigned char unobserved0[516];
    int chapterIntroState;  // +516
};

// Retail registers this no-op FSCommand handler by address; `used` keeps the
// otherwise unreferenced file-local definition in this isolated unit.
static void __attribute__((used)) fs_callback(gameswf::character*, const char*, const char*)
{
}

void FlushTextCallback(gameswf::render_state&, void* user)
{
    static_cast<gameswf::root*>(user)->flush_buffered_text();
}

void chapterIntroEndCallback(const gameswf::fn_call&)
{
    if (MenuManager::getInstance()->chapterIntroState == 2) {
        MenuManager::getInstance()->chapterIntroState = 3;
        MenuManager::getInstance()->swapTexture(true);
    } else if (MenuManager::getInstance()->chapterIntroState == 1) {
        MenuManager::getInstance()->chapterIntroState = 2;
    } else {
        MenuManager::getInstance()->chapterIntroState = 1;
    }
}
