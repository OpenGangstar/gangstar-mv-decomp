// Reconstructed from Miami retail assembly.

namespace gameswf {
class character;
class as_value;
}

class RenderFX {
public:
    gameswf::character* Find(const char* name);
    void InvokeASCallback(gameswf::character* target, const char* function, const gameswf::as_value* arguments, int count);
    void InvokeASCallback(const char* name, const char* function, const gameswf::as_value* arguments, int count);
};

void RenderFX::InvokeASCallback(const char* name, const char* function, const gameswf::as_value* arguments, int count)
{
    InvokeASCallback(Find(name), function, arguments, count);
}
