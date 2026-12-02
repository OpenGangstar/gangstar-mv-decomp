/* _Z8VoxAllocjPKcS0_i
 * VoxAlloc(unsigned int, char const*, char const*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61668
 * Address: 0x0028160d  Size: 0xc
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:VoxAlloc
 * Source file candidate: memory.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61668
 * Status: analysis listing
 */

0028160c <_Z8VoxAllocjPKcS0_i>:
  28160c:	b510      	push	{r4, lr}
  28160e:	1c1a      	adds	r2, r3, #0
  281610:	2300      	movs	r3, #0
  281612:	f7ff ff85 	bl	281520 <_Z11CustomAllocjPKcii>
  281616:	bd10      	pop	{r4, pc}
