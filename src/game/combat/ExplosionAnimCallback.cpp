// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/combat/Explosion.cpp:28. See src/game/world/WCH-LICENSE.txt.
// Partial Miami ISceneNode view: setVisible is vtable slot 18 (+72), matching
// the slot order in WeaponDestructors.cpp.

namespace glitch {
namespace core { template<class T> class CMatrix4; }
namespace io { class IAttributes; class SAttributeReadWriteOptions; }
namespace scene {

class ITimelineController;

class ISceneNode {
public:
    virtual void serializeAttributes(io::IAttributes*, io::SAttributeReadWriteOptions*) const;
    virtual void deserializeAttributes(io::IAttributes*, io::SAttributeReadWriteOptions*);
    virtual ~ISceneNode();
    virtual void onRegisterSceneNode();
    virtual void onAnimate(unsigned);
    virtual void onUpdateTime(unsigned);
    virtual void render(void*);
    virtual unsigned getRenderVertexCount(void*) const;
    virtual const char* getName() const;
    virtual void setName(const char*);
    virtual void setName(const void*);
    virtual const void* getBoundingBox() const;
    virtual const void* getTransformedBoundingBox() const;
    virtual const core::CMatrix4<float>& getAbsoluteTransformation() const;
    virtual void setAbsoluteTransformation(core::CMatrix4<float>&);
    virtual core::CMatrix4<float> getRelativeTransformation() const;
    virtual void setRelativeTransformation(const core::CMatrix4<float>&);
    virtual void setVisible(bool); // +72
};

}
}

void ExplosionAnimCallback(glitch::scene::ITimelineController*, void* data)
{
    static_cast<glitch::scene::ISceneNode*>(data)->setVisible(false);
}
