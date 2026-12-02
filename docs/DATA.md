# Data verification scope

The game-only stored-data denominator currently covers classified named
objects in .rodata, .init_array, .data.rel.ro and .data. Overlapping object
ranges count once. Unnamed storage and unresolved ownership are excluded
and disclosed in progress output. BSS placement is outside this denominator.

The current verifier requires compared symbols to be free of overlapping
relocations and verifies their compiled and linked bytes. Pointer-rich data,
relocated vtables, initializer arrays and complete BSS placement require
additional verification work.

West Coast Hustle's mature data catalogue and linker scripts cannot be
copied with their addresses or completion statuses. This project retains its
actual supported data measurements. Read BUILDING.md and ANALYSIS.md before
making or reporting a data claim.
