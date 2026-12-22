// Reconstructed from Miami retail assembly.
// Preferences::GetDefaultFilename returns a writable 1024-byte buffer that
// starts as "Gangstar2.preferences". It is a function-local static in .data,
// declared to this unit as local_data, so the unit needs -fno-data-sections.

class Preferences {
public:
    static char* GetDefaultFilename();
};

char* Preferences::GetDefaultFilename()
{
    static char preferenceFile[1024] = "Gangstar2.preferences";
    return preferenceFile;
}
