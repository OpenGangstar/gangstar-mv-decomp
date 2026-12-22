# Car and Helicopter loadExtraNodeElements blocked by a tool gap

- `_ZN3Car21loadExtraNodeElementsEv`: retail 0x33a468, 276 bytes. `tryunit --measure` gives obj_size equal to retail_size, non_reloc_diff 0.
- `_ZN10Helicopter21loadExtraNodeElementsEv`: retail 0x340524, 248 bytes. `tryunit --measure` gives obj_size equal to retail_size, non_reloc_diff 0.
- Blocked: the linker merged their string literals with other translation units, so the retail strings are not contiguous:
  - "root-node" is at 0x5bd4e4.
  - "car_body-node" is shared with Moto at 0x5c1b5c.
  - The wheel and interior names are at 0x5c1e54.
  - The Helis_* names are at 0x5c21c4.
  - Named objects from Vehicle.cpp and Helicopter.cpp sit between them.
- `miami_got_generic_v1` maps one `.rodata.str1.4` span per unit and rejects it with
  "generic GOT: .rodata.str1.4: retail span overlaps a named symbol".
- It needs tool support for per-string rodata mapping.
- The sibling Moto::loadExtraNodeElements uses contiguous strings and is EXACT in unit `moto-load-extra-nodes`.
