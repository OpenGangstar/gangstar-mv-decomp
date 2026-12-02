/* _Z9GetTimeDTdd
 * GetTimeDT(double, double)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 72398
 * Address: 0x005485f9  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:GetTimeDT
 * Source file candidate: vox.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 72398
 * Status: analysis listing
 */

005485f8 <_Z9GetTimeDTdd>:
  5485f8:	b570      	push	{r4, r5, r6, lr}
  5485fa:	1c04      	adds	r4, r0, #0
  5485fc:	1c0d      	adds	r5, r1, #0
  5485fe:	1c10      	adds	r0, r2, #0
  548600:	1c19      	adds	r1, r3, #0
  548602:	1c22      	adds	r2, r4, #0
  548604:	1c2b      	adds	r3, r5, #0
  548606:	f536 ea08 	blx	27ea18 <_stack+0x1fea18>
  54860a:	4b08      	ldr	r3, [pc, #32]	(54862c <_Z9GetTimeDTdd+0x34>)
  54860c:	4a06      	ldr	r2, [pc, #24]	(548628 <_Z9GetTimeDTdd+0x30>)
  54860e:	1c04      	adds	r4, r0, #0
  548610:	1c0d      	adds	r5, r1, #0
  548612:	f536 eaf8 	blx	27ec04 <_stack+0x1fec04>
  548616:	2800      	cmp	r0, #0
  548618:	d001      	beq.n	54861e <_Z9GetTimeDTdd+0x26>
  54861a:	4d04      	ldr	r5, [pc, #16]	(54862c <_Z9GetTimeDTdd+0x34>)
  54861c:	4c02      	ldr	r4, [pc, #8]	(548628 <_Z9GetTimeDTdd+0x30>)
  54861e:	1c29      	adds	r1, r5, #0
  548620:	1c20      	adds	r0, r4, #0
  548622:	bd70      	pop	{r4, r5, r6, pc}
  548624:	46c0      	nop			(mov r8, r8)
  548626:	46c0      	nop			(mov r8, r8)
  548628:	00000000 	.word	0x00000000
  54862c:	00000000 	.word	0x00000000
