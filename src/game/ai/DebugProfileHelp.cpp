// Reconstructed from Miami retail assembly (no WCH counterpart).
// Each debug profile forwards showHelp to the DebugProfile base.

namespace glitch { namespace video { class IVideoDriver; } }

class DebugProfile {
public:
    void showHelp();
};

class DP_Default : public DebugProfile { public: void showHelp(); };
class DP_Targeting : public DebugProfile {
public:
    void showHelp();
    void draw2D(glitch::video::IVideoDriver* driver);
};
class DP_Bike : public DebugProfile { public: void showHelp(); };
class DP_Driving : public DebugProfile { public: void showHelp(); };
class DP_Melee : public DebugProfile { public: void showHelp(); };

void DP_Targeting::draw2D(glitch::video::IVideoDriver*) {}

void DP_Default::showHelp() { DebugProfile::showHelp(); }
void DP_Targeting::showHelp() { DebugProfile::showHelp(); }
void DP_Bike::showHelp() { DebugProfile::showHelp(); }
void DP_Driving::showHelp() { DebugProfile::showHelp(); }
void DP_Melee::showHelp() { DebugProfile::showHelp(); }
