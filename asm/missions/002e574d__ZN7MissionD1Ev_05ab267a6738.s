/* _ZN7MissionD1Ev
 * Mission::~Mission()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59052
 * Address: 0x002e574d  Size: 0x74
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:Mission
 * Source file candidate: Mission.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59052
 * Status: analysis listing
 */

002e574c <_ZN7MissionD1Ev>:
  2e574c:	b5f0      	push	{r4, r5, r6, r7, lr}
  2e574e:	4647      	mov	r7, r8
  2e5750:	b480      	push	{r7}
  2e5752:	4b19      	ldr	r3, [pc, #100]	(2e57b8 <_ZN7MissionD1Ev+0x6c>)
  2e5754:	4a19      	ldr	r2, [pc, #100]	(2e57bc <_ZN7MissionD1Ev+0x70>)
  2e5756:	1c05      	adds	r5, r0, #0
  2e5758:	447b      	add	r3, pc
  2e575a:	589a      	ldr	r2, [r3, r2]
  2e575c:	3208      	adds	r2, #8
  2e575e:	6002      	str	r2, [r0, #0]
  2e5760:	f7ff fade 	bl	2e4d20 <_ZN7Mission15clearConditionsEv>
  2e5764:	6d28      	ldr	r0, [r5, #80]
  2e5766:	2800      	cmp	r0, #0
  2e5768:	d01e      	beq.n	2e57a8 <_ZN7MissionD1Ev+0x5c>
  2e576a:	6d6b      	ldr	r3, [r5, #84]
  2e576c:	2b00      	cmp	r3, #0
  2e576e:	dd17      	ble.n	2e57a0 <_ZN7MissionD1Ev+0x54>
  2e5770:	2400      	movs	r4, #0
  2e5772:	46a0      	mov	r8, r4
  2e5774:	e000      	b.n	2e5778 <_ZN7MissionD1Ev+0x2c>
  2e5776:	6d28      	ldr	r0, [r5, #80]
  2e5778:	00a7      	lsls	r7, r4, #2
  2e577a:	59c6      	ldr	r6, [r0, r7]
  2e577c:	68f0      	ldr	r0, [r6, #12]
  2e577e:	2800      	cmp	r0, #0
  2e5780:	d001      	beq.n	2e5786 <_ZN7MissionD1Ev+0x3a>
  2e5782:	f79b fe49 	bl	281418 <_ZdaPv>
  2e5786:	4643      	mov	r3, r8
  2e5788:	60f3      	str	r3, [r6, #12]
  2e578a:	6d2b      	ldr	r3, [r5, #80]
  2e578c:	3401      	adds	r4, #1
  2e578e:	59d8      	ldr	r0, [r3, r7]
  2e5790:	f79b fe48 	bl	281424 <_ZdlPv>
  2e5794:	6d6b      	ldr	r3, [r5, #84]
  2e5796:	42a3      	cmp	r3, r4
  2e5798:	dced      	bgt.n	2e5776 <_ZN7MissionD1Ev+0x2a>
  2e579a:	6d28      	ldr	r0, [r5, #80]
  2e579c:	2800      	cmp	r0, #0
  2e579e:	d001      	beq.n	2e57a4 <_ZN7MissionD1Ev+0x58>
  2e57a0:	f79b fe3a 	bl	281418 <_ZdaPv>
  2e57a4:	2300      	movs	r3, #0
  2e57a6:	652b      	str	r3, [r5, #80]
  2e57a8:	1c28      	adds	r0, r5, #0
  2e57aa:	3024      	adds	r0, #36
  2e57ac:	f07d fc84 	bl	3630b8 <_ZN10AnimObjectD1Ev>
  2e57b0:	1c28      	adds	r0, r5, #0
  2e57b2:	bc04      	pop	{r2}
  2e57b4:	4690      	mov	r8, r2
  2e57b6:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2e57b8:	0038e42c 	.word	0x0038e42c
  2e57bc:	00002308 	.word	0x00002308
