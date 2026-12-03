// Algorithm lead: WCH Character.cpp:976, commit69988911f45f44aa0abe5305ed57be7161e1d984.
// Reference notice: src/game/world/WCH-LICENSE.txt.
// Isolated partial ABI views, not complete SDK classes or an ODR compatibility claim.
class Character;
class SceneNode;
class AnimationManager { public: class Clip; };
// Only null is passed; callback execution ABI and ignored scalar returns remain provisional.
typedef bool (*AnimationCallback)(Character*,AnimationManager::Clip);
struct CharacterSpawnDispatch {
    // Measured primary slot0, with actual zero id/parameters arguments; result ignored.
    SceneNode* (*grabSceneNode)(Character*,int,void***);
    unsigned int unknown4[43];
    unsigned int (*init)(Character*); // slot176; scalar result ignored, type provisional
    unsigned int unknown180[53];
    unsigned int (*setAnimation2)(Character*,int,float,bool,int,int,AnimationCallback); //392
};
struct SceneVisibilityDispatch {
    unsigned int unknown0[18];
    void (*setVisible)(SceneNode*,bool); // measured slot72 only
};
class SceneNode {
public:
    const SceneVisibilityDispatch* primary;
};
class LevelObject {
public:
    // External mutable runtime storage declaration ONLY: no table initializer or payload here.
    static unsigned char s_nodePoolID[256];
    void OnSpawn(); // qualified native entry, observed thisr0 and no explicit arguments
};
class Character : public LevelObject {
public:
    void OnSpawn();
private:
    // Empty declaration-only base adds no storage in this isolated consumed ABI view.
    // Real base relationship is a source lead; complete native class layout stays unproved.
    const CharacterSpawnDispatch* primary; //0
    unsigned short flags; //4
    unsigned char unknown6[10];
    SceneNode* sceneNode; //16
    unsigned char unknown20[16];
    unsigned char objectType; //36; bounds0..255 match external array extent
    unsigned char unknown37[715];
    SceneNode* observedNode752; // secondary scene-like pointer; semantic identity provisional
};

void Character::OnSpawn()
{
    if (s_nodePoolID[objectType] != 0xff && !sceneNode)
        primary->grabSceneNode(this,0,0);
    flags |= 2u;
    LevelObject::OnSpawn();
    sceneNode->primary->setVisible(sceneNode,true);
    observedNode752->primary->setVisible(observedNode752,true);
    primary->init(this);
    // Actual Miami calls replace WCH's earlier single old-interface animation reset.
    // Meanings of83/91 and the zero animation arguments are not recovered enum identities.
    primary->setAnimation2(this,83,1.0f,false,0,0,0);
    primary->setAnimation2(this,91,1.0f,false,0,0,0);
}
