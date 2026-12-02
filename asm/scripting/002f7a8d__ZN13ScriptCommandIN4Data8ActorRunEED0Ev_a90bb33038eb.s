/* _ZN13ScriptCommandIN4Data8ActorRunEED0Ev
 * ScriptCommand<Data::ActorRun>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52213
 * Address: 0x002f7a8d  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52213
 * Status: analysis listing
 */

002f7a8c <_ZN13ScriptCommandIN4Data8ActorRunEED0Ev>:
  2f7a8c:	b510      	push	{r4, lr}
  2f7a8e:	4b0a      	ldr	r3, [pc, #40]	(2f7ab8 <_ZN13ScriptCommandIN4Data8ActorRunEED0Ev+0x2c>)
  2f7a90:	4a0a      	ldr	r2, [pc, #40]	(2f7abc <_ZN13ScriptCommandIN4Data8ActorRunEED0Ev+0x30>)
  2f7a92:	1c04      	adds	r4, r0, #0
  2f7a94:	447b      	add	r3, pc
  2f7a96:	589a      	ldr	r2, [r3, r2]
  2f7a98:	3208      	adds	r2, #8
  2f7a9a:	6002      	str	r2, [r0, #0]
  2f7a9c:	4a08      	ldr	r2, [pc, #32]	(2f7ac0 <_ZN13ScriptCommandIN4Data8ActorRunEED0Ev+0x34>)
  2f7a9e:	589a      	ldr	r2, [r3, r2]
  2f7aa0:	3208      	adds	r2, #8
  2f7aa2:	6082      	str	r2, [r0, #8]
  2f7aa4:	6980      	ldr	r0, [r0, #24]
  2f7aa6:	2800      	cmp	r0, #0
  2f7aa8:	d001      	beq.n	2f7aae <_ZN13ScriptCommandIN4Data8ActorRunEED0Ev+0x22>
  2f7aaa:	f789 fcb5 	bl	281418 <_ZdaPv>
  2f7aae:	1c20      	adds	r0, r4, #0
  2f7ab0:	f789 fcb8 	bl	281424 <_ZdlPv>
  2f7ab4:	1c20      	adds	r0, r4, #0
  2f7ab6:	bd10      	pop	{r4, pc}
  2f7ab8:	0037c0f0 	.word	0x0037c0f0
  2f7abc:	00003644 	.word	0x00003644
  2f7ac0:	00000ef8 	.word	0x00000ef8
