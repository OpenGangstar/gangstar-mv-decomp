/* Toolchain probes for the libpng 1.2.32 version API and ISO PNG signature. */
unsigned long png_access_version_number(void)
{
    return 10232UL;
}

const unsigned char png_sig[8] = {137, 80, 78, 71, 13, 10, 26, 10};
