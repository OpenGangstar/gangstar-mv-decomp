// Reconstructed from Miami retail assembly.

namespace glitch {
namespace memory { enum E_MEMORY_HINT { EMH_DEFAULT = 0 }; }
namespace core {
template<class T, memory::E_MEMORY_HINT H>
class SAllocator {
};
}
}

namespace std {
template<class C> struct char_traits;

// stlport string view: dynamic buffer pointer at +0, local buffer at +16,
// start-of-storage at +20.
template<class C, class T, class A>
class basic_string {
public:
    basic_string(const C* text, const A& allocator);
    ~basic_string();
    typedef A allocator_type;
    const C* c_str() const
    {
        const C* start = startOfStorage;
        if (start != reinterpret_cast<const C*>(localBuffer))
            start = dynamicBuffer;
        return start;
    }

private:
    C* dynamicBuffer;
    unsigned char unknown4[12];
    unsigned char localBuffer[4];
    C* startOfStorage;
};
}

typedef std::basic_string<char, std::char_traits<char>,
                          glitch::core::SAllocator<char, glitch::memory::EMH_DEFAULT> > GlitchString;

class CCustomFileSystem {
public:
    GlitchString getAbsolutePath(const GlitchString& filename) const;
};

GlitchString CCustomFileSystem::getAbsolutePath(const GlitchString& filename) const
{
    GlitchString::allocator_type allocator;
    return GlitchString(filename.c_str(), allocator);
}
