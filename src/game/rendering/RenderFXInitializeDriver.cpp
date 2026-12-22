// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984, src/game/rendering/menufx.cpp.
// See src/game/world/WCH-LICENSE.txt.
//
// Miami's deprecated RenderFX::Initialize(IVideoDriver*) logs a warning and
// forwards default InitializationParameters (36 bytes: driver, six zero
// words, glyph option true, scale 1.0f).

namespace gameswf {
void log_msg(const char* format, ...);
}

namespace glitch {
namespace video { class IVideoDriver; }
}

class RenderFX {
public:
    struct InitializationParameters {
        InitializationParameters()
            : driver(0), textureLoader(0), outlineWidth(0), outlineHeight(0),
              bitmapWidth(0), bitmapHeight(0), unknown24(0), glyphOption(true), scale(1.0f)
        {
        }
        glitch::video::IVideoDriver* driver;
        void* textureLoader;
        int outlineWidth;
        int outlineHeight;
        int bitmapWidth;
        int bitmapHeight;
        int unknown24;
        bool glyphOption;
        float scale;
    };

    static void Initialize(InitializationParameters& parameters);
    static void Initialize(glitch::video::IVideoDriver* driver);
};

static const char deprecatedInitialize[] =
    "RenderFX::Initialize(gameswf::video_driver* videoDriver) deprecated. "
    "Use RenderFX::Initialize(InitializationParameters& parameters) instead.\n";

void RenderFX::Initialize(glitch::video::IVideoDriver* driver)
{
    gameswf::log_msg(deprecatedInitialize);
    InitializationParameters parameters;
    parameters.driver = driver;
    Initialize(parameters);
}
