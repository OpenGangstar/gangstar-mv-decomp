# World::GetInstance (blocked by tools, not by codegen)

Source: `WorldGetInstance.cpp` (the whole World.cpp translation unit).

With `-fno-data-sections` added to the base flags, the GCC 4.4.0 output equals retail for
every World.cpp function, including `_ZN5World11GetInstanceEv` (84 bytes, 0x2b458d), the
28-byte static initializer (it fills the `glitch::ps::vHalf` header constant) and the .bss
block at 0xaa4e4c (`vHalf`, guard and `_ZZN5World11GetInstanceEvE5world`). GetInstance
addresses the guard and the object through one section anchor, so it needs
`-fno-data-sections`. With `-fdata-sections` it differs (separate GOTOFF loads).

Under `-fno-data-sections`, the strong vtable `_ZTV5World` (an extra; `~World` is the key
function and the only virtual) is emitted in plain `.data.rel.ro`. got-tools (current main)
rejects that: ".data.rel.ro: an extra definition's section may not use a code, init/fini,
TLS, relro, GOT, dynamic, note, ARM or GNU name". The committed `tu-world` unit therefore
builds with `-fdata-sections` and leaves GetInstance undefined. Once got-tools accepts a
key-function vtable in plain `.data.rel.ro` (v3.7.6 item C covers this for
comdat_referrers), switch `tu-world` to this source, `-fno-data-sections`, a
`static_initializer` entry and the `.bss` `local_data` that suggest emits.
