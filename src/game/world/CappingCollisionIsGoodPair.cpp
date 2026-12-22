// Reconstructed from Miami retail assembly.
// pairExist (0x2a304c) is archived in nonmatching/world/CappingCollisionPairExist.cpp.

class b2Shape;

namespace std {
template<class A, class B> struct pair {
    A first;
    B second;
};
} // namespace std

class CappingCollisionManager {
public:
    bool isGoodPair(b2Shape* first, b2Shape* second);
    std::pair<b2Shape*, b2Shape*> arrange(b2Shape* first, b2Shape* second);
};

bool CappingCollisionManager::isGoodPair(b2Shape* first, b2Shape* second)
{
    std::pair<b2Shape*, b2Shape*> arranged = arrange(first, second);
    return arranged.first != 0 && arranged.second != 0;
}
