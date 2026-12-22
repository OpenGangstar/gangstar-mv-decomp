// Reconstructed from Miami retail assembly.
// Partial Miami ABI view: scene node +0 and two duplicated strings +4/+8.

extern "C" char* strdup(const char* text);

namespace glitch {
namespace scene {
class ISceneNode;
} // namespace scene
} // namespace glitch

class Prop {
public:
    Prop(glitch::scene::ISceneNode* node, const char* name, const char* group);
    Prop& operator=(const Prop& other);

private:
    glitch::scene::ISceneNode* node; // +0
    char* name;                      // +4
    char* group;                     // +8
};

Prop::Prop(glitch::scene::ISceneNode* sceneNode, const char* propName, const char* propGroup)
{
    node = sceneNode;
    name = strdup(propName);
    group = strdup(propGroup);
}

Prop& Prop::operator=(const Prop& other)
{
    if (this != &other) {
        node = other.node;
        name = strdup(other.name);
        group = strdup(other.group);
    }
    return *this;
}
