// Reconstructed from Miami retail assembly.

class LevelObject {
public:
    static void freeHighlights();

    static char* s_highlights;
    static char* s_highlightsIcons;
};

void LevelObject::freeHighlights()
{
    delete[] s_highlights;
    s_highlights = 0;
    delete[] s_highlightsIcons;
    s_highlightsIcons = 0;
}
