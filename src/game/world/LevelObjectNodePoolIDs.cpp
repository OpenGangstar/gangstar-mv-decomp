// Source lead: WCH LevelObject.cpp:940, commit 69988911f45f44aa0abe5305ed57be7161e1d984.
// Only this static storage identity is modeled; this is not a complete class layout.
class LevelObject {
public:
    static unsigned char s_nodePoolID[256];
};

// The remaining 255 elements are implicitly zero-initialized by C++.
// This models the stored file initializer, not later mutable runtime contents.
unsigned char LevelObject::s_nodePoolID[256] = { 0xff };
