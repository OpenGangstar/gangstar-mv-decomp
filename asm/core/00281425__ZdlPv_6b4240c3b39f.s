/* _ZdlPv
 * operator delete(void*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54215
 * Address: 0x00281425  Size: 0xa
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: C++ allocation or deallocation operator
 * Source file candidate: memory.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54215
 * Status: analysis listing
 */

00281424 <_ZdlPv>:
  281424:	b510      	push	{r4, lr}
  281426:	2100      	movs	r1, #0
  281428:	f7ff ffc6 	bl	2813b8 <_Z10CustomFreePvi>
  28142c:	bd10      	pop	{r4, pc}
