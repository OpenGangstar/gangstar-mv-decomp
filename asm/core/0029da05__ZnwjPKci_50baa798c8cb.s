/* _ZnwjPKci
 * operator new(unsigned int, char const*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56905
 * Address: 0x0029da05  Size: 0xa
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: C++ allocation or deallocation operator
 * Source file candidate: GameObjectManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56905
 * Status: analysis listing
 */

0029da04 <_ZnwjPKci>:
  29da04:	b510      	push	{r4, lr}
  29da06:	2301      	movs	r3, #1
  29da08:	f7e3 fd8a 	bl	281520 <_Z11CustomAllocjPKcii>
  29da0c:	bd10      	pop	{r4, pc}
