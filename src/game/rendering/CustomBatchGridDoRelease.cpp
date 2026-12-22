// Reconstructed from Miami retail assembly.

void DestroyCollisionCallback(int, void*, void*);

struct SCollisionShape {
    short type;
};

struct SSegmentEntry {
    unsigned char unknown0[44];
    SCollisionShape* collision;  // +44
};

struct SSegmentTable {
    unsigned char unknown0[8];
    char* entries;               // +8
    unsigned char unknown12[100];
    int stride;                  // +112
};

class CCustomBatchGridSceneNode {
public:
    bool doRelease(void* segment) const;

    unsigned char unknown0[300];
    SSegmentTable* m_segments;   // +300
};

bool CCustomBatchGridSceneNode::doRelease(void* segment) const
{
    SSegmentTable* table = m_segments;
    SSegmentEntry* entry = reinterpret_cast<SSegmentEntry*>(table->entries + table->stride * (int)segment);
    SCollisionShape* collision = entry->collision;
    if (collision && collision->type == 1) {
        DestroyCollisionCallback(0, segment, (void*)this);
        return false;
    }
    return true;
}
