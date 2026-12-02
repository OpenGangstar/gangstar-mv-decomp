/* _Z8VoxAllocjN3vox10VoxMemHintEPKcS2_i
 * VoxAlloc(unsigned int, vox::VoxMemHint, char const*, char const*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46304
 * Address: 0x002815fd  Size: 0xe
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:VoxAlloc
 * Source file candidate: memory.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46304
 * Status: analysis listing
 */

002815fc <_Z8VoxAllocjN3vox10VoxMemHintEPKcS2_i>:
  2815fc:	b510      	push	{r4, lr}
  2815fe:	1c11      	adds	r1, r2, #0
  281600:	2300      	movs	r3, #0
  281602:	9a02      	ldr	r2, [sp, #8]
  281604:	f7ff ff8c 	bl	281520 <_Z11CustomAllocjPKcii>
  281608:	bd10      	pop	{r4, pc}
