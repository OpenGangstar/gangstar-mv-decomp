/* _ZN4Data11ActorAttackD2Ev
 * Data::ActorAttack::~ActorAttack()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68099
 * Address: 0x002ec1e5  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorAttack
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68099
 * Status: analysis listing
 */

002ec1e4 <_ZN4Data11ActorAttackD2Ev>:
  2ec1e4:	b510      	push	{r4, lr}
  2ec1e6:	4b09      	ldr	r3, [pc, #36]	(2ec20c <_ZN4Data11ActorAttackD2Ev+0x28>)
  2ec1e8:	4a09      	ldr	r2, [pc, #36]	(2ec210 <_ZN4Data11ActorAttackD2Ev+0x2c>)
  2ec1ea:	1c04      	adds	r4, r0, #0
  2ec1ec:	447b      	add	r3, pc
  2ec1ee:	589a      	ldr	r2, [r3, r2]
  2ec1f0:	3208      	adds	r2, #8
  2ec1f2:	6002      	str	r2, [r0, #0]
  2ec1f4:	6900      	ldr	r0, [r0, #16]
  2ec1f6:	2800      	cmp	r0, #0
  2ec1f8:	d001      	beq.n	2ec1fe <_ZN4Data11ActorAttackD2Ev+0x1a>
  2ec1fa:	f795 f90d 	bl	281418 <_ZdaPv>
  2ec1fe:	69a0      	ldr	r0, [r4, #24]
  2ec200:	2800      	cmp	r0, #0
  2ec202:	d001      	beq.n	2ec208 <_ZN4Data11ActorAttackD2Ev+0x24>
  2ec204:	f795 f908 	bl	281418 <_ZdaPv>
  2ec208:	1c20      	adds	r0, r4, #0
  2ec20a:	bd10      	pop	{r4, pc}
  2ec20c:	00387998 	.word	0x00387998
  2ec210:	00003114 	.word	0x00003114
