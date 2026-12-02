/* _ZN4Data9ActorGoToD0Ev
 * Data::ActorGoTo::~ActorGoTo()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51891
 * Address: 0x002f5705  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorGoTo
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51891
 * Status: analysis listing
 */

002f5704 <_ZN4Data9ActorGoToD0Ev>:
  2f5704:	b510      	push	{r4, lr}
  2f5706:	4b08      	ldr	r3, [pc, #32]	(2f5728 <_ZN4Data9ActorGoToD0Ev+0x24>)
  2f5708:	4a08      	ldr	r2, [pc, #32]	(2f572c <_ZN4Data9ActorGoToD0Ev+0x28>)
  2f570a:	1c04      	adds	r4, r0, #0
  2f570c:	447b      	add	r3, pc
  2f570e:	589a      	ldr	r2, [r3, r2]
  2f5710:	3208      	adds	r2, #8
  2f5712:	6002      	str	r2, [r0, #0]
  2f5714:	68c0      	ldr	r0, [r0, #12]
  2f5716:	2800      	cmp	r0, #0
  2f5718:	d001      	beq.n	2f571e <_ZN4Data9ActorGoToD0Ev+0x1a>
  2f571a:	f78b fe7d 	bl	281418 <_ZdaPv>
  2f571e:	1c20      	adds	r0, r4, #0
  2f5720:	f78b fe80 	bl	281424 <_ZdlPv>
  2f5724:	1c20      	adds	r0, r4, #0
  2f5726:	bd10      	pop	{r4, pc}
  2f5728:	0037e478 	.word	0x0037e478
  2f572c:	00002488 	.word	0x00002488
