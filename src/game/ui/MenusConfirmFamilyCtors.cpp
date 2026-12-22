// Menus::Minisave, CopBribe and CarRepair constructors.
// Class shapes adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/ui/MenuState.cpp; see src/game/rendering/WCH-LICENSE.txt.
// Each menu name is a named array so that it gets its own .rodata section.

namespace Menus {

class Confirm {
public:
    Confirm(const char* name);
    virtual ~Confirm();

protected:
    unsigned char unknown4[112];
};

class ConfirmPayment : public Confirm {
public:
    ConfirmPayment(const char* name);
    virtual ~ConfirmPayment();
};

static const char minisaveName[] = "Minisave";
static const char copBribeName[] = "CopBribe";
static const char carRepairName[] = "CarRepair";

class Minisave : public Confirm {
public:
    Minisave();
    virtual ~Minisave();
};

Minisave::Minisave() : Confirm(minisaveName)
{
}

class CopBribe : public ConfirmPayment {
public:
    CopBribe();
    virtual ~CopBribe();
};

CopBribe::CopBribe() : ConfirmPayment(copBribeName)
{
}

class CarRepair : public ConfirmPayment {
public:
    CarRepair();
    virtual ~CarRepair();
};

CarRepair::CarRepair() : ConfirmPayment(carRepairName)
{
}

}  // namespace Menus
