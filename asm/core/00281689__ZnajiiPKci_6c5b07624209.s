/* _ZnajiiPKci
 * operator new[](unsigned int, int, int, char const*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47698
 * Address: 0x00281689  Size: 0x10
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: C++ allocation or deallocation operator
 * Source file candidate: memory.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47698
 * Status: analysis listing
 */

00281688 <_ZnajiiPKci>:
  281688:	b510      	push	{r4, lr}
  28168a:	b082      	sub	sp, #8
  28168c:	9c04      	ldr	r4, [sp, #16]
  28168e:	9400      	str	r4, [sp, #0]
  281690:	f7ff fff4 	bl	28167c <_Z11GlitchAllocjN6glitch6memory13E_MEMORY_HINTEiPKci>
  281694:	b002      	add	sp, #8
  281696:	bd10      	pop	{r4, pc}
