// Inactive research source; no credit. See PhysicLoadArrays.md.
// Uses the class views of src/game/world/PhysicAttributes.cpp and these declarations.

// An open file of the device's file system; only the read slot is used here.
class ReadFile {
public:
    virtual ~ReadFile();
    virtual void slot2();
    virtual int read(void* buffer, unsigned int size); // slot 3
};

class FileSystem {
public:
    virtual ~FileSystem();
    virtual void slot2();
    virtual ReadFile* open(const char* path); // slot 3
};

struct Device {
    unsigned char unknown0[52];
    FileSystem* fileSystem; // +52
};

class Application {
public:
    static Application* GetInstance();
    unsigned char unknown0[0x179bc];
    Device* device; // +0x179bc
};

struct MemBlock;
MemBlock* StartBlock(unsigned int size, char* buffer);
void EndBlock(MemBlock* block);

// Further static members of PhysicAttributes: s_meshBufferCnt and the tables are already
// declared; the material indices are `static int` like MATERIAL_TYPE_CLIFF, and
//     static void LoadArrays(const char* path);

// Reads the packed physics tables of the level through a static memory block. Miami stores
// four neighbour tables per mesh buffer, counted overlap lists and the packed heightmap.
// The line numbers of the allocations are those of the retail listing.
void PhysicAttributes::LoadArrays(const char* path)
{
    static char sPhysicalAttributeBuffer[737280];
    ReadFile* file = Application::GetInstance()->device->fileSystem->open(path);
    MemBlock* block = StartBlock(sizeof(sPhysicalAttributeBuffer), sPhysicalAttributeBuffer);
    file->read(&s_meshBufferCnt, 4);
    s_neighborsCnt = new (PHYSIC_ATTRIBUTES_FILE, 2732, 2) unsigned short[s_meshBufferCnt];
    s_neighbors = new (PHYSIC_ATTRIBUTES_FILE, 2733, 2) unsigned short**[s_meshBufferCnt];
    s_neighborsWrongWay = new (PHYSIC_ATTRIBUTES_FILE, 2734, 2) unsigned char*[s_meshBufferCnt];
    s_overlapping = new (PHYSIC_ATTRIBUTES_FILE, 2735, 2) unsigned short**[s_meshBufferCnt];
    s_overlappingCnt = new (PHYSIC_ATTRIBUTES_FILE, 2736, 2) unsigned short*[s_meshBufferCnt];
    file->read(s_neighborsCnt, s_meshBufferCnt * 2);
    for (int i = 0; i < s_meshBufferCnt; ++i) {
        s_neighbors[i] = new (PHYSIC_ATTRIBUTES_FILE, 2741, 2) unsigned short*[4];
        s_neighborsWrongWay[i] = new (PHYSIC_ATTRIBUTES_FILE, 2742, 2)
            unsigned char[static_cast<unsigned short>(s_neighborsCnt[i] / 3)];
        s_overlapping[i] = new (PHYSIC_ATTRIBUTES_FILE, 2743, 2)
            unsigned short*[static_cast<unsigned short>(s_neighborsCnt[i] / 3)];
        s_overlappingCnt[i] = new (PHYSIC_ATTRIBUTES_FILE, 2744, 2)
            unsigned short[static_cast<unsigned short>(s_neighborsCnt[i] / 3)];
    }
    for (int i = 0; i < s_meshBufferCnt; ++i) {
        for (int j = 0; j < 4; ++j) {
            s_neighbors[i][j] = new (PHYSIC_ATTRIBUTES_FILE, 2751, 2)
                unsigned short[static_cast<unsigned short>(s_neighborsCnt[i] / 3)];
            file->read(s_neighbors[i][j], s_neighborsCnt[i] * 2 / 3);
        }
    }
    for (int i = 0; i < s_meshBufferCnt; ++i)
        file->read(s_neighborsWrongWay[i], static_cast<unsigned short>(s_neighborsCnt[i] / 3));
    file->read(&MATERIAL_TYPE_ROAD, 4);
    file->read(&MATERIAL_TYPE_SIDEWALK, 4);
    file->read(&MATERIAL_TYPE_PARK, 4);
    file->read(&MATERIAL_TYPE_BUILDING_BASE, 4);
    file->read(&MATERIAL_TYPE_INTERSECTION, 4);
    file->read(&MATERIAL_TYPE_CLIFF, 4);
    file->read(&MATERIAL_TYPE_WATER, 4);
    file->read(&MATERIAL_TYPE_DEATH_WATER, 4);

    unsigned short length;
    file->read(&length, 2);
    s_cliffVertexKeyMap = new (PHYSIC_ATTRIBUTES_FILE, 2773, 2) unsigned short[length];
    file->read(s_cliffVertexKeyMap, length * 2);
    file->read(&length, 2);
    s_cliffTriMap = new (PHYSIC_ATTRIBUTES_FILE, 2779, 2) unsigned short[length];
    file->read(s_cliffTriMap, length * 2);

    for (int i = 0; i < s_meshBufferCnt; ++i) {
        for (int j = 0; j < static_cast<unsigned short>(s_neighborsCnt[i] / 3); ++j) {
            unsigned short overlapCount;
            file->read(&overlapCount, 2);
            s_overlappingCnt[i][j] = overlapCount;
            if (overlapCount) {
                s_overlapping[i][j] = new (PHYSIC_ATTRIBUTES_FILE, 2792, 2) unsigned short[overlapCount];
                file->read(s_overlapping[i][j], overlapCount * 2);
            }
        }
    }

    unsigned short vertexCount = 0;
    file->read(&vertexCount, 2);
    s_heightmapPosition = new (PHYSIC_ATTRIBUTES_FILE, 2801, 2) HeightmapVertex[vertexCount];
    file->read(s_heightmapPosition, vertexCount * sizeof(HeightmapVertex));
    s_heightmapIndex = new (PHYSIC_ATTRIBUTES_FILE, 2804, 2) unsigned short*[s_meshBufferCnt];
    for (int i = 0; i < s_meshBufferCnt; ++i) {
        s_heightmapIndex[i] = new (PHYSIC_ATTRIBUTES_FILE, 2808, 2) unsigned short[s_neighborsCnt[i]];
        file->read(s_heightmapIndex[i], s_neighborsCnt[i] * 2);
    }

    s_nodeCost = new (PHYSIC_ATTRIBUTES_FILE, 2812, 2) float*[2];
    for (int i = 0; i < 2; ++i)
        s_nodeCost[i] = new (PHYSIC_ATTRIBUTES_FILE, 2815, 2) float[s_meshBufferCnt];
    s_nodeCost[0][MATERIAL_TYPE_SIDEWALK] = 1.0f;
    s_nodeCost[0][MATERIAL_TYPE_ROAD] = 999.0f;
    s_nodeCost[0][MATERIAL_TYPE_PARK] = 1.0f;
    s_nodeCost[0][MATERIAL_TYPE_BUILDING_BASE] = 999.0f;
    s_nodeCost[0][MATERIAL_TYPE_INTERSECTION] = 999.0f;
    s_nodeCost[0][MATERIAL_TYPE_CLIFF] = 999.0f;
    s_nodeCost[0][MATERIAL_TYPE_WATER] = 999.0f;
    s_nodeCost[0][MATERIAL_TYPE_DEATH_WATER] = 999.0f;
    s_nodeCost[1][MATERIAL_TYPE_SIDEWALK] = 999.0f;
    s_nodeCost[1][MATERIAL_TYPE_ROAD] = 1.0f;
    s_nodeCost[1][MATERIAL_TYPE_PARK] = 999.0f;
    s_nodeCost[1][MATERIAL_TYPE_BUILDING_BASE] = 999.0f;
    s_nodeCost[1][MATERIAL_TYPE_INTERSECTION] = 1.0f;
    s_nodeCost[1][MATERIAL_TYPE_CLIFF] = 999.0f;
    s_nodeCost[1][MATERIAL_TYPE_WATER] = 999.0f;
    s_nodeCost[1][MATERIAL_TYPE_DEATH_WATER] = 999.0f;
    if (block)
        EndBlock(block);
}
