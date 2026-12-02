/* _ZN13ScriptCommandIN4Data13ActorCanFightEED0Ev
 * ScriptCommand<Data::ActorCanFight>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51445
 * Address: 0x002f7dd1  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51445
 * Status: analysis listing
 */

002f7dd0 <_ZN13ScriptCommandIN4Data13ActorCanFightEED0Ev>:
  2f7dd0:	b510      	push	{r4, lr}
  2f7dd2:	4b0a      	ldr	r3, [pc, #40]	(2f7dfc <_ZN13ScriptCommandIN4Data13ActorCanFightEED0Ev+0x2c>)
  2f7dd4:	4a0a      	ldr	r2, [pc, #40]	(2f7e00 <_ZN13ScriptCommandIN4Data13ActorCanFightEED0Ev+0x30>)
  2f7dd6:	1c04      	adds	r4, r0, #0
  2f7dd8:	447b      	add	r3, pc
  2f7dda:	589a      	ldr	r2, [r3, r2]
  2f7ddc:	3208      	adds	r2, #8
  2f7dde:	6002      	str	r2, [r0, #0]
  2f7de0:	4a08      	ldr	r2, [pc, #32]	(2f7e04 <_ZN13ScriptCommandIN4Data13ActorCanFightEED0Ev+0x34>)
  2f7de2:	589a      	ldr	r2, [r3, r2]
  2f7de4:	3208      	adds	r2, #8
  2f7de6:	6082      	str	r2, [r0, #8]
  2f7de8:	6980      	ldr	r0, [r0, #24]
  2f7dea:	2800      	cmp	r0, #0
  2f7dec:	d001      	beq.n	2f7df2 <_ZN13ScriptCommandIN4Data13ActorCanFightEED0Ev+0x22>
  2f7dee:	f789 fb13 	bl	281418 <_ZdaPv>
  2f7df2:	1c20      	adds	r0, r4, #0
  2f7df4:	f789 fb16 	bl	281424 <_ZdlPv>
  2f7df8:	1c20      	adds	r0, r4, #0
  2f7dfa:	bd10      	pop	{r4, pc}
  2f7dfc:	0037bdac 	.word	0x0037bdac
  2f7e00:	00000e18 	.word	0x00000e18
  2f7e04:	00002630 	.word	0x00002630
