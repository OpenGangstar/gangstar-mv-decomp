// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/rendering/menufx.cpp. See src/game/world/WCH-LICENSE.txt.
// Miami passes a scale_mode through to root::set_display_bounds.

namespace gameswf {

enum scale_mode {
    SCALE_MODE_DEFAULT
};

class ref_counted {
public:
    void add_ref() const;
    void drop_ref();
};

class root : public ref_counted {
public:
    void set_display_bounds(int left, int top, int right, int bottom, scale_mode mode);
};

class player {
public:
    root* get_root();
};

}

class DisplayRoot {
public:
    explicit DisplayRoot(gameswf::root* root) : root(root)
    {
        if (root)
            root->add_ref();
    }

    ~DisplayRoot()
    {
        if (root)
            root->drop_ref();
    }

    gameswf::root* get() const { return root; }

private:
    gameswf::root* root;
};

class RenderFX {
public:
    void SetBounds(int left, int top, int right, int bottom, gameswf::scale_mode mode);

private:
    unsigned char unknown0[56];
    gameswf::player* player;    // +56
};

void RenderFX::SetBounds(int left, int top, int right, int bottom, gameswf::scale_mode mode)
{
    DisplayRoot root(player->get_root());
    root.get()->set_display_bounds(left, top, right, bottom, mode);
}
