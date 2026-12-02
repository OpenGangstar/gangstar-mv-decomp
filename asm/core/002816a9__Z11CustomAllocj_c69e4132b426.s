/* _Z11CustomAllocj
 * CustomAlloc(unsigned int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54172
 * Address: 0x002816a9  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:CustomAlloc
 * Source file candidate: memory.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54172
 * Status: analysis listing
 */

002816a8 <_Z11CustomAllocj>:
  2816a8:	b510      	push	{r4, lr}
  2816aa:	4b04      	ldr	r3, [pc, #16]	(2816bc <_Z11CustomAllocj+0x14>)
  2816ac:	4904      	ldr	r1, [pc, #16]	(2816c0 <_Z11CustomAllocj+0x18>)
  2816ae:	4a05      	ldr	r2, [pc, #20]	(2816c4 <_Z11CustomAllocj+0x1c>)
  2816b0:	447b      	add	r3, pc
  2816b2:	1859      	adds	r1, r3, r1
  2816b4:	2300      	movs	r3, #0
  2816b6:	f7ff ff33 	bl	281520 <_Z11CustomAllocjPKcii>
  2816ba:	bd10      	pop	{r4, pc}
  2816bc:	003f24d4 	.word	0x003f24d4
  2816c0:	fff43768 	.word	0xfff43768
  2816c4:	00000286 	.word	0x00000286
