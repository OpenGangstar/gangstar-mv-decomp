# CStreamTextureManager::Update(int) (0x2e1970, 488 B) - nonmatching

Source: `CStreamTextureManagerUpdate.cpp`, a copy of the TU source with the
function added. Flags: those of unit `tu-c-stream-texture-manager`. Ours is
484 B. Calls, literals and nearly all instructions agree. What differs:

- retail puts the `memmove` of the last erase out of line at the end of the
  function (the 4 bytes), ours keeps it inline;
- the loop over `m_textures` compares `cmp r5, r3` in retail and `cmp r3, r5`
  here, although the first loop agrees;
- the high registers of three address temporaries are permuted (retail sb,
  r8, sl; ours r8, sl, sb).

The double `--i` on erase is in retail.

Attempts (4): streamed branch first; start branch first with `--i` before the
end test (fixes the block order); `if (m_current && ...)` instead of a
`continue` (fixes the last branch); a shared index with the size on the left
(no change).
