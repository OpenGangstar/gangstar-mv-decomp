// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/world/LevelObject.cpp:288 and LevelObject.h. MIT notice retained in WCH-LICENSE.txt.
namespace glitch {
namespace core {
template<class T> class CMatrix4;
}
namespace io {
class IAttributes;
struct SAttributeReadWriteOptions;
}
namespace scene {

// Miami primary virtual declarations through setVisible follow the existing
// Vehicle cleanup reconstruction. Uncalled signatures are partial.
class ISceneNode {
public:
    virtual void serializeAttributes(io::IAttributes*, io::SAttributeReadWriteOptions*) const;
    virtual void deserializeAttributes(io::IAttributes*, io::SAttributeReadWriteOptions*);
    virtual ~ISceneNode();
    virtual void onRegisterSceneNode();
    virtual void onAnimate(unsigned int time);
    virtual void onUpdateTime(unsigned int time);
    virtual void render(void*);
    virtual unsigned int getRenderVertexCount(void*) const;
    virtual const char* getName() const;
    virtual void setName(const char*);
    virtual void setName(const void*);
    virtual const void* getBoundingBox() const;
    virtual const void* getTransformedBoundingBox() const;
    virtual const core::CMatrix4<float>& getAbsoluteTransformation() const;
    virtual void setAbsoluteTransformation(core::CMatrix4<float>&);
    virtual core::CMatrix4<float> getRelativeTransformation() const;
    virtual void setRelativeTransformation(const core::CMatrix4<float>&);
    virtual void setVisible(bool visible);
};

}
}

class SceneNodeManager {
public:
    static SceneNodeManager* getInstance();
    bool drop(int pool, glitch::scene::ISceneNode* node);
};

class LevelObject {
public:
    virtual glitch::scene::ISceneNode* grabSceneNode(int, void***);
    virtual void dropSceneNode();

private:
    void showHighlight(int id);
    bool hasHighlightPool() const { return highlightPoolID != 0xff; }
    static unsigned char s_nodePoolID[256];

    // Partial layout through the highlight-pool byte.
    unsigned char beforeSceneNode[12];
    glitch::scene::ISceneNode* sceneNode;
    glitch::scene::ISceneNode* highlightNode;
    unsigned char beforeObjectType[12];
    unsigned char objectType;
    unsigned char highlightPoolID;
};

void LevelObject::dropSceneNode()
{
    if (s_nodePoolID[objectType] != 0xff && sceneNode) {
        if (highlightNode && hasHighlightPool())
            showHighlight(-1);
        sceneNode->setVisible(false);
        SceneNodeManager* manager = SceneNodeManager::getInstance();
        if (manager->drop(s_nodePoolID[objectType], sceneNode))
            sceneNode = 0;
    }
}
