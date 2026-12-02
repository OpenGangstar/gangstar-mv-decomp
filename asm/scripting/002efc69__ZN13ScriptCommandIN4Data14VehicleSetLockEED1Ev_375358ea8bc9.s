/* _ZN13ScriptCommandIN4Data14VehicleSetLockEED1Ev
 * ScriptCommand<Data::VehicleSetLock>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56232
 * Address: 0x002efc69  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56232
 * Status: analysis listing
 */

002efc68 <_ZN13ScriptCommandIN4Data14VehicleSetLockEED1Ev>:
  2efc68:	b510      	push	{r4, lr}
  2efc6a:	4b09      	ldr	r3, [pc, #36]	(2efc90 <_ZN13ScriptCommandIN4Data14VehicleSetLockEED1Ev+0x28>)
  2efc6c:	4a09      	ldr	r2, [pc, #36]	(2efc94 <_ZN13ScriptCommandIN4Data14VehicleSetLockEED1Ev+0x2c>)
  2efc6e:	1c04      	adds	r4, r0, #0
  2efc70:	447b      	add	r3, pc
  2efc72:	589a      	ldr	r2, [r3, r2]
  2efc74:	3208      	adds	r2, #8
  2efc76:	6002      	str	r2, [r0, #0]
  2efc78:	4a07      	ldr	r2, [pc, #28]	(2efc98 <_ZN13ScriptCommandIN4Data14VehicleSetLockEED1Ev+0x30>)
  2efc7a:	589a      	ldr	r2, [r3, r2]
  2efc7c:	3208      	adds	r2, #8
  2efc7e:	6082      	str	r2, [r0, #8]
  2efc80:	6980      	ldr	r0, [r0, #24]
  2efc82:	2800      	cmp	r0, #0
  2efc84:	d001      	beq.n	2efc8a <_ZN13ScriptCommandIN4Data14VehicleSetLockEED1Ev+0x22>
  2efc86:	f791 fbc7 	bl	281418 <_ZdaPv>
  2efc8a:	1c20      	adds	r0, r4, #0
  2efc8c:	bd10      	pop	{r4, pc}
  2efc8e:	46c0      	nop			(mov r8, r8)
  2efc90:	00383f14 	.word	0x00383f14
  2efc94:	00001194 	.word	0x00001194
  2efc98:	000035c4 	.word	0x000035c4
