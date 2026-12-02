/* _ZN13ScriptCommandIN4Data13ActorMeleeHitEED0Ev
 * ScriptCommand<Data::ActorMeleeHit>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48409
 * Address: 0x002f7029  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48409
 * Status: analysis listing
 */

002f7028 <_ZN13ScriptCommandIN4Data13ActorMeleeHitEED0Ev>:
  2f7028:	b510      	push	{r4, lr}
  2f702a:	4b0a      	ldr	r3, [pc, #40]	(2f7054 <_ZN13ScriptCommandIN4Data13ActorMeleeHitEED0Ev+0x2c>)
  2f702c:	4a0a      	ldr	r2, [pc, #40]	(2f7058 <_ZN13ScriptCommandIN4Data13ActorMeleeHitEED0Ev+0x30>)
  2f702e:	1c04      	adds	r4, r0, #0
  2f7030:	447b      	add	r3, pc
  2f7032:	589a      	ldr	r2, [r3, r2]
  2f7034:	3208      	adds	r2, #8
  2f7036:	6002      	str	r2, [r0, #0]
  2f7038:	4a08      	ldr	r2, [pc, #32]	(2f705c <_ZN13ScriptCommandIN4Data13ActorMeleeHitEED0Ev+0x34>)
  2f703a:	589a      	ldr	r2, [r3, r2]
  2f703c:	3208      	adds	r2, #8
  2f703e:	6082      	str	r2, [r0, #8]
  2f7040:	6940      	ldr	r0, [r0, #20]
  2f7042:	2800      	cmp	r0, #0
  2f7044:	d001      	beq.n	2f704a <_ZN13ScriptCommandIN4Data13ActorMeleeHitEED0Ev+0x22>
  2f7046:	f78a f9e7 	bl	281418 <_ZdaPv>
  2f704a:	1c20      	adds	r0, r4, #0
  2f704c:	f78a f9ea 	bl	281424 <_ZdlPv>
  2f7050:	1c20      	adds	r0, r4, #0
  2f7052:	bd10      	pop	{r4, pc}
  2f7054:	0037cb54 	.word	0x0037cb54
  2f7058:	00000fd8 	.word	0x00000fd8
  2f705c:	00003464 	.word	0x00003464
