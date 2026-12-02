/* _ZN13ScriptCommandIN4Data17ActorAllowCatchupEED1Ev
 * ScriptCommand<Data::ActorAllowCatchup>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54081
 * Address: 0x002eccb1  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54081
 * Status: analysis listing
 */

002eccb0 <_ZN13ScriptCommandIN4Data17ActorAllowCatchupEED1Ev>:
  2eccb0:	b510      	push	{r4, lr}
  2eccb2:	4b09      	ldr	r3, [pc, #36]	(2eccd8 <_ZN13ScriptCommandIN4Data17ActorAllowCatchupEED1Ev+0x28>)
  2eccb4:	4a09      	ldr	r2, [pc, #36]	(2eccdc <_ZN13ScriptCommandIN4Data17ActorAllowCatchupEED1Ev+0x2c>)
  2eccb6:	1c04      	adds	r4, r0, #0
  2eccb8:	447b      	add	r3, pc
  2eccba:	589a      	ldr	r2, [r3, r2]
  2eccbc:	3208      	adds	r2, #8
  2eccbe:	6002      	str	r2, [r0, #0]
  2eccc0:	4a07      	ldr	r2, [pc, #28]	(2ecce0 <_ZN13ScriptCommandIN4Data17ActorAllowCatchupEED1Ev+0x30>)
  2eccc2:	589a      	ldr	r2, [r3, r2]
  2eccc4:	3208      	adds	r2, #8
  2eccc6:	6082      	str	r2, [r0, #8]
  2eccc8:	6940      	ldr	r0, [r0, #20]
  2eccca:	2800      	cmp	r0, #0
  2ecccc:	d001      	beq.n	2eccd2 <_ZN13ScriptCommandIN4Data17ActorAllowCatchupEED1Ev+0x22>
  2eccce:	f794 fba3 	bl	281418 <_ZdaPv>
  2eccd2:	1c20      	adds	r0, r4, #0
  2eccd4:	bd10      	pop	{r4, pc}
  2eccd6:	46c0      	nop			(mov r8, r8)
  2eccd8:	00386ecc 	.word	0x00386ecc
  2eccdc:	000024b4 	.word	0x000024b4
  2ecce0:	00002fbc 	.word	0x00002fbc
