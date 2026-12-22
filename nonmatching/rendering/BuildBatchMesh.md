# buildBatchMesh (nonmatching)

- Symbol: `_Z14buildBatchMeshv`, retail 0x28783c, 788 bytes, area rendering.
  No WCH counterpart.
- Attempts: 3 of 6.
  - Best on layout: attempt 2, 804/788 bytes, non_reloc_diff=293.
  - Current source: attempt 3, 776/788 bytes, non_reloc_diff=325. Its
    object sizes are right, but the register roles are worse.
- Reconstructed flow:
  1. Texture flags; a CCustomResFactory installed into
     `CResFileManager::Inst`; `CStreamTextureManager` init.
  2. Construct `g_loadBdaeFileName`, then hide its 'lght' nodes.
  3. Sun setup, controlled by `gUseDynamicLights`.
  4. Build a CCustomBatchMeshExt(48) and a CCustomBatchGridSceneNode
     (48x48, 2, -1); compile through `CSceneManager` vslot 22 with an
     SCustomBatchCompileCallback.
  5. `PostBatchCompilationStep`, `quantizeComponents`; rewrite
     `g_batchFileName` through `createAndWriteFile` and the mesh's vslot 13.
  - Allocation goes through an inline `operator new(size, file, line,
    hint)` that wraps `CustomAlloc`, so there is no null check.
  - The light loop uses the int-index / direct-size compare recipe.
- Remaining:
  - Retail keeps the device in r9 and the Application.cpp string offset
    in fp. It recomputes the string address for the 787/789 allocations and
    spills it to sp+20.
  - The draft swaps r9 and fp and coalesces the string address into the
    offset register. Everything that follows shifts.
