/* _ZN13ScriptCommandIN4Data14ActorSpyTargetEED1Ev
 * ScriptCommand<Data::ActorSpyTarget>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64256
 * Address: 0x002ed929  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64256
 * Status: analysis listing
 */

002ed928 <_ZN13ScriptCommandIN4Data14ActorSpyTargetEED1Ev>:
  2ed928:	b510      	push	{r4, lr}
  2ed92a:	4b09      	ldr	r3, [pc, #36]	(2ed950 <_ZN13ScriptCommandIN4Data14ActorSpyTargetEED1Ev+0x28>)
  2ed92c:	4a09      	ldr	r2, [pc, #36]	(2ed954 <_ZN13ScriptCommandIN4Data14ActorSpyTargetEED1Ev+0x2c>)
  2ed92e:	1c04      	adds	r4, r0, #0
  2ed930:	447b      	add	r3, pc
  2ed932:	589a      	ldr	r2, [r3, r2]
  2ed934:	3208      	adds	r2, #8
  2ed936:	6002      	str	r2, [r0, #0]
  2ed938:	4a07      	ldr	r2, [pc, #28]	(2ed958 <_ZN13ScriptCommandIN4Data14ActorSpyTargetEED1Ev+0x30>)
  2ed93a:	589a      	ldr	r2, [r3, r2]
  2ed93c:	3208      	adds	r2, #8
  2ed93e:	6082      	str	r2, [r0, #8]
  2ed940:	69c0      	ldr	r0, [r0, #28]
  2ed942:	2800      	cmp	r0, #0
  2ed944:	d001      	beq.n	2ed94a <_ZN13ScriptCommandIN4Data14ActorSpyTargetEED1Ev+0x22>
  2ed946:	f793 fd67 	bl	281418 <_ZdaPv>
  2ed94a:	1c20      	adds	r0, r4, #0
  2ed94c:	bd10      	pop	{r4, pc}
  2ed94e:	46c0      	nop			(mov r8, r8)
  2ed950:	00386254 	.word	0x00386254
  2ed954:	00002f2c 	.word	0x00002f2c
  2ed958:	00001f00 	.word	0x00001f00
