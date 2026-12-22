// Reconstructed from Miami retail assembly.
// SaveGame::GetDefaultFilename returns a writable 14-byte buffer holding
// "Gangstar2.sav". It is a function-local static in .data, declared to this
// unit as local_data, so the unit needs -fno-data-sections.

class SaveGame {
public:
    static char* GetDefaultFilename();
};

char* SaveGame::GetDefaultFilename()
{
    static char saveGameFile[14] = "Gangstar2.sav";
    return saveGameFile;
}
