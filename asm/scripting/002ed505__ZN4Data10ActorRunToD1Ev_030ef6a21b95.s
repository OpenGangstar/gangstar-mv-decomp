/* _ZN4Data10ActorRunToD1Ev
 * Data::ActorRunTo::~ActorRunTo()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68714
 * Address: 0x002ed505  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorRunTo
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68714
 * Status: analysis listing
 */

002ed504 <_ZN4Data10ActorRunToD1Ev>:
  2ed504:	b510      	push	{r4, lr}
  2ed506:	4b09      	ldr	r3, [pc, #36]	(2ed52c <_ZN4Data10ActorRunToD1Ev+0x28>)
  2ed508:	4a09      	ldr	r2, [pc, #36]	(2ed530 <_ZN4Data10ActorRunToD1Ev+0x2c>)
  2ed50a:	1c04      	adds	r4, r0, #0
  2ed50c:	447b      	add	r3, pc
  2ed50e:	589a      	ldr	r2, [r3, r2]
  2ed510:	3208      	adds	r2, #8
  2ed512:	6002      	str	r2, [r0, #0]
  2ed514:	68c0      	ldr	r0, [r0, #12]
  2ed516:	2800      	cmp	r0, #0
  2ed518:	d001      	beq.n	2ed51e <_ZN4Data10ActorRunToD1Ev+0x1a>
  2ed51a:	f793 ff7d 	bl	281418 <_ZdaPv>
  2ed51e:	6960      	ldr	r0, [r4, #20]
  2ed520:	2800      	cmp	r0, #0
  2ed522:	d001      	beq.n	2ed528 <_ZN4Data10ActorRunToD1Ev+0x24>
  2ed524:	f793 ff78 	bl	281418 <_ZdaPv>
  2ed528:	1c20      	adds	r0, r4, #0
  2ed52a:	bd10      	pop	{r4, pc}
  2ed52c:	00386678 	.word	0x00386678
  2ed530:	0000292c 	.word	0x0000292c
