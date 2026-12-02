/* _ZN14ScriptCommands13VehicleBounce5setupEv
 * ScriptCommands::VehicleBounce::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49254
 * Address: 0x002f3b09  Size: 0x60
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49254
 * Status: analysis listing
 */

002f3b08 <_ZN14ScriptCommands13VehicleBounce5setupEv>:
  2f3b08:	b5f0      	push	{r4, r5, r6, r7, lr}
  2f3b0a:	4647      	mov	r7, r8
  2f3b0c:	b480      	push	{r7}
  2f3b0e:	1c07      	adds	r7, r0, #0
  2f3b10:	69f9      	ldr	r1, [r7, #28]
  2f3b12:	6840      	ldr	r0, [r0, #4]
  2f3b14:	f7f4 f9b0 	bl	2e7e78 <_ZNK6Script10findObjectEPKc>
  2f3b18:	2384      	movs	r3, #132
  2f3b1a:	58c3      	ldr	r3, [r0, r3]
  2f3b1c:	1c05      	adds	r5, r0, #0
  2f3b1e:	2b00      	cmp	r3, #0
  2f3b20:	dd1f      	ble.n	2f3b62 <_ZN14ScriptCommands13VehicleBounce5setupEv+0x5a>
  2f3b22:	2400      	movs	r4, #0
  2f3b24:	2684      	movs	r6, #132
  2f3b26:	e008      	b.n	2f3b3a <_ZN14ScriptCommands13VehicleBounce5setupEv+0x32>
  2f3b28:	6938      	ldr	r0, [r7, #16]
  2f3b2a:	f78b e932 	blx	27ed90 <_stack+0x1fed90>
  2f3b2e:	4643      	mov	r3, r8
  2f3b30:	63d8      	str	r0, [r3, #60]
  2f3b32:	59ab      	ldr	r3, [r5, r6]
  2f3b34:	3401      	adds	r4, #1
  2f3b36:	429c      	cmp	r4, r3
  2f3b38:	da13      	bge.n	2f3b62 <_ZN14ScriptCommands13VehicleBounce5setupEv+0x5a>
  2f3b3a:	1c28      	adds	r0, r5, #0
  2f3b3c:	1c21      	adds	r1, r4, #0
  2f3b3e:	f052 fd35 	bl	3465ac <_ZN7Vehicle8getWheelEi>
  2f3b42:	59ab      	ldr	r3, [r5, r6]
  2f3b44:	4680      	mov	r8, r0
  2f3b46:	0fda      	lsrs	r2, r3, #31
  2f3b48:	18d3      	adds	r3, r2, r3
  2f3b4a:	105b      	asrs	r3, r3, #1
  2f3b4c:	42a3      	cmp	r3, r4
  2f3b4e:	dceb      	bgt.n	2f3b28 <_ZN14ScriptCommands13VehicleBounce5setupEv+0x20>
  2f3b50:	6978      	ldr	r0, [r7, #20]
  2f3b52:	f78b e91e 	blx	27ed90 <_stack+0x1fed90>
  2f3b56:	4643      	mov	r3, r8
  2f3b58:	63d8      	str	r0, [r3, #60]
  2f3b5a:	59ab      	ldr	r3, [r5, r6]
  2f3b5c:	3401      	adds	r4, #1
  2f3b5e:	429c      	cmp	r4, r3
  2f3b60:	dbeb      	blt.n	2f3b3a <_ZN14ScriptCommands13VehicleBounce5setupEv+0x32>
  2f3b62:	bc04      	pop	{r2}
  2f3b64:	4690      	mov	r8, r2
  2f3b66:	bdf0      	pop	{r4, r5, r6, r7, pc}
