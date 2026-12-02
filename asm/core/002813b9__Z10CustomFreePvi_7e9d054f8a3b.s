/* _Z10CustomFreePvi
 * CustomFree(void*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53957
 * Address: 0x002813b9  Size: 0x60
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:CustomFree
 * Source file candidate: memory.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53957
 * Status: analysis listing
 */

002813b8 <_Z10CustomFreePvi>:
  2813b8:	b570      	push	{r4, r5, r6, lr}
  2813ba:	4b13      	ldr	r3, [pc, #76]	(281408 <_Z10CustomFreePvi+0x50>)
  2813bc:	447b      	add	r3, pc
  2813be:	1e04      	subs	r4, r0, #0
  2813c0:	d007      	beq.n	2813d2 <_Z10CustomFreePvi+0x1a>
  2813c2:	4a12      	ldr	r2, [pc, #72]	(28140c <_Z10CustomFreePvi+0x54>)
  2813c4:	589a      	ldr	r2, [r3, r2]
  2813c6:	6810      	ldr	r0, [r2, #0]
  2813c8:	2800      	cmp	r0, #0
  2813ca:	d003      	beq.n	2813d4 <_Z10CustomFreePvi+0x1c>
  2813cc:	1c21      	adds	r1, r4, #0
  2813ce:	f000 f84f 	bl	281470 <_ZN8MemBlock4FreeEPv>
  2813d2:	bd70      	pop	{r4, r5, r6, pc}
  2813d4:	4a0e      	ldr	r2, [pc, #56]	(281410 <_Z10CustomFreePvi+0x58>)
  2813d6:	589a      	ldr	r2, [r3, r2]
  2813d8:	6810      	ldr	r0, [r2, #0]
  2813da:	2800      	cmp	r0, #0
  2813dc:	d00d      	beq.n	2813fa <_Z10CustomFreePvi+0x42>
  2813de:	4a0d      	ldr	r2, [pc, #52]	(281414 <_Z10CustomFreePvi+0x5c>)
  2813e0:	589b      	ldr	r3, [r3, r2]
  2813e2:	2200      	movs	r2, #0
  2813e4:	6819      	ldr	r1, [r3, #0]
  2813e6:	428c      	cmp	r4, r1
  2813e8:	d303      	bcc.n	2813f2 <_Z10CustomFreePvi+0x3a>
  2813ea:	685d      	ldr	r5, [r3, #4]
  2813ec:	1949      	adds	r1, r1, r5
  2813ee:	428c      	cmp	r4, r1
  2813f0:	d3ef      	bcc.n	2813d2 <_Z10CustomFreePvi+0x1a>
  2813f2:	3201      	adds	r2, #1
  2813f4:	3314      	adds	r3, #20
  2813f6:	4282      	cmp	r2, r0
  2813f8:	d3f4      	bcc.n	2813e4 <_Z10CustomFreePvi+0x2c>
  2813fa:	f7ff ff2f 	bl	28125c <_Z9GetMemMgrv>
  2813fe:	1c21      	adds	r1, r4, #0
  281400:	f7ff fe06 	bl	281010 <_ZN6MemMgr4FreeEPv>
  281404:	e7e5      	b.n	2813d2 <_Z10CustomFreePvi+0x1a>
  281406:	46c0      	nop			(mov r8, r8)
  281408:	003f27c8 	.word	0x003f27c8
  28140c:	00000540 	.word	0x00000540
  281410:	000034c4 	.word	0x000034c4
  281414:	000018a4 	.word	0x000018a4
