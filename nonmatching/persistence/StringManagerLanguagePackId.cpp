// StringManager::GetLanguagePackId (0x3663d8). The object code matches retail; the unit does
// not verify yet, see StringManagerLanguagePackId.md. Compile it inside
// src/game/persistence/StringManager.cpp, between removeAccent and unloadPackSheet, with the
// arrays next to the other string arrays.

static const char kEnglish[] = "en";
static const char kFrench[] = "fr";
static const char kSpanish[] = "es";
static const char kGerman[] = "de";
static const char kItalian[] = "it";
static const char kJapanese[] = "ja";
static const char kChinese[] = "zh";
static const char kKorean[] = "ko";

// Maps a two-letter language code to its pack; unknown codes mean English.
int StringManager::GetLanguagePackId(const char* language)
{
    char code[3];
    code[2] = 0;
    code[0] = language[0];
    code[1] = language[1];
    if (strcmp(kEnglish, code) == 0)
        return 0;
    if (strcmp(kFrench, code) == 0)
        return 1;
    if (strcmp(kSpanish, code) == 0)
        return 3;
    if (strcmp(kGerman, code) == 0)
        return 2;
    if (strcmp(kItalian, code) == 0)
        return 4;
    if (strcmp(kJapanese, code) == 0)
        return 5;
    if (strcmp(kChinese, code) == 0)
        return 7;
    if (strcmp(kKorean, code) == 0)
        return 6;
    return 0;
}
