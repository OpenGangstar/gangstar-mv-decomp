/* _Z13GlitchReallocPvjN6glitch6memory13E_MEMORY_HINTEiPKci
 * GlitchRealloc(void*, unsigned int, glitch::memory::E_MEMORY_HINT, int, char const*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56749
 * Address: 0x002814c5  Size: 0xc
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:GlitchRealloc
 * Source file candidate: memory.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56749
 * Status: analysis listing
 */

002814c4 <_Z13GlitchReallocPvjN6glitch6memory13E_MEMORY_HINTEiPKci>:
  2814c4:	b510      	push	{r4, lr}
  2814c6:	9a02      	ldr	r2, [sp, #8]
  2814c8:	9b03      	ldr	r3, [sp, #12]
  2814ca:	f7ff ffeb 	bl	2814a4 <_Z13CustomReallocPvjPKci>
  2814ce:	bd10      	pop	{r4, pc}
