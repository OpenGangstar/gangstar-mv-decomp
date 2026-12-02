/* _ZN13ScriptCommandIN4Data10ActorDriveEED0Ev
 * ScriptCommand<Data::ActorDrive>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70156
 * Address: 0x002f7a41  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70156
 * Status: analysis listing
 */

002f7a40 <_ZN13ScriptCommandIN4Data10ActorDriveEED0Ev>:
  2f7a40:	b510      	push	{r4, lr}
  2f7a42:	4b0a      	ldr	r3, [pc, #40]	(2f7a6c <_ZN13ScriptCommandIN4Data10ActorDriveEED0Ev+0x2c>)
  2f7a44:	4a0a      	ldr	r2, [pc, #40]	(2f7a70 <_ZN13ScriptCommandIN4Data10ActorDriveEED0Ev+0x30>)
  2f7a46:	1c04      	adds	r4, r0, #0
  2f7a48:	447b      	add	r3, pc
  2f7a4a:	589a      	ldr	r2, [r3, r2]
  2f7a4c:	3208      	adds	r2, #8
  2f7a4e:	6002      	str	r2, [r0, #0]
  2f7a50:	4a08      	ldr	r2, [pc, #32]	(2f7a74 <_ZN13ScriptCommandIN4Data10ActorDriveEED0Ev+0x34>)
  2f7a52:	589a      	ldr	r2, [r3, r2]
  2f7a54:	3208      	adds	r2, #8
  2f7a56:	6082      	str	r2, [r0, #8]
  2f7a58:	6940      	ldr	r0, [r0, #20]
  2f7a5a:	2800      	cmp	r0, #0
  2f7a5c:	d001      	beq.n	2f7a62 <_ZN13ScriptCommandIN4Data10ActorDriveEED0Ev+0x22>
  2f7a5e:	f789 fcdb 	bl	281418 <_ZdaPv>
  2f7a62:	1c20      	adds	r0, r4, #0
  2f7a64:	f789 fcde 	bl	281424 <_ZdlPv>
  2f7a68:	1c20      	adds	r0, r4, #0
  2f7a6a:	bd10      	pop	{r4, pc}
  2f7a6c:	0037c13c 	.word	0x0037c13c
  2f7a70:	00003374 	.word	0x00003374
  2f7a74:	00001cf0 	.word	0x00001cf0
