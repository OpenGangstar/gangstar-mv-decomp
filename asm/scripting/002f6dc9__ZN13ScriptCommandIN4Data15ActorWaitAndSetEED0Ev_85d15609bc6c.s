/* _ZN13ScriptCommandIN4Data15ActorWaitAndSetEED0Ev
 * ScriptCommand<Data::ActorWaitAndSet>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59626
 * Address: 0x002f6dc9  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59626
 * Status: analysis listing
 */

002f6dc8 <_ZN13ScriptCommandIN4Data15ActorWaitAndSetEED0Ev>:
  2f6dc8:	b510      	push	{r4, lr}
  2f6dca:	4b0a      	ldr	r3, [pc, #40]	(2f6df4 <_ZN13ScriptCommandIN4Data15ActorWaitAndSetEED0Ev+0x2c>)
  2f6dcc:	4a0a      	ldr	r2, [pc, #40]	(2f6df8 <_ZN13ScriptCommandIN4Data15ActorWaitAndSetEED0Ev+0x30>)
  2f6dce:	1c04      	adds	r4, r0, #0
  2f6dd0:	447b      	add	r3, pc
  2f6dd2:	589a      	ldr	r2, [r3, r2]
  2f6dd4:	3208      	adds	r2, #8
  2f6dd6:	6002      	str	r2, [r0, #0]
  2f6dd8:	4a08      	ldr	r2, [pc, #32]	(2f6dfc <_ZN13ScriptCommandIN4Data15ActorWaitAndSetEED0Ev+0x34>)
  2f6dda:	589a      	ldr	r2, [r3, r2]
  2f6ddc:	3208      	adds	r2, #8
  2f6dde:	6082      	str	r2, [r0, #8]
  2f6de0:	6980      	ldr	r0, [r0, #24]
  2f6de2:	2800      	cmp	r0, #0
  2f6de4:	d001      	beq.n	2f6dea <_ZN13ScriptCommandIN4Data15ActorWaitAndSetEED0Ev+0x22>
  2f6de6:	f78a fb17 	bl	281418 <_ZdaPv>
  2f6dea:	1c20      	adds	r0, r4, #0
  2f6dec:	f78a fb1a 	bl	281424 <_ZdlPv>
  2f6df0:	1c20      	adds	r0, r4, #0
  2f6df2:	bd10      	pop	{r4, pc}
  2f6df4:	0037cdb4 	.word	0x0037cdb4
  2f6df8:	00000b6c 	.word	0x00000b6c
  2f6dfc:	00000ed0 	.word	0x00000ed0
