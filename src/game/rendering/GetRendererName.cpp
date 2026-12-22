// Reconstructed from Miami retail assembly.
// GetRendererName reports which PowerVR family the GL renderer string names.

extern "C" const unsigned char* glGetString(unsigned int name);
extern "C" int strncmp(const char* a, const char* b, unsigned int count);

static const char rendererMBX[] = "PowerVR MBX";
static const char rendererSGX[] = "PowerVR SGX";

const char* GetRendererName()
{
    const char* renderer = reinterpret_cast<const char*>(glGetString(0x1F01));
    if (strncmp(rendererMBX, renderer, 11) == 0)
        return rendererMBX;
    return rendererSGX;
}
