/* _ZN13ScriptCommandIN4Data11ActorCombatEED1Ev
 * ScriptCommand<Data::ActorCombat>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71942
 * Address: 0x002eecd1  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71942
 * Status: analysis listing
 */

002eecd0 <_ZN13ScriptCommandIN4Data11ActorCombatEED1Ev>:
  2eecd0:	b510      	push	{r4, lr}
  2eecd2:	4b09      	ldr	r3, [pc, #36]	(2eecf8 <_ZN13ScriptCommandIN4Data11ActorCombatEED1Ev+0x28>)
  2eecd4:	4a09      	ldr	r2, [pc, #36]	(2eecfc <_ZN13ScriptCommandIN4Data11ActorCombatEED1Ev+0x2c>)
  2eecd6:	1c04      	adds	r4, r0, #0
  2eecd8:	447b      	add	r3, pc
  2eecda:	589a      	ldr	r2, [r3, r2]
  2eecdc:	3208      	adds	r2, #8
  2eecde:	6002      	str	r2, [r0, #0]
  2eece0:	4a07      	ldr	r2, [pc, #28]	(2eed00 <_ZN13ScriptCommandIN4Data11ActorCombatEED1Ev+0x30>)
  2eece2:	589a      	ldr	r2, [r3, r2]
  2eece4:	3208      	adds	r2, #8
  2eece6:	6082      	str	r2, [r0, #8]
  2eece8:	6940      	ldr	r0, [r0, #20]
  2eecea:	2800      	cmp	r0, #0
  2eecec:	d001      	beq.n	2eecf2 <_ZN13ScriptCommandIN4Data11ActorCombatEED1Ev+0x22>
  2eecee:	f792 fb93 	bl	281418 <_ZdaPv>
  2eecf2:	1c20      	adds	r0, r4, #0
  2eecf4:	bd10      	pop	{r4, pc}
  2eecf6:	46c0      	nop			(mov r8, r8)
  2eecf8:	00384eac 	.word	0x00384eac
  2eecfc:	00000dec 	.word	0x00000dec
  2eed00:	00000e38 	.word	0x00000e38
