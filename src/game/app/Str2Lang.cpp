// Reconstructed from Miami retail assembly.
// Str2Lang: language code to StringManager language index.

extern "C" int strcasecmp(const char* a, const char* b);

class StringManager {
public:
    static const char* LANGUAGES[];
};

int Str2Lang(const char* code)
{
    int language = 0;
    for (int i = 0; StringManager::LANGUAGES[i]; i++) {
        if (strcasecmp(code, StringManager::LANGUAGES[i]) == 0) {
            language = i;
            break;
        }
    }
    return language;
}
