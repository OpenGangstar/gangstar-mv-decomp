/* _ZdaPv
 * operator delete[](void*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51052
 * Address: 0x00281419  Size: 0xa
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: C++ allocation or deallocation operator
 * Source file candidate: memory.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51052
 * Status: analysis listing
 */

00281418 <_ZdaPv>:
  281418:	b510      	push	{r4, lr}
  28141a:	2100      	movs	r1, #0
  28141c:	f7ff ffcc 	bl	2813b8 <_Z10CustomFreePvi>
  281420:	bd10      	pop	{r4, pc}
