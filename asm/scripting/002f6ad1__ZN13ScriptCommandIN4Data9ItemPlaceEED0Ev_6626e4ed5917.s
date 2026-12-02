/* _ZN13ScriptCommandIN4Data9ItemPlaceEED0Ev
 * ScriptCommand<Data::ItemPlace>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67750
 * Address: 0x002f6ad1  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67750
 * Status: analysis listing
 */

002f6ad0 <_ZN13ScriptCommandIN4Data9ItemPlaceEED0Ev>:
  2f6ad0:	b510      	push	{r4, lr}
  2f6ad2:	4b0a      	ldr	r3, [pc, #40]	(2f6afc <_ZN13ScriptCommandIN4Data9ItemPlaceEED0Ev+0x2c>)
  2f6ad4:	4a0a      	ldr	r2, [pc, #40]	(2f6b00 <_ZN13ScriptCommandIN4Data9ItemPlaceEED0Ev+0x30>)
  2f6ad6:	1c04      	adds	r4, r0, #0
  2f6ad8:	447b      	add	r3, pc
  2f6ada:	589a      	ldr	r2, [r3, r2]
  2f6adc:	3208      	adds	r2, #8
  2f6ade:	6002      	str	r2, [r0, #0]
  2f6ae0:	4a08      	ldr	r2, [pc, #32]	(2f6b04 <_ZN13ScriptCommandIN4Data9ItemPlaceEED0Ev+0x34>)
  2f6ae2:	589a      	ldr	r2, [r3, r2]
  2f6ae4:	3208      	adds	r2, #8
  2f6ae6:	6082      	str	r2, [r0, #8]
  2f6ae8:	6980      	ldr	r0, [r0, #24]
  2f6aea:	2800      	cmp	r0, #0
  2f6aec:	d001      	beq.n	2f6af2 <_ZN13ScriptCommandIN4Data9ItemPlaceEED0Ev+0x22>
  2f6aee:	f78a fc93 	bl	281418 <_ZdaPv>
  2f6af2:	1c20      	adds	r0, r4, #0
  2f6af4:	f78a fc96 	bl	281424 <_ZdlPv>
  2f6af8:	1c20      	adds	r0, r4, #0
  2f6afa:	bd10      	pop	{r4, pc}
  2f6afc:	0037d0ac 	.word	0x0037d0ac
  2f6b00:	00001db8 	.word	0x00001db8
  2f6b04:	00000570 	.word	0x00000570
