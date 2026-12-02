/* _ZN13ScriptCommandIN4Data14ActorWaitGetInEED0Ev
 * ScriptCommand<Data::ActorWaitGetIn>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57245
 * Address: 0x002f4afd  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57245
 * Status: analysis listing
 */

002f4afc <_ZN13ScriptCommandIN4Data14ActorWaitGetInEED0Ev>:
  2f4afc:	b510      	push	{r4, lr}
  2f4afe:	4b09      	ldr	r3, [pc, #36]	(2f4b24 <_ZN13ScriptCommandIN4Data14ActorWaitGetInEED0Ev+0x28>)
  2f4b00:	4a09      	ldr	r2, [pc, #36]	(2f4b28 <_ZN13ScriptCommandIN4Data14ActorWaitGetInEED0Ev+0x2c>)
  2f4b02:	1c04      	adds	r4, r0, #0
  2f4b04:	447b      	add	r3, pc
  2f4b06:	589a      	ldr	r2, [r3, r2]
  2f4b08:	1c13      	adds	r3, r2, #0
  2f4b0a:	3308      	adds	r3, #8
  2f4b0c:	323c      	adds	r2, #60
  2f4b0e:	6003      	str	r3, [r0, #0]
  2f4b10:	6082      	str	r2, [r0, #8]
  2f4b12:	3008      	adds	r0, #8
  2f4b14:	f7fa fb8e 	bl	2ef234 <_ZN4Data14ActorWaitGetInD2Ev>
  2f4b18:	1c20      	adds	r0, r4, #0
  2f4b1a:	f78c fc83 	bl	281424 <_ZdlPv>
  2f4b1e:	1c20      	adds	r0, r4, #0
  2f4b20:	bd10      	pop	{r4, pc}
  2f4b22:	46c0      	nop			(mov r8, r8)
  2f4b24:	0037f080 	.word	0x0037f080
  2f4b28:	00001e40 	.word	0x00001e40
