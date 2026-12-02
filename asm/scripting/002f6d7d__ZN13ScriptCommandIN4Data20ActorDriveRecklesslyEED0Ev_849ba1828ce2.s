/* _ZN13ScriptCommandIN4Data20ActorDriveRecklesslyEED0Ev
 * ScriptCommand<Data::ActorDriveRecklessly>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51240
 * Address: 0x002f6d7d  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51240
 * Status: analysis listing
 */

002f6d7c <_ZN13ScriptCommandIN4Data20ActorDriveRecklesslyEED0Ev>:
  2f6d7c:	b510      	push	{r4, lr}
  2f6d7e:	4b0a      	ldr	r3, [pc, #40]	(2f6da8 <_ZN13ScriptCommandIN4Data20ActorDriveRecklesslyEED0Ev+0x2c>)
  2f6d80:	4a0a      	ldr	r2, [pc, #40]	(2f6dac <_ZN13ScriptCommandIN4Data20ActorDriveRecklesslyEED0Ev+0x30>)
  2f6d82:	1c04      	adds	r4, r0, #0
  2f6d84:	447b      	add	r3, pc
  2f6d86:	589a      	ldr	r2, [r3, r2]
  2f6d88:	3208      	adds	r2, #8
  2f6d8a:	6002      	str	r2, [r0, #0]
  2f6d8c:	4a08      	ldr	r2, [pc, #32]	(2f6db0 <_ZN13ScriptCommandIN4Data20ActorDriveRecklesslyEED0Ev+0x34>)
  2f6d8e:	589a      	ldr	r2, [r3, r2]
  2f6d90:	3208      	adds	r2, #8
  2f6d92:	6082      	str	r2, [r0, #8]
  2f6d94:	6980      	ldr	r0, [r0, #24]
  2f6d96:	2800      	cmp	r0, #0
  2f6d98:	d001      	beq.n	2f6d9e <_ZN13ScriptCommandIN4Data20ActorDriveRecklesslyEED0Ev+0x22>
  2f6d9a:	f78a fb3d 	bl	281418 <_ZdaPv>
  2f6d9e:	1c20      	adds	r0, r4, #0
  2f6da0:	f78a fb40 	bl	281424 <_ZdlPv>
  2f6da4:	1c20      	adds	r0, r4, #0
  2f6da6:	bd10      	pop	{r4, pc}
  2f6da8:	0037ce00 	.word	0x0037ce00
  2f6dac:	00002d4c 	.word	0x00002d4c
  2f6db0:	00002d54 	.word	0x00002d54
