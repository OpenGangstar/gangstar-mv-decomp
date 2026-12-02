// Initial object-probe notes, before production registration:
// Research only: ordinary singleton getter; zero production matching credit.
// WCH Application.cpp at 69988911f45f44aa0abe5305ed57be7161e1d984 supplies
// the static pointer-return signature; its local-static implementation differs.
// Miami's global load follows the pinned ELF/MCP; no class storage is modelled.
class Application {
public:
    static Application* GetInstance();
};
extern Application* gApplication;

Application* Application::GetInstance()
{
    return gApplication;
}

// Registered verification is documented in docs/matches/Application-singleton.md.
// Only selected code is credited; BSS storage and runtime state are not reconstructed.
