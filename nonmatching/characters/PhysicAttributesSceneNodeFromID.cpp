// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/characters/PhysicAttributes.cpp:185. See src/game/world/WCH-LICENSE.txt.
// Partial Miami ABI view: scene nodes carry their sibling hook at +4 and the
// child list sentinel at +244; getID is vtable slot +76.

namespace glitch {
namespace scene {
struct ListHook {
    ListHook* next;
    ListHook* prev;
};

class ISceneNodeBase {
public:
    virtual void unknown0();
    virtual void unknown4();
    virtual void unknown8();
    virtual void unknown12();
    virtual void unknown16();
    virtual void unknown20();
    virtual void unknown24();
    virtual void unknown28();
    virtual void unknown32();
    virtual void unknown36();
    virtual void unknown40();
    virtual void unknown44();
    virtual void unknown48();
    virtual void unknown52();
    virtual void unknown56();
    virtual void unknown60();
    virtual void unknown64();
    virtual void unknown68();
    virtual void unknown72();
    virtual int getID() const; // +76
};

class ISceneNode : public ISceneNodeBase, public ListHook {
public:
    unsigned char unknown12[0xf4 - 0xc];
    ListHook children; // +244
};
}
}

class PhysicAttributes {
public:
    glitch::scene::ISceneNode* GetSceneNodeFromID(glitch::scene::ISceneNode* node, int id);
};

glitch::scene::ISceneNode* PhysicAttributes::GetSceneNodeFromID(glitch::scene::ISceneNode* node, int id)
{
    glitch::scene::ListHook* child = node->children.next;
    if (node->getID() == id)
        return node;
    for (; child != &node->children; child = child->next) {
        glitch::scene::ISceneNode* found =
            GetSceneNodeFromID(static_cast<glitch::scene::ISceneNode*>(child), id);
        if (found)
            return found;
    }
    return 0;
}
