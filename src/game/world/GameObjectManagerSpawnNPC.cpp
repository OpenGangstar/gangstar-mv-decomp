// Algorithm lead: MIT-licensed WCH GameObjectManager.cpp:41-75 at
// 69988911f45f44aa0abe5305ed57be7161e1d984. See WCH-LICENSE.txt.
// Miami's metatype values and probability boundaries are independently observed.
extern "C" long lrand48();
class LevelObject;
class NPC;
class GameObjectManager {
public:
    NPC* spawnNPC(int metatype, int variant, int chance);
    LevelObject* SpawnGameObject(int metatype);
};

NPC* GameObjectManager::spawnNPC(int metatype, int variant, int chance)
{
    if (metatype == -1) {
        if (variant == -1)
            variant = lrand48() % 2;
        if (chance == -1)
            chance = lrand48() % 100;
        const unsigned int roll = lrand48() % 100;

        if (variant == 0) {
            if (chance <= 70) {
                if (roll < 30) metatype = 165;
                else if (roll - 30 <= 9) metatype = 233;
                else if (roll - 40 <= 9) metatype = 234;
                else if (roll - 50 <= 9) metatype = 235;
                else if (roll - 60 <= 9) metatype = 236;
                else if (roll - 70 <= 29) metatype = 252;
            } else {
                if (roll < 15) metatype = 104;
                else if (roll - 15 <= 17) metatype = 105;
                else if (roll - 33 <= 10) metatype = 101;
                else if (roll - 44 <= 10) metatype = 102;
                else if (roll - 55 <= 10) metatype = 103;
                else if (roll - 66 <= 10) metatype = 109;
                else if (roll - 77 <= 10) metatype = 110;
                else if (roll - 88 <= 11) metatype = 111;
            }
        } else if (chance <= 70) {
            metatype = 166;
        } else {
            if (roll < 35) metatype = 107;
            else if (roll - 35 <= 34) metatype = 108;
            else if (roll - 70 <= 14) metatype = 152;
            else if (roll - 85 <= 14) metatype = 153;
        }
    }
    // Observed return is the helper's unadjusted r0 pointer. Complete NPC/base
    // inheritance and allocation layout are outside this isolated ABI view.
    return reinterpret_cast<NPC*>(SpawnGameObject(metatype));
}
