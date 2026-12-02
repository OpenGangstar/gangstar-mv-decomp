/* _Z8VoxAllocj
 * VoxAlloc(unsigned int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47094
 * Address: 0x002815dd  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:VoxAlloc
 * Source file candidate: memory.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47094
 * Status: analysis listing
 */

002815dc <_Z8VoxAllocj>:
  2815dc:	b510      	push	{r4, lr}
  2815de:	4b04      	ldr	r3, [pc, #16]	(2815f0 <_Z8VoxAllocj+0x14>)
  2815e0:	4904      	ldr	r1, [pc, #16]	(2815f4 <_Z8VoxAllocj+0x18>)
  2815e2:	4a05      	ldr	r2, [pc, #20]	(2815f8 <_Z8VoxAllocj+0x1c>)
  2815e4:	447b      	add	r3, pc
  2815e6:	1859      	adds	r1, r3, r1
  2815e8:	2300      	movs	r3, #0
  2815ea:	f7ff ff99 	bl	281520 <_Z11CustomAllocjPKcii>
  2815ee:	bd10      	pop	{r4, pc}
  2815f0:	003f25a0 	.word	0x003f25a0
  2815f4:	fff4371c 	.word	0xfff4371c
  2815f8:	0000038b 	.word	0x0000038b
