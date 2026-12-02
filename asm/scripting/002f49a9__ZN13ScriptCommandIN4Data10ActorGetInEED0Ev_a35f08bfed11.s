/* _ZN13ScriptCommandIN4Data10ActorGetInEED0Ev
 * ScriptCommand<Data::ActorGetIn>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51077
 * Address: 0x002f49a9  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51077
 * Status: analysis listing
 */

002f49a8 <_ZN13ScriptCommandIN4Data10ActorGetInEED0Ev>:
  2f49a8:	b510      	push	{r4, lr}
  2f49aa:	4b09      	ldr	r3, [pc, #36]	(2f49d0 <_ZN13ScriptCommandIN4Data10ActorGetInEED0Ev+0x28>)
  2f49ac:	4a09      	ldr	r2, [pc, #36]	(2f49d4 <_ZN13ScriptCommandIN4Data10ActorGetInEED0Ev+0x2c>)
  2f49ae:	1c04      	adds	r4, r0, #0
  2f49b0:	447b      	add	r3, pc
  2f49b2:	589a      	ldr	r2, [r3, r2]
  2f49b4:	1c13      	adds	r3, r2, #0
  2f49b6:	3308      	adds	r3, #8
  2f49b8:	323c      	adds	r2, #60
  2f49ba:	6003      	str	r3, [r0, #0]
  2f49bc:	6082      	str	r2, [r0, #8]
  2f49be:	3008      	adds	r0, #8
  2f49c0:	f7f7 ff00 	bl	2ec7c4 <_ZN4Data10ActorGetInD2Ev>
  2f49c4:	1c20      	adds	r0, r4, #0
  2f49c6:	f78c fd2d 	bl	281424 <_ZdlPv>
  2f49ca:	1c20      	adds	r0, r4, #0
  2f49cc:	bd10      	pop	{r4, pc}
  2f49ce:	46c0      	nop			(mov r8, r8)
  2f49d0:	0037f1d4 	.word	0x0037f1d4
  2f49d4:	00002580 	.word	0x00002580
