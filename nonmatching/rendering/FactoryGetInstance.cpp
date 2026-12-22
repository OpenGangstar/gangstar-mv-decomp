// Reconstructed from Miami retail assembly.
// CGameFactory::getInstance and CLightFactory::getInstance are header-inline
// singletons (weak in retail): each constructs a function-local static on
// first use (CLightFactory with its bool argument false) and registers its
// destructor with __aeabi_atexit. CGameFactory's constructor is inline and
// only installs the vtable. The functions are marked used so this unit
// emits them; the guarded statics are weak objects here as in retail.
// Virtual member lists are placeholders; the key functions live elsewhere.

class CGameFactory {
public:
    CGameFactory() {}
    virtual ~CGameFactory();
    virtual void createMaterialRenderer();
    virtual void createMaterial();

    static inline __attribute__((used)) CGameFactory* getInstance()
    {
        static CGameFactory gf;
        return &gf;
    }
};

class CLightFactory {
public:
    explicit CLightFactory(bool enabled);
    virtual ~CLightFactory();

    static inline __attribute__((used)) CLightFactory* getInstance()
    {
        static CLightFactory sLightFactory(false);
        return &sLightFactory;
    }

private:
    bool enabled;   // +4
};
