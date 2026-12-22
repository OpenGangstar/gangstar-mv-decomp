// Reconstructed from Miami retail assembly.

class AnimationManager {
public:
    static bool isSynchronizable(int animation, int other);
};

bool AnimationManager::isSynchronizable(int animation, int other)
{
    if (other == 169 && animation == 164)
        return true;
    if (other == 125 && animation == 123)
        return true;
    if (other == 6 && animation == 5)
        return true;
    return (other == 4) & (animation == 3);
}
