// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/app/GSGameloftLogo.cpp and GSGameloftLogo.h.
// License retained in ../rendering/WCH-LICENSE.txt.
class StateMachine;

// The Miami ctor stores an ASprite pointer; its deleting virtual destructor
// is the second entry at the resource's vtable address point.
class ASprite {
public:
    virtual ~ASprite();
};

// Partial StateBase-derived storage view. Only the primary vtable word and
// resource at offset 4 are established for this isolated cleanup hook.
class GSGameloftLogo {
    const void* vtable;
    ASprite* resource;
public:
    void dtor(const StateMachine*);
};

void GSGameloftLogo::dtor(const StateMachine*)
{
    delete resource;
    resource = 0;
}
