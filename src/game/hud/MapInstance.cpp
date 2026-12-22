// Reconstructed from Miami retail assembly.
// Map is a lazily created singleton stored in the global gMap; the
// allocation file/line pair is the retail CustomAlloc argument.

void* CustomAlloc(unsigned int size, const char* filename, int line, int category);

inline void* operator new(unsigned int size, const char* filename, int line, int category)
{
    return CustomAlloc(size, filename, line, category);
}

class Map {
public:
    Map();
    ~Map();
    static Map* getGMapInstance();
    static void FreeInstance();
    static Map* getInstance();

    unsigned char unobserved0[84];
};

extern Map* gMap;

Map* Map::getGMapInstance()
{
    return gMap;
}

void Map::FreeInstance()
{
    if (gMap)
        delete gMap;
    gMap = 0;
}

Map* Map::getInstance()
{
    if (!gMap)
        gMap = new ("..\\..\\..\\project_vs2008/..\\sources\\Game\\HUD\\Elements\\Map.cpp", 23, 1) Map();
    return gMap;
}
