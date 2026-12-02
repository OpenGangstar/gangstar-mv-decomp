/* _ZN13ScriptCommandIN4Data9ItemPlaceEED1Ev
 * ScriptCommand<Data::ItemPlace>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64347
 * Address: 0x002f0021  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64347
 * Status: analysis listing
 */

002f0020 <_ZN13ScriptCommandIN4Data9ItemPlaceEED1Ev>:
  2f0020:	b510      	push	{r4, lr}
  2f0022:	4b09      	ldr	r3, [pc, #36]	(2f0048 <_ZN13ScriptCommandIN4Data9ItemPlaceEED1Ev+0x28>)
  2f0024:	4a09      	ldr	r2, [pc, #36]	(2f004c <_ZN13ScriptCommandIN4Data9ItemPlaceEED1Ev+0x2c>)
  2f0026:	1c04      	adds	r4, r0, #0
  2f0028:	447b      	add	r3, pc
  2f002a:	589a      	ldr	r2, [r3, r2]
  2f002c:	3208      	adds	r2, #8
  2f002e:	6002      	str	r2, [r0, #0]
  2f0030:	4a07      	ldr	r2, [pc, #28]	(2f0050 <_ZN13ScriptCommandIN4Data9ItemPlaceEED1Ev+0x30>)
  2f0032:	589a      	ldr	r2, [r3, r2]
  2f0034:	3208      	adds	r2, #8
  2f0036:	6082      	str	r2, [r0, #8]
  2f0038:	6980      	ldr	r0, [r0, #24]
  2f003a:	2800      	cmp	r0, #0
  2f003c:	d001      	beq.n	2f0042 <_ZN13ScriptCommandIN4Data9ItemPlaceEED1Ev+0x22>
  2f003e:	f791 f9eb 	bl	281418 <_ZdaPv>
  2f0042:	1c20      	adds	r0, r4, #0
  2f0044:	bd10      	pop	{r4, pc}
  2f0046:	46c0      	nop			(mov r8, r8)
  2f0048:	00383b5c 	.word	0x00383b5c
  2f004c:	00001db8 	.word	0x00001db8
  2f0050:	00000570 	.word	0x00000570
