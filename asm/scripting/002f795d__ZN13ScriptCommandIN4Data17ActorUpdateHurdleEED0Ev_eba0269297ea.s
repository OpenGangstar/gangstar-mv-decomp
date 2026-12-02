/* _ZN13ScriptCommandIN4Data17ActorUpdateHurdleEED0Ev
 * ScriptCommand<Data::ActorUpdateHurdle>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70533
 * Address: 0x002f795d  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70533
 * Status: analysis listing
 */

002f795c <_ZN13ScriptCommandIN4Data17ActorUpdateHurdleEED0Ev>:
  2f795c:	b510      	push	{r4, lr}
  2f795e:	4b0a      	ldr	r3, [pc, #40]	(2f7988 <_ZN13ScriptCommandIN4Data17ActorUpdateHurdleEED0Ev+0x2c>)
  2f7960:	4a0a      	ldr	r2, [pc, #40]	(2f798c <_ZN13ScriptCommandIN4Data17ActorUpdateHurdleEED0Ev+0x30>)
  2f7962:	1c04      	adds	r4, r0, #0
  2f7964:	447b      	add	r3, pc
  2f7966:	589a      	ldr	r2, [r3, r2]
  2f7968:	3208      	adds	r2, #8
  2f796a:	6002      	str	r2, [r0, #0]
  2f796c:	4a08      	ldr	r2, [pc, #32]	(2f7990 <_ZN13ScriptCommandIN4Data17ActorUpdateHurdleEED0Ev+0x34>)
  2f796e:	589a      	ldr	r2, [r3, r2]
  2f7970:	3208      	adds	r2, #8
  2f7972:	6082      	str	r2, [r0, #8]
  2f7974:	6940      	ldr	r0, [r0, #20]
  2f7976:	2800      	cmp	r0, #0
  2f7978:	d001      	beq.n	2f797e <_ZN13ScriptCommandIN4Data17ActorUpdateHurdleEED0Ev+0x22>
  2f797a:	f789 fd4d 	bl	281418 <_ZdaPv>
  2f797e:	1c20      	adds	r0, r4, #0
  2f7980:	f789 fd50 	bl	281424 <_ZdlPv>
  2f7984:	1c20      	adds	r0, r4, #0
  2f7986:	bd10      	pop	{r4, pc}
  2f7988:	0037c220 	.word	0x0037c220
  2f798c:	00001ee4 	.word	0x00001ee4
  2f7990:	00001b28 	.word	0x00001b28
