# CGameFactory::getInstance (0x28502c, 92 B) and CLightFactory::getInstance (0x285820, 88 B), blocked

Source: `FactoryGetInstance.cpp`, a generic GOT unit (`factory-get-instance`).

Both functions match in a local opcode comparison. The only
differences are bl against blx for PLT calls (__cxa_guard_acquire,
__cxa_guard_release, __aeabi_atexit).

The full check fails:
`_ZGVZN12CGameFactory11getInstanceEvE2gf: extra definition needs its own allocated section matching the retail type/mode`.
Each singleton object and its guard are WEAK objects in COMDAT `.bss`
(NOBITS) sections. got-tools-v3.1 accepts only PROGBITS sections for
`extra_definitions`. The units can be credited once the tool accepts
NOBITS extras.
