/* _ZnwjiiPKci
 * operator new(unsigned int, int, int, char const*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52283
 * Address: 0x00281699  Size: 0x10
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: C++ allocation or deallocation operator
 * Source file candidate: memory.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52283
 * Status: analysis listing
 */

00281698 <_ZnwjiiPKci>:
  281698:	b510      	push	{r4, lr}
  28169a:	b082      	sub	sp, #8
  28169c:	9c04      	ldr	r4, [sp, #16]
  28169e:	9400      	str	r4, [sp, #0]
  2816a0:	f7ff ffec 	bl	28167c <_Z11GlitchAllocjN6glitch6memory13E_MEMORY_HINTEiPKci>
  2816a4:	b002      	add	sp, #8
  2816a6:	bd10      	pop	{r4, pc}
