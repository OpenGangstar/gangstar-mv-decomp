# DataReloaderManager::checkFiles (nonmatching)

- Symbol: `_ZNK19DataReloaderManager10checkFilesEv`, retail 0x366aac,
  360 bytes, area world.
- Mode: miami_got_generic_v1.
  - GOT: `_ZN14FileSystemBase16s_fileSystemBaseE`.
  - Read-only strings: the sconsmakedata command, "Can't open file for
    reloading the data:" and "File reloaded:".
- Best result: size 360/360, non_reloc_diff=223 (attempt 1; this file).
- Control flow and calls match. The difference is scheduling and registers:
  retail loads the `hasChanged` virtual (FileSystemBase slot 9, +36) before
  computing the two inline STLport `c_str()` arguments, and spills it to
  sp+12.
- Also tried, all equal or worse (356 bytes):
  - swapped loop compares;
  - an if-form `c_str()`;
  - explicit locals for the file system and the directory.
- Layout:
  - entry: +0 reloader (slot 2 reload(stream, path)), +4 directory
    string, +28 path string, +52 changed flag.
  - STLport short string: `c_str` is buffer if `[+20] == &[+16]`, else
    `[+0]`.
