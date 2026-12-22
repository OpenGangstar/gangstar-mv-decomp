// log_callback: the gameswf log callback. Reconstructed from Miami retail
// assembly. Every message goes to message_log, and errors are also written
// to stderr. `used` keeps the otherwise unreferenced file-local definition.
// message_log is a file-local function of the same retail translation unit
// (owned elsewhere), so it is reached through an asm-label declaration.

extern "C" {
struct FILE_ {
    unsigned char storage[84];
};
extern FILE_ __sF[];
int fputs(const char* text, FILE_* stream);
int fflush(FILE_* stream);
}

void message_log(const char* message) __asm__("_ZL11message_logPKc");

static void __attribute__((used)) log_callback(bool error, const char* message)
{
    if (error) {
        message_log(message);
        fputs(message, &__sF[2]);
        fflush(&__sF[2]);
    } else {
        message_log(message);
    }
}
