/* _Z11GlitchAllocjN6glitch6memory13E_MEMORY_HINTEiPKci
 * GlitchAlloc(unsigned int, glitch::memory::E_MEMORY_HINT, int, char const*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55634
 * Address: 0x0028167d  Size: 0xc
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:GlitchAlloc
 * Source file candidate: memory.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55634
 * Status: analysis listing
 */

0028167c <_Z11GlitchAllocjN6glitch6memory13E_MEMORY_HINTEiPKci>:
  28167c:	b510      	push	{r4, lr}
  28167e:	1c1a      	adds	r2, r3, #0
  281680:	9b02      	ldr	r3, [sp, #8]
  281682:	f7ff ffe1 	bl	281648 <_Z13MyGlitchAllocjN6glitch6memory13E_MEMORY_HINTEPKci>
  281686:	bd10      	pop	{r4, pc}
