/* _Znaj
 * operator new[](unsigned int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51093
 * Address: 0x002816c9  Size: 0x8
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: C++ allocation or deallocation operator
 * Source file candidate: memory.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51093
 * Status: analysis listing
 */

002816c8 <_Znaj>:
  2816c8:	b510      	push	{r4, lr}
  2816ca:	f7ff ffed 	bl	2816a8 <_Z11CustomAllocj>
  2816ce:	bd10      	pop	{r4, pc}
