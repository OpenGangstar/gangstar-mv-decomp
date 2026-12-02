/* _ZN33MissionConditionPhotographQuicklyD1Ev
 * MissionConditionPhotographQuickly::~MissionConditionPhotographQuickly()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66908
 * Address: 0x002e60a9  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:MissionConditionPhotographQuickly
 * Source file candidate: MissionConditionPhotographQuickly.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66908
 * Status: analysis listing
 */

002e60a8 <_ZN33MissionConditionPhotographQuicklyD1Ev>:
  2e60a8:	b570      	push	{r4, r5, r6, lr}
  2e60aa:	4c0a      	ldr	r4, [pc, #40]	(2e60d4 <_ZN33MissionConditionPhotographQuicklyD1Ev+0x2c>)
  2e60ac:	4b0a      	ldr	r3, [pc, #40]	(2e60d8 <_ZN33MissionConditionPhotographQuicklyD1Ev+0x30>)
  2e60ae:	1c05      	adds	r5, r0, #0
  2e60b0:	447c      	add	r4, pc
  2e60b2:	58e3      	ldr	r3, [r4, r3]
  2e60b4:	3308      	adds	r3, #8
  2e60b6:	6003      	str	r3, [r0, #0]
  2e60b8:	f06f ff10 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  2e60bc:	2110      	movs	r1, #16
  2e60be:	2200      	movs	r2, #0
  2e60c0:	2300      	movs	r3, #0
  2e60c2:	f06e fea1 	bl	354e08 <_ZN11MenuManager7setTextENS_5eTextEPKcPi>
  2e60c6:	4b05      	ldr	r3, [pc, #20]	(2e60dc <_ZN33MissionConditionPhotographQuicklyD1Ev+0x34>)
  2e60c8:	1c28      	adds	r0, r5, #0
  2e60ca:	58e3      	ldr	r3, [r4, r3]
  2e60cc:	3308      	adds	r3, #8
  2e60ce:	602b      	str	r3, [r5, #0]
  2e60d0:	bd70      	pop	{r4, r5, r6, pc}
  2e60d2:	46c0      	nop			(mov r8, r8)
  2e60d4:	0038dad4 	.word	0x0038dad4
  2e60d8:	000029b4 	.word	0x000029b4
  2e60dc:	00001f1c 	.word	0x00001f1c
