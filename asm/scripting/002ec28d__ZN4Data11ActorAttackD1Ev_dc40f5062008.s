/* _ZN4Data11ActorAttackD1Ev
 * Data::ActorAttack::~ActorAttack()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63385
 * Address: 0x002ec28d  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorAttack
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63385
 * Status: analysis listing
 */

002ec28c <_ZN4Data11ActorAttackD1Ev>:
  2ec28c:	b510      	push	{r4, lr}
  2ec28e:	4b09      	ldr	r3, [pc, #36]	(2ec2b4 <_ZN4Data11ActorAttackD1Ev+0x28>)
  2ec290:	4a09      	ldr	r2, [pc, #36]	(2ec2b8 <_ZN4Data11ActorAttackD1Ev+0x2c>)
  2ec292:	1c04      	adds	r4, r0, #0
  2ec294:	447b      	add	r3, pc
  2ec296:	589a      	ldr	r2, [r3, r2]
  2ec298:	3208      	adds	r2, #8
  2ec29a:	6002      	str	r2, [r0, #0]
  2ec29c:	6900      	ldr	r0, [r0, #16]
  2ec29e:	2800      	cmp	r0, #0
  2ec2a0:	d001      	beq.n	2ec2a6 <_ZN4Data11ActorAttackD1Ev+0x1a>
  2ec2a2:	f795 f8b9 	bl	281418 <_ZdaPv>
  2ec2a6:	69a0      	ldr	r0, [r4, #24]
  2ec2a8:	2800      	cmp	r0, #0
  2ec2aa:	d001      	beq.n	2ec2b0 <_ZN4Data11ActorAttackD1Ev+0x24>
  2ec2ac:	f795 f8b4 	bl	281418 <_ZdaPv>
  2ec2b0:	1c20      	adds	r0, r4, #0
  2ec2b2:	bd10      	pop	{r4, pc}
  2ec2b4:	003878f0 	.word	0x003878f0
  2ec2b8:	00003114 	.word	0x00003114
