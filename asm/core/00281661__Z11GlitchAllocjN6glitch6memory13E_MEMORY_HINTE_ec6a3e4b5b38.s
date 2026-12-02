/* _Z11GlitchAllocjN6glitch6memory13E_MEMORY_HINTE
 * GlitchAlloc(unsigned int, glitch::memory::E_MEMORY_HINT)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59566
 * Address: 0x00281661  Size: 0x1c
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:GlitchAlloc
 * Source file candidate: memory.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59566
 * Status: analysis listing
 */

00281660 <_Z11GlitchAllocjN6glitch6memory13E_MEMORY_HINTE>:
  281660:	b510      	push	{r4, lr}
  281662:	4b04      	ldr	r3, [pc, #16]	(281674 <_Z11GlitchAllocjN6glitch6memory13E_MEMORY_HINTE+0x14>)
  281664:	4a04      	ldr	r2, [pc, #16]	(281678 <_Z11GlitchAllocjN6glitch6memory13E_MEMORY_HINTE+0x18>)
  281666:	447b      	add	r3, pc
  281668:	189a      	adds	r2, r3, r2
  28166a:	2300      	movs	r3, #0
  28166c:	f7ff ffec 	bl	281648 <_Z13MyGlitchAllocjN6glitch6memory13E_MEMORY_HINTEPKci>
  281670:	bd10      	pop	{r4, pc}
  281672:	46c0      	nop			(mov r8, r8)
  281674:	003f251e 	.word	0x003f251e
  281678:	fff43750 	.word	0xfff43750
