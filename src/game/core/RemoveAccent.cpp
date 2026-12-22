// Reconstructed from Miami retail assembly. Replaces the UTF-8 encoded
// upper-case accented letters (lead byte 0xC3) with their plain ASCII letter
// in place. The comparisons are made on signed bytes.

extern "C" char* strcpy(char* destination, const char* source);

char* removeAccent(char* str)
{
    signed char* text = reinterpret_cast<signed char*>(str);
    for (int i = 0; text[i] != 0 && text[i + 1] != 0; i++) {
        if (text[i] == -61 && text[i + 1] == -126) {  // Â
            text[i] = 'A';
            strcpy(reinterpret_cast<char*>(&text[i + 1]), reinterpret_cast<char*>(&text[i + 2]));
        }
        if (text[i] == -61 && text[i + 1] == -128) {  // À
            text[i] = 'A';
            strcpy(reinterpret_cast<char*>(&text[i + 1]), reinterpret_cast<char*>(&text[i + 2]));
        }
        if (text[i] == -61 && text[i + 1] == -119) {  // É
            text[i] = 'E';
            strcpy(reinterpret_cast<char*>(&text[i + 1]), reinterpret_cast<char*>(&text[i + 2]));
        }
        if (text[i] == -61 && text[i + 1] == -120) {  // È
            text[i] = 'E';
            strcpy(reinterpret_cast<char*>(&text[i + 1]), reinterpret_cast<char*>(&text[i + 2]));
        }
        if (text[i] == -61 && text[i + 1] == -117) {  // Ë
            text[i] = 'E';
            strcpy(reinterpret_cast<char*>(&text[i + 1]), reinterpret_cast<char*>(&text[i + 2]));
        }
        if (text[i] == -61 && text[i + 1] == -118) {  // Ê
            text[i] = 'E';
            strcpy(reinterpret_cast<char*>(&text[i + 1]), reinterpret_cast<char*>(&text[i + 2]));
        }
        if (text[i] == -61 && text[i + 1] == -114) {  // Î
            text[i] = 'I';
            strcpy(reinterpret_cast<char*>(&text[i + 1]), reinterpret_cast<char*>(&text[i + 2]));
        }
        if (text[i] == -61 && text[i + 1] == -113) {  // Ï
            text[i] = 'I';
            strcpy(reinterpret_cast<char*>(&text[i + 1]), reinterpret_cast<char*>(&text[i + 2]));
        }
        if (text[i] == -61 && text[i + 1] == -108) {  // Ô
            text[i] = 'O';
            strcpy(reinterpret_cast<char*>(&text[i + 1]), reinterpret_cast<char*>(&text[i + 2]));
        }
        if (text[i] == -61 && text[i + 1] == -103) {  // Ù
            text[i] = 'U';
            strcpy(reinterpret_cast<char*>(&text[i + 1]), reinterpret_cast<char*>(&text[i + 2]));
        }
        if (text[i] == -61 && text[i + 1] == -101) {  // Û
            text[i] = 'U';
            strcpy(reinterpret_cast<char*>(&text[i + 1]), reinterpret_cast<char*>(&text[i + 2]));
        }
        if (text[i] == -61 && text[i + 1] == -121) {  // Ç
            text[i] = 'C';
            strcpy(reinterpret_cast<char*>(&text[i + 1]), reinterpret_cast<char*>(&text[i + 2]));
        }
    }
    return str;
}
