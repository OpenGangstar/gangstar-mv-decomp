/* _ZN15TouchScreenBaseD2Ev
 * TouchScreenBase::~TouchScreenBase()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50703
 * Address: 0x003672a1  Size: 0x4c
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:TouchScreenBase
 * Source file candidate: TouchScreenBase.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50703
 * Status: analysis listing
 */

003672a0 <_ZN15TouchScreenBaseD2Ev>:
  3672a0:	b570      	push	{r4, r5, r6, lr}
  3672a2:	4d0e      	ldr	r5, [pc, #56]	(3672dc <_ZN15TouchScreenBaseD2Ev+0x3c>)
  3672a4:	4b0e      	ldr	r3, [pc, #56]	(3672e0 <_ZN15TouchScreenBaseD2Ev+0x40>)
  3672a6:	1c04      	adds	r4, r0, #0
  3672a8:	447d      	add	r5, pc
  3672aa:	58eb      	ldr	r3, [r5, r3]
  3672ac:	3308      	adds	r3, #8
  3672ae:	6003      	str	r3, [r0, #0]
  3672b0:	f7ff ffc4 	bl	36723c <_ZN15TouchScreenBase5clearEv>
  3672b4:	22c8      	movs	r2, #200
  3672b6:	0052      	lsls	r2, r2, #1
  3672b8:	18a3      	adds	r3, r4, r2
  3672ba:	4a0a      	ldr	r2, [pc, #40]	(3672e4 <_ZN15TouchScreenBaseD2Ev+0x44>)
  3672bc:	1c21      	adds	r1, r4, #0
  3672be:	3930      	subs	r1, #48
  3672c0:	58aa      	ldr	r2, [r5, r2]
  3672c2:	3208      	adds	r2, #8
  3672c4:	611a      	str	r2, [r3, #16]
  3672c6:	609a      	str	r2, [r3, #8]
  3672c8:	601a      	str	r2, [r3, #0]
  3672ca:	3b38      	subs	r3, #56
  3672cc:	428b      	cmp	r3, r1
  3672ce:	d1f9      	bne.n	3672c4 <_ZN15TouchScreenBaseD2Ev+0x24>
  3672d0:	4b05      	ldr	r3, [pc, #20]	(3672e8 <_ZN15TouchScreenBaseD2Ev+0x48>)
  3672d2:	1c20      	adds	r0, r4, #0
  3672d4:	58eb      	ldr	r3, [r5, r3]
  3672d6:	3308      	adds	r3, #8
  3672d8:	6023      	str	r3, [r4, #0]
  3672da:	bd70      	pop	{r4, r5, r6, pc}
  3672dc:	0030c8dc 	.word	0x0030c8dc
  3672e0:	00002a30 	.word	0x00002a30
  3672e4:	00001940 	.word	0x00001940
  3672e8:	00001d04 	.word	0x00001d04
