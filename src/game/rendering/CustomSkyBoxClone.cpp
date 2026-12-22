// Reconstructed from Miami retail assembly.
// CustomSkyBoxSceneNode::clone. Retail never allocates the clone: the new
// node pointer is a constant null, so cloneMembers, both material copies
// and the final drop() all address null-based storage, and the function
// returns null. That shape is reproduced literally here.
// boost::intrusive_ptr assignment is copy-and-swap with an inline add_ref
// (refcount at +0) and the external out-of-line destructor.

namespace glitch {
class IReferenceCounted {
public:
    void drop() const;
};

namespace video {
class CMaterial {
public:
    int referenceCount;
};
}

namespace scene {
class CSceneManager;
class ISceneNode : public virtual IReferenceCounted {
public:
    void cloneMembers(ISceneNode* toCopyFrom);
};
}
}

namespace boost {
inline void intrusive_ptr_add_ref(glitch::video::CMaterial* material)
{
    ++material->referenceCount;
}

template <typename T>
class intrusive_ptr {
public:
    intrusive_ptr(const intrusive_ptr& other) : px(other.px)
    {
        if (px)
            intrusive_ptr_add_ref(px);
    }
    ~intrusive_ptr();
    intrusive_ptr& operator=(const intrusive_ptr& other)
    {
        intrusive_ptr(other).swap(*this);
        return *this;
    }
    void swap(intrusive_ptr& other)
    {
        T* temp = px;
        px = other.px;
        other.px = temp;
    }
private:
    T* px;
};
}

class CustomSkyBoxSceneNode : public glitch::scene::ISceneNode {
public:
    glitch::scene::ISceneNode* clone(glitch::scene::ISceneNode* newParent,
                                     glitch::scene::CSceneManager* newManager);

    unsigned char unknown4[0x558 - 4];
    boost::intrusive_ptr<glitch::video::CMaterial> nightMaterial;   // +0x558
    boost::intrusive_ptr<glitch::video::CMaterial> material;        // +0x55c
};

glitch::scene::ISceneNode* CustomSkyBoxSceneNode::clone(glitch::scene::ISceneNode*,
                                                        glitch::scene::CSceneManager*)
{
    CustomSkyBoxSceneNode* node = 0;
    node->cloneMembers(this);
    node->material = material;
    node->nightMaterial = nightMaterial;
    node->drop();
    return node;
}
