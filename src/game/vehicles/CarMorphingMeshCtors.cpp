// Reconstructed from Miami retail assembly.

namespace boost { template <class T> class intrusive_ptr; }

namespace glitch {

namespace core
{
template <class T> class aabbox3d;
template <class T> class CMatrix4;
}

namespace video
{
class IVideoDriver;
class CMaterial;
class CMaterialVertexAttributeMap;
}

class IReferenceCounted
{
public:
    virtual ~IReferenceCounted();
    virtual void onDelete();
};

namespace scene {

class IMeshBuffer;

class IMesh : public IReferenceCounted
{
public:
    virtual IMesh* clone() const = 0;
    virtual unsigned getMeshBufferCount() const = 0;
    virtual IMeshBuffer* getMeshBuffer(unsigned index) const = 0;
    virtual const boost::intrusive_ptr<video::CMaterial>& getMaterial(unsigned index) const = 0;
    virtual const boost::intrusive_ptr<video::CMaterialVertexAttributeMap>&
        getMaterialVertexAttributeMap(unsigned index) const = 0;
    virtual void setMaterial(unsigned index, const boost::intrusive_ptr<video::CMaterial>& material,
                             const boost::intrusive_ptr<video::CMaterialVertexAttributeMap>& map) = 0;
    virtual const core::aabbox3d<float>& getBoundingBox() const = 0;
    virtual void setBoundingBox(const core::aabbox3d<float>& box) = 0;
    virtual void* getUserProperty() const;
};

} // namespace scene

namespace collada {

class CColladaDatabase;
struct SController;
class CRootSceneNode;
enum E_PREPARE_BUFFER_STEP {};

class IMesh : public scene::IMesh
{
public:
    virtual int getType() const = 0;
    virtual void onAnimate(unsigned time);
    virtual void onPrepareBufferForRendering(E_PREPARE_BUFFER_STEP step, video::IVideoDriver* driver,
                                             unsigned index) = 0;
    virtual void releaseProcessBuffer(video::IVideoDriver* driver, unsigned index) = 0;
    virtual void init(video::IVideoDriver* driver, bool flag) = 0;
    virtual void setTransform(video::IVideoDriver* driver, const core::CMatrix4<float>& transform);
};

class CMorphingMesh : public IMesh
{
public:
    CMorphingMesh(const CColladaDatabase& database, video::IVideoDriver* driver,
                  SController& controller, CRootSceneNode* root);
    virtual ~CMorphingMesh();
    virtual scene::IMesh* clone() const;
    virtual unsigned getMeshBufferCount() const;
    virtual scene::IMeshBuffer* getMeshBuffer(unsigned index) const;
    virtual const boost::intrusive_ptr<video::CMaterial>& getMaterial(unsigned index) const;
    virtual const boost::intrusive_ptr<video::CMaterialVertexAttributeMap>&
        getMaterialVertexAttributeMap(unsigned index) const;
    virtual void setMaterial(unsigned index, const boost::intrusive_ptr<video::CMaterial>& material,
                             const boost::intrusive_ptr<video::CMaterialVertexAttributeMap>& map);
    virtual const core::aabbox3d<float>& getBoundingBox() const;
    virtual void setBoundingBox(const core::aabbox3d<float>& box);
    virtual int getType() const;
    virtual void onPrepareBufferForRendering(E_PREPARE_BUFFER_STEP step, video::IVideoDriver* driver,
                                             unsigned index);
    virtual void releaseProcessBuffer(video::IVideoDriver* driver, unsigned index);
    virtual void init(video::IVideoDriver* driver, bool flag);

    char m_morphingMeshData[0x3c];
};

} // namespace collada
} // namespace glitch

class CCarMorphingMesh : public glitch::collada::CMorphingMesh
{
public:
    CCarMorphingMesh(const glitch::collada::CColladaDatabase& database,
                     glitch::video::IVideoDriver* driver,
                     glitch::collada::SController& controller,
                     glitch::collada::CRootSceneNode* root);
    virtual ~CCarMorphingMesh() {}

    bool m_dirty;   // 0x40
};

CCarMorphingMesh::CCarMorphingMesh(const glitch::collada::CColladaDatabase& database,
                                   glitch::video::IVideoDriver* driver,
                                   glitch::collada::SController& controller,
                                   glitch::collada::CRootSceneNode* root)
    : glitch::collada::CMorphingMesh(database, driver, controller, root)
{
    m_dirty = true;
}
