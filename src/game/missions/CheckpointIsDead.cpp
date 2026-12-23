// Reconstructed from the Miami retail assembly at 0x31dbbc; isDead has no
// WCH counterpart. Retail binds it WEAK (header-inline). Its only users are
// the Checkpoint vtable, which tu-checkpoint cannot emit until
// grabSceneNode matches, so it stays in this residual unit.

class Checkpoint {
public:
    bool isDead() const;
};

bool Checkpoint::isDead() const
{
    return false;
}
