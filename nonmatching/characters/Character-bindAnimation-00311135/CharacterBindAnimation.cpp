// Character::bindAnimation(CharacterAnimator::AnimationInfo&, ISceneNode*, bool), Miami reconstruction.
// Adapted from gangstar-wch 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/characters/Character.cpp:1972 (see src/game/world/WCH-LICENSE.txt).
// Miami shares an existing animation set and tree selector when the node (or one of its children)
// already carries animation data; otherwise it builds a SceneAnimationSet and an
// AnimatorTreeSelector. It resolves the root, shadow and head nodes, and can attach the shadow
// node to the scene root.
// Partial ABI views only: virtual slots without a known name are placeholders named by slot index.

void* CustomAlloc(unsigned int size, const char* filename, int line, int category);

inline void* operator new(unsigned int size, const char* filename, int line, int category)
{
    return CustomAlloc(size, filename, line, category);
}

#define CHARACTER_FILE "..\\..\\..\\project_vs2008/..\\sources\\Game\\Gangstar\\Character.cpp"

class SceneAnimationSet;
class AnimatorTreeSelector;

struct AnimationData {
    unsigned char unknown0[0x14];
    SceneAnimationSet* animationSet;          // 0x14
    AnimatorTreeSelector* treeSelector;       // 0x18
};

namespace glitch { namespace scene {
class ISceneNode;
struct SceneNodeListHook {
    SceneNodeListHook* next;
    SceneNodeListHook* prev;
};
class ISceneNode {
public:
    virtual void slot0(); virtual void slot1(); virtual void slot2(); virtual void slot3();
    virtual void slot4(); virtual void slot5(); virtual void slot6(); virtual void slot7();
    virtual void slot8(); virtual void slot9(); virtual void slot10(); virtual void slot11();
    virtual void slot12(); virtual void slot13(); virtual void slot14(); virtual void slot15();
    virtual void slot16(); virtual void slot17(); virtual void slot18(); virtual void slot19();
    virtual void slot20(); virtual void slot21(); virtual void slot22();
    virtual void addChild(ISceneNode* child);                         // slot 23 (+92)
    virtual void slot24(); virtual void slot25(); virtual void slot26(); virtual void slot27();
    virtual void slot28(); virtual void slot29(); virtual void slot30(); virtual void slot31();
    virtual void slot32(); virtual void slot33(); virtual void slot34(); virtual void slot35();
    virtual void slot36(); virtual void slot37(); virtual void slot38(); virtual void slot39();
    virtual void slot40(); virtual void slot41(); virtual void slot42(); virtual void slot43();
    virtual void slot44(); virtual void slot45();
    virtual void slot46(int);                                         // slot 46 (+184)
    virtual void slot47(); virtual void slot48(); virtual void slot49();
    virtual AnimationData* getAnimationData();                        // slot 50 (+200)

    ISceneNode* getSceneNodeFromUID(const char* uid);

    SceneNodeListHook siblingHook;            // 0x04
    unsigned char unknown0c[0xf4 - 0x0c];
    SceneNodeListHook children;               // 0xf4
};
} }

struct SceneManagerView {
    unsigned char unknown0[4];
    glitch::scene::ISceneNode* root;          // 0x04
};

struct DeviceView {
    unsigned char unknown0[0x1c];
    SceneManagerView* sceneManager;           // 0x1c
};

class Application {
public:
    static Application* GetInstance();
    unsigned char unknown0[0x179bc];
    DeviceView* device;                       // 0x179bc
};

class GS3DStuff {
public:
    static void* FindAMesh(glitch::scene::ISceneNode* node);
};

class SceneAnimationSet {
public:
    SceneAnimationSet(int id);
    unsigned char storage[56];
};

class AnimatorTreeSelector {
public:
    AnimatorTreeSelector();
    unsigned char storage[88];
    void createTrees(glitch::scene::ISceneNode* node, SceneAnimationSet* set, bool, bool);
};

extern int gNumAnim;

class CharacterAnimator {
public:
    struct AnimationInfo {
        glitch::scene::ISceneNode* root;          // 0x00
        void* mesh;                               // 0x04
        glitch::scene::ISceneNode* shadow;        // 0x08
        glitch::scene::ISceneNode* head;          // 0x0c
        unsigned char unknown10[4];
        SceneAnimationSet* animationSet;          // 0x14
        AnimatorTreeSelector* treeSelector;       // 0x18
    };
};

class Character {
public:
    void bindAnimation(CharacterAnimator::AnimationInfo& info, glitch::scene::ISceneNode* node, bool attachShadow);
    int getAnimationDataBaseID();

    unsigned char unknown0[0x10];
    glitch::scene::ISceneNode* sceneNode;     // 0x10
};

static inline glitch::scene::ISceneNode* findAnimatedChild(glitch::scene::ISceneNode* node)
{
    for (glitch::scene::SceneNodeListHook* hook = node->children.next; &node->children != hook; hook = hook->next) {
        glitch::scene::ISceneNode* child = hook ? reinterpret_cast<glitch::scene::ISceneNode*>(reinterpret_cast<char*>(hook) - 4) : 0;
        if (child->getAnimationData())
            return child;
    }
    return 0;
}

void Character::bindAnimation(CharacterAnimator::AnimationInfo& info, glitch::scene::ISceneNode* node, bool attachShadow)
{
    if (!node)
        node = sceneNode;
    AnimationData* data = node->getAnimationData();
    if (data) {
        info.animationSet = data->animationSet;
        info.treeSelector = data->treeSelector;
        glitch::scene::ISceneNode* child = findAnimatedChild(node);
        if (child) {
            node->slot46(0);
            info.mesh = GS3DStuff::FindAMesh(child);
        }
    } else {
        const int id = getAnimationDataBaseID();
        info.animationSet = new (CHARACTER_FILE, 3807, 1) SceneAnimationSet(id);
        info.treeSelector = new (CHARACTER_FILE, 3808, 1) AnimatorTreeSelector();
        info.treeSelector->createTrees(node, info.animationSet, true, true);
        ++gNumAnim;
        info.mesh = GS3DStuff::FindAMesh(node);
    }
    info.root = node->getSceneNodeFromUID("Bip01-node");
    info.shadow = node->getSceneNodeFromUID("shadow-node");
    info.head = node->getSceneNodeFromUID("Bip01_Head-node");
    if (attachShadow)
        Application::GetInstance()->device->sceneManager->root->addChild(info.shadow);
}
