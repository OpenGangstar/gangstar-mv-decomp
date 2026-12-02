/* _ZN14ScriptCommands9ItemPlaceD1Ev
 * ScriptCommands::ItemPlace::~ItemPlace()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63111
 * Address: 0x002effd9  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63111
 * Status: analysis listing
 */

002effd8 <_ZN14ScriptCommands9ItemPlaceD1Ev>:
  2effd8:	b510      	push	{r4, lr}
  2effda:	4b09      	ldr	r3, [pc, #36]	(2f0000 <_ZN14ScriptCommands9ItemPlaceD1Ev+0x28>)
  2effdc:	4a09      	ldr	r2, [pc, #36]	(2f0004 <_ZN14ScriptCommands9ItemPlaceD1Ev+0x2c>)
  2effde:	1c04      	adds	r4, r0, #0
  2effe0:	447b      	add	r3, pc
  2effe2:	589a      	ldr	r2, [r3, r2]
  2effe4:	3208      	adds	r2, #8
  2effe6:	6002      	str	r2, [r0, #0]
  2effe8:	4a07      	ldr	r2, [pc, #28]	(2f0008 <_ZN14ScriptCommands9ItemPlaceD1Ev+0x30>)
  2effea:	589a      	ldr	r2, [r3, r2]
  2effec:	3208      	adds	r2, #8
  2effee:	6082      	str	r2, [r0, #8]
  2efff0:	6980      	ldr	r0, [r0, #24]
  2efff2:	2800      	cmp	r0, #0
  2efff4:	d001      	beq.n	2efffa <_ZN14ScriptCommands9ItemPlaceD1Ev+0x22>
  2efff6:	f791 fa0f 	bl	281418 <_ZdaPv>
  2efffa:	1c20      	adds	r0, r4, #0
  2efffc:	bd10      	pop	{r4, pc}
  2efffe:	46c0      	nop			(mov r8, r8)
  2f0000:	00383ba4 	.word	0x00383ba4
  2f0004:	00001db8 	.word	0x00001db8
  2f0008:	00000570 	.word	0x00000570
