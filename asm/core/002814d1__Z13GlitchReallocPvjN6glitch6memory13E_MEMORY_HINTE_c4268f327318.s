/* _Z13GlitchReallocPvjN6glitch6memory13E_MEMORY_HINTE
 * GlitchRealloc(void*, unsigned int, glitch::memory::E_MEMORY_HINT)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51535
 * Address: 0x002814d1  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:GlitchRealloc
 * Source file candidate: memory.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51535
 * Status: analysis listing
 */

002814d0 <_Z13GlitchReallocPvjN6glitch6memory13E_MEMORY_HINTE>:
  2814d0:	b510      	push	{r4, lr}
  2814d2:	4b07      	ldr	r3, [pc, #28]	(2814f0 <_Z13GlitchReallocPvjN6glitch6memory13E_MEMORY_HINTE+0x20>)
  2814d4:	4c07      	ldr	r4, [pc, #28]	(2814f4 <_Z13GlitchReallocPvjN6glitch6memory13E_MEMORY_HINTE+0x24>)
  2814d6:	b082      	sub	sp, #8
  2814d8:	447b      	add	r3, pc
  2814da:	191b      	adds	r3, r3, r4
  2814dc:	9300      	str	r3, [sp, #0]
  2814de:	23d2      	movs	r3, #210
  2814e0:	009b      	lsls	r3, r3, #2
  2814e2:	9301      	str	r3, [sp, #4]
  2814e4:	2300      	movs	r3, #0
  2814e6:	f7ff ffed 	bl	2814c4 <_Z13GlitchReallocPvjN6glitch6memory13E_MEMORY_HINTEiPKci>
  2814ea:	b002      	add	sp, #8
  2814ec:	bd10      	pop	{r4, pc}
  2814ee:	46c0      	nop			(mov r8, r8)
  2814f0:	003f26ac 	.word	0x003f26ac
  2814f4:	fff4371c 	.word	0xfff4371c
