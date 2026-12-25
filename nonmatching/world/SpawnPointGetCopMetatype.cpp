// Nonmatching candidate; see SpawnPointGetCopMetatype.md.
// Uses the class views of src/game/world/SpawnPoint.cpp plus the declaration
// `int _getCopMetatype(int wantedLevel) const;` in SpawnPoint.

// Returns the police metatype for the wanted level that fits this point's kind, or -1.
int SpawnPoint::_getCopMetatype(int wantedLevel) const
{
    int result = -1;
    switch (wantedLevel) {
    case 3: {
        const int kind = s_metatypesSpawnCst[spawnGroup]->kind;
        if (kind == 8)
            result = glitch::os::Randomizer::rand() & 1 ? 0x5a : 0xc4;
        else if (kind == 3)
            result = 0x3d;
        else if (kind == 5)
            result = 0x3b;
        break;
    }
    case 4: {
        const int kind = s_metatypesSpawnCst[spawnGroup]->kind;
        if (kind == 8)
            result = 0x5b;
        else if (kind == 3)
            result = 0x5c;
        else if (kind == 5)
            result = 0x3b;
        break;
    }
    case 5: {
        const int kind = s_metatypesSpawnCst[spawnGroup]->kind;
        if (kind == 8)
            result = 0xbe;
        else if (kind == 3)
            result = 0xbf;
        else if (kind == 5)
            result = 0x3b;
        break;
    }
    default: {
        const int kind = s_metatypesSpawnCst[spawnGroup]->kind;
        if (kind == 8)
            result = glitch::os::Randomizer::rand() & 1 ? 0x5a : 0xc4;
        else if (kind == 3)
            result = 0x3c;
        break;
    }
    }
    return result;
}
