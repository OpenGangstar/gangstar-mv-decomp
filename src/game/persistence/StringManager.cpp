// StringManager.cpp: one source for the retail translation unit StringManager.cpp
// (STT_FILE #15944), verified in miami_tu_v1. It merges the bodies of the former
// per-function units (StringManagerPacks.cpp, StringManagerPackQueries.cpp,
// StringManagerIsAsian.cpp, StringManagerSheetLoaded.cpp,
// StringManagerUnloadPackSheet.cpp, ../core/StringUtils.cpp and
// ../core/RemoveAccent.cpp) and pool work from StringManagerHelpers.cpp,
// StringManagerIsURL.cpp, StringManagerConstructors.cpp and
// StringManagerDestructors.cpp on one class view. Functions appear in retail address
// order. ~StringManager is the key function, so the StringManager vtable is emitted
// here, as in retail. SHEETS and LANGUAGES are defined at the end.
// The history of formatAmount and loadPackSheet is in
// docs/matches/StringManager-formatAmount-research.md.
//
// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/persistence/StringManager.cpp and StringManager.h. MIT notice retained in
// src/game/world/WCH-LICENSE.txt. Miami differences are reconstructed from Miami
// retail assembly: isAsian(int) covers languages 5..7, pack 1 strings have their
// accents stripped, and removeAccent replaces UTF-8 upper-case accented letters (lead
// byte 0xC3) with their plain ASCII letter in place, comparing signed bytes.

// Shared header static; its dynamic initialisation is the TU's static initializer.
namespace glitch {
namespace core {
template <class T> struct vector3d {
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    T X, Y, Z;
};
}
namespace ps {
static const core::vector3d<float> vHalf(0.5f, 0.5f, 0.5f);
}
}

extern "C" {
int sprintf(char* buffer, const char* format, ...);
void* memcpy(void* destination, const void* source, unsigned int size);
unsigned int strlen(const char*);
int strcmp(const char* left, const char* right);
char* strcat(char* destination, const char* source);
char* strcpy(char* destination, const char* source);
char* strstr(const char* haystack, const char* needle);
void* memset(void* destination, int value, unsigned int size);
}

char* removeAccent(char* str);

void* CustomAlloc(unsigned int size, const char* file, int line, int type);

namespace glitch {
class IReferenceCounted {
public:
    void drop() const;
};
}

// Partial views of the file system objects loadPackSheet uses; only the called
// virtual slots are established.
class IReadFile {
public:
    virtual void slot0();
    virtual void slot1();
    virtual void slot2();
    virtual int read(void* buffer, unsigned int size);

    void drop() const { reinterpret_cast<const glitch::IReferenceCounted*>(this)->drop(); }
};

class IFileSystem {
public:
    virtual void slot0();
    virtual void slot1();
    virtual void slot2();
    virtual IReadFile* createAndOpenFile(const char* path);
};

struct Device {
    char unknown0[0x34];
    IFileSystem* fileSystem;
};

class Application {
public:
    static Application* GetInstance();
    IFileSystem* GetFileSystem() const { return device->fileSystem; }

private:
    char unknown0[0x179bc];
    Device* device;
};

class MenuManager {
public:
    static char getCharAutoLineFeed();
};

class StringManager {
public:
    StringManager();
    virtual ~StringManager();

    const char* getFontName() const;
    static bool isAsian(int language);
    bool isAsian() const;
    bool isPackLoaded(unsigned int pack) const;
    bool isPackSheetLoaded(unsigned int pack, unsigned int sheet) const;
    int getNumberOfLoadedPack() const;
    bool switchPack(unsigned int pack);
    static void formatURL(const char* text, char* output);
    static bool isURL(const char* text);
    static int GetLanguagePackId(const char* language);
    int loadPack(unsigned int pack);
    int loadPackSheet(unsigned int pack, unsigned int sheet);
    void unloadPack(unsigned int pack);
    void unloadPackSheet(unsigned int pack, unsigned int sheet);
    const char* getString(int id) const;
    const char* formatAmount(int amount, bool html, bool currency) const;

private:
    static const char* SHEETS[14];
    static const char* LANGUAGES[9];
    unsigned int currentPack;  // +4, also the language
    void* packSheets[8][13];   // +8
};

// Retail merged these literals with the rest of the TU's strings, so each one is a
// named array with its own section, placed at its retail address. The unit needs
// -fno-data-sections for its statics, so the sections are named here.
#define STRING_SECTION(mangled) __attribute__((section(".rodata." #mangled), aligned(4)))

static const char kFontJapanese[] STRING_SECTION(_ZL13kFontJapanese) = "font_japanese.ttf";
static const char kFontKorean[] STRING_SECTION(_ZL11kFontKorean) = "font_korean.ttf";
static const char kFontLatin[] STRING_SECTION(_ZL10kFontLatin) = "font_latin.ttf";
static const char kFontChinese[] STRING_SECTION(_ZL12kFontChinese) = "font_chinese.ttf";
static const char kUrlFontOpen[] STRING_SECTION(_ZL12kUrlFontOpen) = "<font color=\"#2040FF\">";
static const char kFontClose[] STRING_SECTION(_ZL10kFontClose) = "</font>";
static const char kHttp[] STRING_SECTION(_ZL5kHttp) = "http://";

// The language codes; retail pools some of them into the tails of other files' strings.
static const char kEnglish[] STRING_SECTION(_ZL8kEnglish) = "en";
static const char kFrench[] STRING_SECTION(_ZL7kFrench) = "fr";
static const char kSpanish[] STRING_SECTION(_ZL8kSpanish) = "es";
static const char kGerman[] STRING_SECTION(_ZL7kGerman) = "de";
static const char kItalian[] STRING_SECTION(_ZL8kItalian) = "it";
static const char kJapanese[] STRING_SECTION(_ZL9kJapanese) = "ja";
static const char kChinese[] STRING_SECTION(_ZL8kChinese) = "zh";
static const char kKorean[] STRING_SECTION(_ZL7kKorean) = "ko";

// formatAmount and loadPackSheet.
static const char kDollar[] STRING_SECTION(_ZL7kDollar) = " $";
static const char kSpaceDollar[] STRING_SECTION(_ZL12kSpaceDollar) = "&nbsp;$";
static const char kReversedSpace[] STRING_SECTION(_ZL14kReversedSpace) = ";psbn&";
static const char kPackPath[] STRING_SECTION(_ZL9kPackPath) = "./%s.%s";
static const char kSourceFile[] STRING_SECTION(_ZL11kSourceFile) =
    "..\\..\\..\\project_vs2008/..\\sources\\Data\\Text\\StringManager.cpp";
static const char kNeedles[] STRING_SECTION(_ZL8kNeedles) = "\\?!;|";
static const char kSpace[] STRING_SECTION(_ZL6kSpace) = "&nbsp;";
static const char kEmpty[] STRING_SECTION(_ZL6kEmpty) = "";
static const char kTextFontOpen[] STRING_SECTION(_ZL13kTextFontOpen) = "<font color=\"#FFFF33\">";

const char* StringManager::getFontName() const
{
    if (currentPack == 5)
        return kFontJapanese;
    if (currentPack == 6)
        return kFontKorean;
    const char* latin = kFontLatin;
    if (currentPack == 7)
        return kFontChinese;
    return latin;
}

bool StringManager::isAsian(int language)
{
    return language >= 5 && language <= 7;
}

bool StringManager::isAsian() const
{
    return isAsian(currentPack);
}

bool StringManager::isPackLoaded(unsigned int pack) const
{
    return packSheets[pack][0] != 0;
}

bool StringManager::isPackSheetLoaded(unsigned int pack, unsigned int sheet) const
{
    return packSheets[pack][sheet] != 0;
}

int StringManager::getNumberOfLoadedPack() const
{
    int count = 0;
    for (unsigned int pack = 0; pack < 8; ++pack)
        count += isPackLoaded(pack);
    return count;
}

bool StringManager::switchPack(unsigned int pack)
{
    if (isPackLoaded(pack)) {
        currentPack = pack;
        return true;
    }
    return false;
}

// Wraps the text in the link colour tag.
void StringManager::formatURL(const char* text, char* output)
{
    strcpy(output, kUrlFontOpen);
    strcat(output, text);
    strcat(output, kFontClose);
}

bool StringManager::isURL(const char* text)
{
    return strstr(text, kHttp) != 0;
}

void strRev(char* text)
{
    char* end = text + strlen(text) - 1;
    char* start = text;
    while (start < end) {
        const char value = *start;
        *start++ = *end;
        *end-- = value;
    }
}

char* strchrs(char* text, const char* characters)
{
    const int textLength = strlen(text);
    const int characterCount = strlen(characters);
    for (int i = 0; i < textLength; ++i) {
        for (int j = 0; j < characterCount; ++j) {
            if (text[i] == characters[j])
                return &text[i];
        }
    }
    return 0;
}

// Writes the digits backwards with the pack's separators, then reverses the buffer. The
// non-breaking space is therefore stored backwards too.
const char* StringManager::formatAmount(int amount, bool html, bool currency) const
{
    static const char* nbsp = kReversedSpace;
    static int nbspSize = strlen(nbsp);
    static char szBuffer[64];
    memset(szBuffer, 0, sizeof(szBuffer));
    char* output = szBuffer;
    int remaining = amount;
    if (!amount)
        *output++ = '0';
    else {
        int digits = 0;
        while (remaining) {
            const int quotient = remaining / 10;
            *output++ = remaining - quotient * 10 + '0';
            ++digits;
            if (digits == 3 && quotient) {
                switch (currentPack) {
                case 4:
                    if (html) {
                        strcat(output, nbsp);
                        output += nbspSize;
                    } else
                        *output++ = ' ';
                    break;
                case 5:
                    *output++ = ',';
                    break;
                case 2:
                    *output++ = '.';
                    break;
                case 1:
                case 3:
                    if (amount > 9999) {
                        if (html) {
                            strcat(output, nbsp);
                            output += nbspSize;
                        } else
                            *output++ = ' ';
                    }
                    break;
                default:
                    *output++ = ',';
                    break;
                }
                digits = 0;
            }
            remaining = quotient;
        }
    }
    if (currency) {
        if (currentPack == 0)
            *output++ = '$';
        else if (currentPack == 3)
            *output++ = '$';
    }
    *output = 0;
    strRev(szBuffer);
    if (currency) {
        switch (currentPack) {
        case 4:
            strcat(szBuffer, kDollar);
            break;
        case 1:
        case 2:
        case 5:
            strcat(szBuffer, html ? kSpaceDollar : kDollar);
            break;
        }
    }
    return szBuffer;
}

// The constructor marks no pack as current and clears the 416-byte sheet table.
StringManager::StringManager()
    : currentPack(-1)
{
    memset(packSheets, 0, sizeof(packSheets));
}

char* removeAccent(char* str)
{
    signed char* text = reinterpret_cast<signed char*>(str);
    for (int i = 0; text[i] != 0 && text[i + 1] != 0; i++) {
        if (text[i] == -61 && text[i + 1] == -126) {  // A circumflex
            text[i] = 'A';
            strcpy(reinterpret_cast<char*>(&text[i + 1]), reinterpret_cast<char*>(&text[i + 2]));
        }
        if (text[i] == -61 && text[i + 1] == -128) {  // A grave
            text[i] = 'A';
            strcpy(reinterpret_cast<char*>(&text[i + 1]), reinterpret_cast<char*>(&text[i + 2]));
        }
        if (text[i] == -61 && text[i + 1] == -119) {  // E acute
            text[i] = 'E';
            strcpy(reinterpret_cast<char*>(&text[i + 1]), reinterpret_cast<char*>(&text[i + 2]));
        }
        if (text[i] == -61 && text[i + 1] == -120) {  // E grave
            text[i] = 'E';
            strcpy(reinterpret_cast<char*>(&text[i + 1]), reinterpret_cast<char*>(&text[i + 2]));
        }
        if (text[i] == -61 && text[i + 1] == -117) {  // E diaeresis
            text[i] = 'E';
            strcpy(reinterpret_cast<char*>(&text[i + 1]), reinterpret_cast<char*>(&text[i + 2]));
        }
        if (text[i] == -61 && text[i + 1] == -118) {  // E circumflex
            text[i] = 'E';
            strcpy(reinterpret_cast<char*>(&text[i + 1]), reinterpret_cast<char*>(&text[i + 2]));
        }
        if (text[i] == -61 && text[i + 1] == -114) {  // I circumflex
            text[i] = 'I';
            strcpy(reinterpret_cast<char*>(&text[i + 1]), reinterpret_cast<char*>(&text[i + 2]));
        }
        if (text[i] == -61 && text[i + 1] == -113) {  // I diaeresis
            text[i] = 'I';
            strcpy(reinterpret_cast<char*>(&text[i + 1]), reinterpret_cast<char*>(&text[i + 2]));
        }
        if (text[i] == -61 && text[i + 1] == -108) {  // O circumflex
            text[i] = 'O';
            strcpy(reinterpret_cast<char*>(&text[i + 1]), reinterpret_cast<char*>(&text[i + 2]));
        }
        if (text[i] == -61 && text[i + 1] == -103) {  // U grave
            text[i] = 'U';
            strcpy(reinterpret_cast<char*>(&text[i + 1]), reinterpret_cast<char*>(&text[i + 2]));
        }
        if (text[i] == -61 && text[i + 1] == -101) {  // U circumflex
            text[i] = 'U';
            strcpy(reinterpret_cast<char*>(&text[i + 1]), reinterpret_cast<char*>(&text[i + 2]));
        }
        if (text[i] == -61 && text[i + 1] == -121) {  // C cedilla
            text[i] = 'C';
            strcpy(reinterpret_cast<char*>(&text[i + 1]), reinterpret_cast<char*>(&text[i + 2]));
        }
    }
    return str;
}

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

void StringManager::unloadPackSheet(unsigned int pack, unsigned int sheet)
{
    if (isPackSheetLoaded(pack, sheet)) {
        char** strings = static_cast<char**>(packSheets[pack][sheet]);
        for (int index = 0; strings[index]; ++index) {
            delete[] strings[index];
            strings[index] = 0;
        }
        strings = static_cast<char**>(packSheets[pack][sheet]);
        delete[] strings;
        packSheets[pack][sheet] = 0;
    }
}

void StringManager::unloadPack(unsigned int pack)
{
    if (isPackLoaded(pack)) {
        for (unsigned int sheet = 0; sheet < 13; ++sheet)
            unloadPackSheet(pack, sheet);
    }
}

// Destruction unloads all eight string packs.
StringManager::~StringManager()
{
    for (unsigned int pack = 0; pack < 8; ++pack)
        unloadPack(pack);
}

static inline void swapIfBigEndian(unsigned short& value)
{
    int endian = 1;
    if (*reinterpret_cast<unsigned char*>(&endian) == 0) {
        unsigned char* first = reinterpret_cast<unsigned char*>(&value);
        unsigned char* last = first + sizeof(value) - 1;
        while (first < last) {
            *first ^= *last;
            *last ^= *first;
            *first ^= *last;
            ++first;
            --last;
        }
    }
}

// Reads one sheet of a language pack: a string count, then length-prefixed strings.
// The escapes \\0 and \\1 open and close a font tag, a space before ?, ! or ; becomes a
// non-breaking one, and | stands for the automatic line feed.
int StringManager::loadPackSheet(unsigned int pack, unsigned int sheet)
{
    static const char* fontOpen = kTextFontOpen;
    static const char* fontClose = kFontClose;
    static const char* nbsp = kSpace;
    static const char* strEmpty = kEmpty;
    static const char* needles = kNeedles;
    static char source[1024];
    static char destination[1024];
    char path[100];
    sprintf(path, kPackPath, SHEETS[sheet], LANGUAGES[pack]);
    IReadFile* stream = Application::GetInstance()->GetFileSystem()->createAndOpenFile(path);
    if (!stream)
        return 0;
    unsigned short count;
    unsigned short length;
    stream->read(&count, sizeof(count));
    swapIfBigEndian(count);
    char** strings = static_cast<char**>(CustomAlloc((count + 1) * sizeof(char*), kSourceFile, 162, 2));
    memset(strings, 0, count * sizeof(char*) + 1);
    for (unsigned short i = 0; i < count; ++i) {
        stream->read(&length, sizeof(length));
        swapIfBigEndian(length);
        static int fontOpenSize = strlen(fontOpen);
        static int fontCloseSize = strlen(fontClose);
        static int nbspSize = strlen(nbsp);
        source[0] = 0;
        destination[0] = 0;
        stream->read(source, length);
        source[length] = 0;
        char* last = source;
        int size = 0;
        char* found = strchrs(last, needles);
        while (found) {
            const int copied = found - last;
            memcpy(destination + size, last, copied);
            size += copied;
            destination[size] = 0;
            switch (*found) {
            case '\\':
                switch (found[1]) {
                case '0':
                    memcpy(destination + size, fontOpen, fontOpenSize);
                    size += fontOpenSize;
                    break;
                case '1':
                    memcpy(destination + size, fontClose, fontCloseSize);
                    size += fontCloseSize;
                    break;
                case '\\':
                    destination[size++] = found[1];
                    break;
                }
                ++found;
                break;
            case '?':
            case '!':
            case ';':
                if (size != 0) {
                    const int previous = size - 1;
                    if (destination[previous] == ' ') {
                        memcpy(destination + previous, nbsp, nbspSize);
                        size = previous + nbspSize;
                    }
                }
                destination[size++] = *found;
                break;
            case '|':
                destination[size++] = MenuManager::getCharAutoLineFeed();
                break;
            }
            last = ++found;
            found = strchrs(last, needles);
        }
        destination[size] = 0;
        strcat(destination + size, last);
        const int textLength = strlen(destination);
        strings[i] = const_cast<char*>(strEmpty);
        if (length != 0) {
            strings[i] = static_cast<char*>(CustomAlloc(textLength + 1, kSourceFile, 240, 2));
            strcpy(strings[i], destination);
        }
    }
    strings[count] = 0;
    packSheets[pack][sheet] = strings;
    stream->drop();
    return 1;
}

const char* StringManager::getString(int id) const
{
    const unsigned int sheet = (static_cast<unsigned int>(id) >> 12) & 15u;
    const int index = id & 0xfff;
    if (!isPackSheetLoaded(currentPack, sheet))
        const_cast<StringManager*>(this)->loadPackSheet(currentPack, sheet);
    if (currentPack == 1)
        return removeAccent(static_cast<char* const*>(packSheets[currentPack][sheet])[index]);
    return static_cast<char* const*>(packSheets[currentPack][sheet])[index];
}

int StringManager::loadPack(unsigned int pack)
{
    if (!isPackLoaded(pack))
        loadPackSheet(pack, 0);
    return 0;
}

// Both tables need a section of their own, like the strings above.
#define DATA_SECTION(mangled) __attribute__((section(".data." #mangled)))

// The file extension of each language pack, indexed by pack.
static const char kLanguageEnglish[] STRING_SECTION(_ZL16kLanguageEnglish) = "english";
static const char kLanguageFrench[] STRING_SECTION(_ZL15kLanguageFrench) = "french";
static const char kLanguageGerman[] STRING_SECTION(_ZL15kLanguageGerman) = "german";
static const char kLanguageSpanish[] STRING_SECTION(_ZL16kLanguageSpanish) = "spanish";
static const char kLanguageItalian[] STRING_SECTION(_ZL16kLanguageItalian) = "italian";
static const char kLanguageJapanese[] STRING_SECTION(_ZL17kLanguageJapanese) = "japanese";
static const char kLanguageKorean[] STRING_SECTION(_ZL15kLanguageKorean) = "korean";
static const char kLanguageChinese[] STRING_SECTION(_ZL16kLanguageChinese) = "chinese";

const char* StringManager::LANGUAGES[9] DATA_SECTION(_ZN13StringManager9LANGUAGESE) = {
    kLanguageEnglish,
    kLanguageFrench,
    kLanguageGerman,
    kLanguageSpanish,
    kLanguageItalian,
    kLanguageJapanese,
    kLanguageKorean,
    kLanguageChinese,
    0,
};

// The file name of each sheet, indexed by sheet.
static const char kSheetAbout[] STRING_SECTION(_ZL11kSheetAbout) = "about";
static const char kSheetMenu[] STRING_SECTION(_ZL10kSheetMenu) = "menu";
static const char kSheetMtfInfo[] STRING_SECTION(_ZL13kSheetMtfInfo) = "mtf_info";
static const char kSheetGlobal[] STRING_SECTION(_ZL12kSheetGlobal) = "global";
static const char kSheetCh2[] STRING_SECTION(_ZL9kSheetCh2) = "ch2";
static const char kSheetCh1[] STRING_SECTION(_ZL9kSheetCh1) = "ch1";
static const char kSheetInit[] STRING_SECTION(_ZL10kSheetInit) = "init";
static const char kSheetCh3[] STRING_SECTION(_ZL9kSheetCh3) = "ch3";
static const char kSheetCh4[] STRING_SECTION(_ZL9kSheetCh4) = "ch4";
static const char kSheetCh5[] STRING_SECTION(_ZL9kSheetCh5) = "ch5";
static const char kSheetChx[] STRING_SECTION(_ZL9kSheetChx) = "chx";
static const char kSheetTunes[] STRING_SECTION(_ZL11kSheetTunes) = "tunes";
static const char kSheetChr[] STRING_SECTION(_ZL9kSheetChr) = "chr";

const char* StringManager::SHEETS[14] DATA_SECTION(_ZN13StringManager6SHEETSE) = {
    kSheetAbout,
    kSheetMenu,
    kSheetMtfInfo,
    kSheetGlobal,
    kSheetCh2,
    kSheetCh1,
    kSheetInit,
    kSheetCh3,
    kSheetCh4,
    kSheetCh5,
    kSheetChx,
    kSheetTunes,
    kSheetChr,
    0,
};
