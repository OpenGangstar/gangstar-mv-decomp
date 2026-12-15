// Reconstructed from Miami retail assembly. State-kind identifiers:
// GSMainMenu 3, GSInGameMenu 4.

class GSMainMenu {
public:
    bool IsKindOf(int kind);
};

class GSInGameMenu {
public:
    bool IsKindOf(int kind);
};

bool GSMainMenu::IsKindOf(int kind)
{
    return kind == 3;
}

bool GSInGameMenu::IsKindOf(int kind)
{
    return kind == 4;
}
