/* _ZN13ScriptCommandIN4Data15ActorLeaveCoverEED0Ev
 * ScriptCommand<Data::ActorLeaveCover>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70553
 * Address: 0x002f7f01  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70553
 * Status: analysis listing
 */

002f7f00 <_ZN13ScriptCommandIN4Data15ActorLeaveCoverEED0Ev>:
  2f7f00:	b510      	push	{r4, lr}
  2f7f02:	4b0a      	ldr	r3, [pc, #40]	(2f7f2c <_ZN13ScriptCommandIN4Data15ActorLeaveCoverEED0Ev+0x2c>)
  2f7f04:	4a0a      	ldr	r2, [pc, #40]	(2f7f30 <_ZN13ScriptCommandIN4Data15ActorLeaveCoverEED0Ev+0x30>)
  2f7f06:	1c04      	adds	r4, r0, #0
  2f7f08:	447b      	add	r3, pc
  2f7f0a:	589a      	ldr	r2, [r3, r2]
  2f7f0c:	3208      	adds	r2, #8
  2f7f0e:	6002      	str	r2, [r0, #0]
  2f7f10:	4a08      	ldr	r2, [pc, #32]	(2f7f34 <_ZN13ScriptCommandIN4Data15ActorLeaveCoverEED0Ev+0x34>)
  2f7f12:	589a      	ldr	r2, [r3, r2]
  2f7f14:	3208      	adds	r2, #8
  2f7f16:	6082      	str	r2, [r0, #8]
  2f7f18:	6940      	ldr	r0, [r0, #20]
  2f7f1a:	2800      	cmp	r0, #0
  2f7f1c:	d001      	beq.n	2f7f22 <_ZN13ScriptCommandIN4Data15ActorLeaveCoverEED0Ev+0x22>
  2f7f1e:	f789 fa7b 	bl	281418 <_ZdaPv>
  2f7f22:	1c20      	adds	r0, r4, #0
  2f7f24:	f789 fa7e 	bl	281424 <_ZdlPv>
  2f7f28:	1c20      	adds	r0, r4, #0
  2f7f2a:	bd10      	pop	{r4, pc}
  2f7f2c:	0037bc7c 	.word	0x0037bc7c
  2f7f30:	000030c0 	.word	0x000030c0
  2f7f34:	00001908 	.word	0x00001908
