// Reconstructed from Miami retail assembly.
// Switches the object's highlight effect: hides and returns the current
// highlight node to its pool for a negative id, otherwise sets the map icon
// and, when no highlight node exists yet, grabs one from the highlight pool,
// attaches it with an identity transform and starts its animation.
// Uncalled scene-node virtuals are placeholders.

extern "C" void* memset(void* destination, int value, unsigned int size);

namespace glitch {
namespace core {
template <class T> class CMatrix4 {
public:
    CMatrix4()
    {
        memset(M, 0, 16 * sizeof(T));
        M[0] = M[15] = M[10] = M[5] = (T)1;
        definitelyIdentityMatrix = true;
    }

    T M[16];
    bool definitelyIdentityMatrix;
};

template <class T> struct ListNode {
    ListNode* next;
    ListNode* prev;
    T element;
};

template <class T> struct list {
    ListNode<T>* first;
};
} // namespace core

namespace scene {
class ISceneNodeAnimatorTarget {
public:
    virtual void slot0();
    virtual void slot1();
    virtual void slot2();
    virtual void slot3();
    virtual void slot4();
    virtual void slot5();
    virtual void slot6();
    virtual void slot7();
    virtual void slot8();
    virtual void slot9();
    virtual void slot10();
    virtual void slot11();
    virtual void slot12();
    virtual void slot13();
    virtual void slot14();
    virtual void slot15();
    virtual void setLooping(bool looping); // +64
};

class ISceneNodeAnimator {
public:
    virtual void slot0();
    virtual void slot1();
    virtual void slot2();
    virtual void slot3();
    virtual void slot4();
    virtual void slot5();
    virtual void slot6();
    virtual void slot7();
    virtual void slot8();
    virtual void slot9();
    virtual void slot10();
    virtual void slot11();
    virtual void slot12();
    virtual void slot13();
    virtual void slot14();
    virtual void slot15();
    virtual void slot16();
    virtual ISceneNodeAnimatorTarget* getTarget(); // +68
};

class ISceneNode {
public:
    virtual void slot0();
    virtual void slot1();
    virtual void slot2();
    virtual void slot3();
    virtual void slot4();
    virtual void slot5();
    virtual void slot6();
    virtual void slot7();
    virtual void slot8();
    virtual void slot9();
    virtual void slot10();
    virtual void slot11();
    virtual void slot12();
    virtual void slot13();
    virtual void slot14();
    virtual void slot15();
    virtual void slot16();
    virtual void setRelativeTransformation(const core::CMatrix4<float>& matrix); // +68
    virtual void setVisible(bool visible); // +72
    virtual void slot19();
    virtual void slot20();
    virtual void slot21();
    virtual void slot22();
    virtual void addChild(ISceneNode* child); // +92
    virtual bool removeChild(ISceneNode* child); // +96
    virtual void slot25();
    virtual void slot26();
    virtual void slot27();
    virtual void slot28();
    virtual void slot29();
    virtual void slot30();
    virtual void slot31();
    virtual void slot32();
    virtual void slot33();
    virtual void slot34();
    virtual void slot35();
    virtual void slot36();
    virtual void slot37();
    virtual void slot38();
    virtual void slot39();
    virtual void slot40();
    virtual void slot41();
    virtual void slot42();
    virtual void slot43();
    virtual void slot44();
    virtual void slot45();
    virtual void slot46(int value); // +184
    const core::list<ISceneNodeAnimator*>& getAnimators() const;

    char unknown4[280];
    unsigned int nodeFlags; // +284
};
} // namespace scene
} // namespace glitch

class LevelObject;

class SceneNodeManager {
public:
    static SceneNodeManager* getInstance();
    bool drop(int pool, glitch::scene::ISceneNode* node);
    glitch::scene::ISceneNode* grab(int pool, LevelObject* owner, int variant, void*** userData);
};

class LevelObject {
public:
    void showHighlight(int id);
    void setMapIcon(int icon);

private:
    static int* s_highlightsIcons;
    static int* s_highlights;

    void* vtable;
    unsigned char unknown4[12];
    glitch::scene::ISceneNode* sceneNode;     // +16
    glitch::scene::ISceneNode* highlightNode; // +20
    unsigned char unknown24[13];
    unsigned char highlightPoolID; // +37
    unsigned char highlight;       // +38
};

void LevelObject::showHighlight(int id)
{
    if (highlight == id)
        return;
    if (highlightNode && (highlightNode->nodeFlags & 1) && id != -1 && id != 0)
        showHighlight(-1);
    highlight = id;
    if (id < 0) {
        if (!highlightNode)
            return;
        highlightNode->setVisible(false);
        if (highlightPoolID == 0xff)
            return;
        if (sceneNode)
            sceneNode->removeChild(highlightNode);
        if (SceneNodeManager::getInstance()->drop(highlightPoolID, highlightNode))
            highlightNode = 0;
        return;
    }
    setMapIcon(s_highlightsIcons[id]);
    int pool = s_highlights[id];
    if (highlightNode || !sceneNode)
        return;
    highlightNode = SceneNodeManager::getInstance()->grab(pool, 0, 0, 0);
    highlightPoolID = pool;
    sceneNode->addChild(highlightNode);
    highlightNode->setVisible(true);
    highlightNode->getAnimators().first->element->getTarget()->setLooping(true);
    glitch::core::CMatrix4<float> identity;
    highlightNode->setRelativeTransformation(identity);
    highlightNode->slot46(0);
}
