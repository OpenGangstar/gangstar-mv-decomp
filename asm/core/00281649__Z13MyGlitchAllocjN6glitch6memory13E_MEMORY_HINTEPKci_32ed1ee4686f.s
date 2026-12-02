/* _Z13MyGlitchAllocjN6glitch6memory13E_MEMORY_HINTEPKci
 * MyGlitchAlloc(unsigned int, glitch::memory::E_MEMORY_HINT, char const*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62610
 * Address: 0x00281649  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:MyGlitchAlloc
 * Source file candidate: memory.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62610
 * Status: analysis listing
 */

00281648 <_Z13MyGlitchAllocjN6glitch6memory13E_MEMORY_HINTEPKci>:
  281648:	b510      	push	{r4, lr}
  28164a:	4c04      	ldr	r4, [pc, #16]	(28165c <_Z13MyGlitchAllocjN6glitch6memory13E_MEMORY_HINTEPKci+0x14>)
  28164c:	1c11      	adds	r1, r2, #0
  28164e:	1c1a      	adds	r2, r3, #0
  281650:	2300      	movs	r3, #0
  281652:	447c      	add	r4, pc
  281654:	f7ff ff64 	bl	281520 <_Z11CustomAllocjPKcii>
  281658:	bd10      	pop	{r4, pc}
  28165a:	46c0      	nop			(mov r8, r8)
  28165c:	003f2532 	.word	0x003f2532
