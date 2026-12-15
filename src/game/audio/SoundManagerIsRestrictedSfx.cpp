// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/audio/SoundManager.cpp:508. See src/game/world/WCH-LICENSE.txt.
// Same predicate shape as WCH; the Miami identifier list and its order were
// read from the retail comparison chain (GCC emits each adjacent
// source pair in swapped order).

class SoundManager {
public:
    bool isRestrictedSfx(int id) const;
};

bool SoundManager::isRestrictedSfx(int id) const
{
    return id == 115 || id == 299 || id == 288 || id == 282 ||
           id == 1641 || id == 1642 || id == 1643 || id == 1644 ||
           id == 1645 || id == 1646 || id == 1647 || id == 1648 ||
           id == 1649 || id == 1650 || id == 1651 || id == 1652 ||
           id == 1693 || id == 1694 || id == 1695 || id == 1696 ||
           id == 1697 || id == 1699 || id == 1700 || id == 1701 ||
           id == 1702 || id == 1703 || id == 1704 || id == 1705 ||
           id == 1706 || id == 1707 || id == 1708 || id == 1709 ||
           id == 1710 || id == 1711 || id == 1712 || id == 1713 ||
           id == 1714 || id == 1715 || id == 1716 || id == 1717 ||
           id == 1718 || id == 1719 || id == 1721 || id == 1722 ||
           id == 1725 || id == 1726 || id == 1727 || id == 1729 ||
           id == 1731 || id == 1732 || id == 1733;
}
