/* _Znwj
 * operator new(unsigned int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62723
 * Address: 0x00281725  Size: 0x8
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: C++ allocation or deallocation operator
 * Source file candidate: memory.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62723
 * Status: analysis listing
 */

00281724 <_Znwj>:
  281724:	b510      	push	{r4, lr}
  281726:	f7ff ffbf 	bl	2816a8 <_Z11CustomAllocj>
  28172a:	bd10      	pop	{r4, pc}
