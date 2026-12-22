// Reconstructed from Miami retail assembly.
// appKeyPressed: refresh the sound switch and forward the first key press.

extern bool gUseSounds;
extern bool KepPressed;

extern "C" int nativeGetDeviceSoundType();
void DeviceKeyPress(int key);

extern "C" void appKeyPressed(int key)
{
    if (nativeGetDeviceSoundType() == 0 || nativeGetDeviceSoundType() == 1)
        gUseSounds = false;
    else
        gUseSounds = true;
    if (!KepPressed)
        DeviceKeyPress(key);
    KepPressed = true;
}
