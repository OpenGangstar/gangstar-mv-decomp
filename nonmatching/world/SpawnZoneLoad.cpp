// Inactive research source; see SpawnZoneLoad.md. Uses the class views of
// src/game/world/SpawnPoint.cpp plus the members listed in the note.

// STLport vector members used by the resize call.
//     void resize(unsigned int count, const T& value = T())
//     {
//         if (count < size())
//             erase(begin() + count, end());
//         else
//             insert(end(), count - size(), value);
//     }
//     void insert(T* position, unsigned int count, const T& value)
//     {
//         if (count != 0) {
//             if ((unsigned int)(endOfStorage - finish) < count)
//                 _M_insert_overflow(position, value, __true_type(), count, false);
//             else
//                 _M_fill_insert_aux(position, count, value);
//         }
//     }
//     T* erase(T* first, T* last)
//     {
//         if (first != last) {
//             unsigned int size = (char*)finish - (char*)last;
//             finish = size != 0 ? (T*)((char*)memmove(first, last, size) + size) : first;
//         }
//         return first;
//     }

// Reads an exported zone. The base class registers the point, so the zone takes itself
// off the spawn-point list again.
void SpawnZone::Load(const Structs::SpawnZone& data)
{
    name = data.name;
    SpawnPoint::Load(data);
    s_spawnPoints.resize(s_spawnPoints.size() - 1);
    box = glitch::core::aabbox3d<float>(vector3df(data.boxMin[0], data.boxMin[1], data.boxMin[2]),
                                        vector3df(data.boxMax[0], data.boxMax[1], data.boxMax[2]));
    kind = data.kind;
    unknown136 = data.unknown84;
    unknown140 = data.unknown88;
    switch (kind) {
    case 8:
        type = 0;
        break;
    case 3:
        type = 1;
        break;
    case 5:
        type = 3;
        break;
    case 6:
        type = 5;
        break;
    case 16:
        type = 6;
        break;
    case 17:
        type = 2;
        break;
    }
    spawnTime = 2000;
}
