/* _ZN33MissionConditionPhotographQuicklyD2Ev
 * MissionConditionPhotographQuickly::~MissionConditionPhotographQuickly()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62132
 * Address: 0x002e60e1  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:MissionConditionPhotographQuickly
 * Source file candidate: MissionConditionPhotographQuickly.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62132
 * Status: analysis listing
 */

002e60e0 <_ZN33MissionConditionPhotographQuicklyD2Ev>:
  2e60e0:	b570      	push	{r4, r5, r6, lr}
  2e60e2:	4c0a      	ldr	r4, [pc, #40]	(2e610c <_ZN33MissionConditionPhotographQuicklyD2Ev+0x2c>)
  2e60e4:	4b0a      	ldr	r3, [pc, #40]	(2e6110 <_ZN33MissionConditionPhotographQuicklyD2Ev+0x30>)
  2e60e6:	1c05      	adds	r5, r0, #0
  2e60e8:	447c      	add	r4, pc
  2e60ea:	58e3      	ldr	r3, [r4, r3]
  2e60ec:	3308      	adds	r3, #8
  2e60ee:	6003      	str	r3, [r0, #0]
  2e60f0:	f06f fef4 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  2e60f4:	2110      	movs	r1, #16
  2e60f6:	2200      	movs	r2, #0
  2e60f8:	2300      	movs	r3, #0
  2e60fa:	f06e fe85 	bl	354e08 <_ZN11MenuManager7setTextENS_5eTextEPKcPi>
  2e60fe:	4b05      	ldr	r3, [pc, #20]	(2e6114 <_ZN33MissionConditionPhotographQuicklyD2Ev+0x34>)
  2e6100:	1c28      	adds	r0, r5, #0
  2e6102:	58e3      	ldr	r3, [r4, r3]
  2e6104:	3308      	adds	r3, #8
  2e6106:	602b      	str	r3, [r5, #0]
  2e6108:	bd70      	pop	{r4, r5, r6, pc}
  2e610a:	46c0      	nop			(mov r8, r8)
  2e610c:	0038da9c 	.word	0x0038da9c
  2e6110:	000029b4 	.word	0x000029b4
  2e6114:	00001f1c 	.word	0x00001f1c
