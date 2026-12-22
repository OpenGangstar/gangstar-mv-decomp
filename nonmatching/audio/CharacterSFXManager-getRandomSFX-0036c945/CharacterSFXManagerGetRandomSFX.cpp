// CharacterSFXManager::getRandomSFX(int, int, int&) const, Miami reconstruction from retail assembly.
// Sound types 21..37 come from the shared sound lists; when the shared list for the type is
// empty (or the type is not shared), types 0..20 come from the character's own lists. The pick
// avoids repeating the previous sound (randomExclude). Measured only: the two switches compile
// to jump tables, which the generic GOT mode cannot verify yet. Partial ABI views.

struct SoundList {
    int count;
    int* ids;
};

struct SharedSounds {
    SoundList list0; // 0
    SoundList list8; // 8
    SoundList list16; // 16
    SoundList list24; // 24
    SoundList list32; // 32
    SoundList list40; // 40
    SoundList list48; // 48
    SoundList list56; // 56
    SoundList list64; // 64
    SoundList list72; // 72
    SoundList list80; // 80
    SoundList list88; // 88
    SoundList list96; // 96
    SoundList list104; // 104
    SoundList list112; // 112
    SoundList list120; // 120
    SoundList list128; // 128
};

struct CharacterSounds {
    SoundList list0; // 0
    SoundList list8; // 8
    SoundList list16; // 16
    SoundList list24; // 24
    SoundList list32; // 32
    SoundList list40; // 40
    SoundList list48; // 48
    SoundList list56; // 56
    SoundList list64; // 64
    SoundList list72; // 72
    SoundList list80; // 80
    SoundList list88; // 88
    SoundList list96; // 96
    SoundList list104; // 104
    int unobserved112[1];
    SoundList list116; // 116
    SoundList list124; // 124
    SoundList list132; // 132
    SoundList list140; // 140
    SoundList list148; // 148
    SoundList list156; // 156
    SoundList list164; // 164
};

class CharacterSFXManager {
public:
    int getRandomSFX(int character, int type, int& last) const;

private:
    int randomExclude(int& last, int count) const;

    int characterCount;               // 0
    int unobserved4;
    CharacterSounds** perCharacter;   // 8
    SharedSounds* shared;             // 12
};

int CharacterSFXManager::getRandomSFX(int character, int type, int& last) const
{
    switch (type) {
    case 21:
        if (shared->list72.count)
            return shared->list72.ids[randomExclude(last, shared->list72.count)];
        break;
    case 22:
        if (shared->list32.count)
            return shared->list32.ids[randomExclude(last, shared->list32.count)];
        break;
    case 23:
        if (shared->list112.count)
            return shared->list112.ids[randomExclude(last, shared->list112.count)];
        break;
    case 24:
        if (shared->list96.count)
            return shared->list96.ids[randomExclude(last, shared->list96.count)];
        break;
    case 25:
        if (shared->list24.count)
            return shared->list24.ids[randomExclude(last, shared->list24.count)];
        break;
    case 26:
        if (shared->list64.count)
            return shared->list64.ids[randomExclude(last, shared->list64.count)];
        break;
    case 27:
        if (shared->list56.count)
            return shared->list56.ids[randomExclude(last, shared->list56.count)];
        break;
    case 28:
        if (shared->list48.count)
            return shared->list48.ids[randomExclude(last, shared->list48.count)];
        break;
    case 29:
        if (shared->list40.count)
            return shared->list40.ids[randomExclude(last, shared->list40.count)];
        break;
    case 30:
        if (shared->list80.count)
            return shared->list80.ids[randomExclude(last, shared->list80.count)];
        break;
    case 31:
        if (shared->list88.count)
            return shared->list88.ids[randomExclude(last, shared->list88.count)];
        break;
    case 32:
        if (shared->list8.count)
            return shared->list8.ids[randomExclude(last, shared->list8.count)];
        break;
    case 33:
        if (shared->list16.count)
            return shared->list16.ids[randomExclude(last, shared->list16.count)];
        break;
    case 34:
        if (shared->list0.count)
            return shared->list0.ids[randomExclude(last, shared->list0.count)];
        break;
    case 35:
        if (shared->list120.count)
            return shared->list120.ids[randomExclude(last, shared->list120.count)];
        break;
    case 36:
        if (shared->list128.count)
            return shared->list128.ids[randomExclude(last, shared->list128.count)];
        break;
    case 37:
        if (shared->list104.count)
            return shared->list104.ids[randomExclude(last, shared->list104.count)];
        break;
    }

    if (character < 0 || character >= characterCount)
        return -1;
    switch (type) {
    case 0:
        if (perCharacter[character]->list148.count)
            return perCharacter[character]->list148.ids[randomExclude(last, perCharacter[character]->list148.count)];
        return -1;
    case 1:
        if (perCharacter[character]->list164.count)
            return perCharacter[character]->list164.ids[randomExclude(last, perCharacter[character]->list164.count)];
        return -1;
    case 2:
        if (perCharacter[character]->list132.count)
            return perCharacter[character]->list132.ids[randomExclude(last, perCharacter[character]->list132.count)];
        return -1;
    case 3:
        if (perCharacter[character]->list140.count)
            return perCharacter[character]->list140.ids[randomExclude(last, perCharacter[character]->list140.count)];
        return -1;
    case 4:
        if (perCharacter[character]->list156.count)
            return perCharacter[character]->list156.ids[randomExclude(last, perCharacter[character]->list156.count)];
        return -1;
    case 5:
        if (perCharacter[character]->list0.count)
            return perCharacter[character]->list0.ids[randomExclude(last, perCharacter[character]->list0.count)];
        return -1;
    case 6:
        if (perCharacter[character]->list16.count)
            return perCharacter[character]->list16.ids[randomExclude(last, perCharacter[character]->list16.count)];
        return -1;
    case 7:
        if (perCharacter[character]->list24.count)
            return perCharacter[character]->list24.ids[randomExclude(last, perCharacter[character]->list24.count)];
        return -1;
    case 8:
        if (perCharacter[character]->list8.count)
            return perCharacter[character]->list8.ids[randomExclude(last, perCharacter[character]->list8.count)];
        return -1;
    case 9:
        if (perCharacter[character]->list64.count)
            return perCharacter[character]->list64.ids[randomExclude(last, perCharacter[character]->list64.count)];
        return -1;
    case 10:
        if (perCharacter[character]->list72.count)
            return perCharacter[character]->list72.ids[randomExclude(last, perCharacter[character]->list72.count)];
        return -1;
    case 11:
        if (perCharacter[character]->list48.count)
            return perCharacter[character]->list48.ids[randomExclude(last, perCharacter[character]->list48.count)];
        return -1;
    case 12:
        if (perCharacter[character]->list124.count)
            return perCharacter[character]->list124.ids[randomExclude(last, perCharacter[character]->list124.count)];
        return -1;
    case 13:
        if (perCharacter[character]->list88.count)
            return perCharacter[character]->list88.ids[randomExclude(last, perCharacter[character]->list88.count)];
        return -1;
    case 14:
        if (perCharacter[character]->list104.count)
            return perCharacter[character]->list104.ids[randomExclude(last, perCharacter[character]->list104.count)];
        return -1;
    case 15:
        if (perCharacter[character]->list116.count)
            return perCharacter[character]->list116.ids[randomExclude(last, perCharacter[character]->list116.count)];
        return -1;
    case 16:
        if (perCharacter[character]->list80.count)
            return perCharacter[character]->list80.ids[randomExclude(last, perCharacter[character]->list80.count)];
        return -1;
    case 17:
        if (perCharacter[character]->list56.count)
            return perCharacter[character]->list56.ids[randomExclude(last, perCharacter[character]->list56.count)];
        return -1;
    case 18:
        if (perCharacter[character]->list40.count)
            return perCharacter[character]->list40.ids[randomExclude(last, perCharacter[character]->list40.count)];
        return -1;
    case 19:
        if (perCharacter[character]->list32.count)
            return perCharacter[character]->list32.ids[randomExclude(last, perCharacter[character]->list32.count)];
        return -1;
    case 20:
        if (perCharacter[character]->list96.count)
            return perCharacter[character]->list96.ids[randomExclude(last, perCharacter[character]->list96.count)];
        return -1;
    default:
        return -1;
    }
}
