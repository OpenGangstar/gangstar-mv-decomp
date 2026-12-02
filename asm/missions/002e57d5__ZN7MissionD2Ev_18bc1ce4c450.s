/* _ZN7MissionD2Ev
 * Mission::~Mission()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53629
 * Address: 0x002e57d5  Size: 0x74
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:Mission
 * Source file candidate: Mission.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53629
 * Status: analysis listing
 */

002e57d4 <_ZN7MissionD2Ev>:
  2e57d4:	b5f0      	push	{r4, r5, r6, r7, lr}
  2e57d6:	4647      	mov	r7, r8
  2e57d8:	b480      	push	{r7}
  2e57da:	4b19      	ldr	r3, [pc, #100]	(2e5840 <_ZN7MissionD2Ev+0x6c>)
  2e57dc:	4a19      	ldr	r2, [pc, #100]	(2e5844 <_ZN7MissionD2Ev+0x70>)
  2e57de:	1c05      	adds	r5, r0, #0
  2e57e0:	447b      	add	r3, pc
  2e57e2:	589a      	ldr	r2, [r3, r2]
  2e57e4:	3208      	adds	r2, #8
  2e57e6:	6002      	str	r2, [r0, #0]
  2e57e8:	f7ff fa9a 	bl	2e4d20 <_ZN7Mission15clearConditionsEv>
  2e57ec:	6d28      	ldr	r0, [r5, #80]
  2e57ee:	2800      	cmp	r0, #0
  2e57f0:	d01e      	beq.n	2e5830 <_ZN7MissionD2Ev+0x5c>
  2e57f2:	6d6b      	ldr	r3, [r5, #84]
  2e57f4:	2b00      	cmp	r3, #0
  2e57f6:	dd17      	ble.n	2e5828 <_ZN7MissionD2Ev+0x54>
  2e57f8:	2400      	movs	r4, #0
  2e57fa:	46a0      	mov	r8, r4
  2e57fc:	e000      	b.n	2e5800 <_ZN7MissionD2Ev+0x2c>
  2e57fe:	6d28      	ldr	r0, [r5, #80]
  2e5800:	00a7      	lsls	r7, r4, #2
  2e5802:	59c6      	ldr	r6, [r0, r7]
  2e5804:	68f0      	ldr	r0, [r6, #12]
  2e5806:	2800      	cmp	r0, #0
  2e5808:	d001      	beq.n	2e580e <_ZN7MissionD2Ev+0x3a>
  2e580a:	f79b fe05 	bl	281418 <_ZdaPv>
  2e580e:	4643      	mov	r3, r8
  2e5810:	60f3      	str	r3, [r6, #12]
  2e5812:	6d2b      	ldr	r3, [r5, #80]
  2e5814:	3401      	adds	r4, #1
  2e5816:	59d8      	ldr	r0, [r3, r7]
  2e5818:	f79b fe04 	bl	281424 <_ZdlPv>
  2e581c:	6d6b      	ldr	r3, [r5, #84]
  2e581e:	42a3      	cmp	r3, r4
  2e5820:	dced      	bgt.n	2e57fe <_ZN7MissionD2Ev+0x2a>
  2e5822:	6d28      	ldr	r0, [r5, #80]
  2e5824:	2800      	cmp	r0, #0
  2e5826:	d001      	beq.n	2e582c <_ZN7MissionD2Ev+0x58>
  2e5828:	f79b fdf6 	bl	281418 <_ZdaPv>
  2e582c:	2300      	movs	r3, #0
  2e582e:	652b      	str	r3, [r5, #80]
  2e5830:	1c28      	adds	r0, r5, #0
  2e5832:	3024      	adds	r0, #36
  2e5834:	f07d fc40 	bl	3630b8 <_ZN10AnimObjectD1Ev>
  2e5838:	1c28      	adds	r0, r5, #0
  2e583a:	bc04      	pop	{r2}
  2e583c:	4690      	mov	r8, r2
  2e583e:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2e5840:	0038e3a4 	.word	0x0038e3a4
  2e5844:	00002308 	.word	0x00002308
