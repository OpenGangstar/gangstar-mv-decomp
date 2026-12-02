/* _ZN14ScriptCommands14VehicleDestroyD1Ev
 * ScriptCommands::VehicleDestroy::~VehicleDestroy()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70759
 * Address: 0x002ef771  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70759
 * Status: analysis listing
 */

002ef770 <_ZN14ScriptCommands14VehicleDestroyD1Ev>:
  2ef770:	b510      	push	{r4, lr}
  2ef772:	4b09      	ldr	r3, [pc, #36]	(2ef798 <_ZN14ScriptCommands14VehicleDestroyD1Ev+0x28>)
  2ef774:	4a09      	ldr	r2, [pc, #36]	(2ef79c <_ZN14ScriptCommands14VehicleDestroyD1Ev+0x2c>)
  2ef776:	1c04      	adds	r4, r0, #0
  2ef778:	447b      	add	r3, pc
  2ef77a:	589a      	ldr	r2, [r3, r2]
  2ef77c:	3208      	adds	r2, #8
  2ef77e:	6002      	str	r2, [r0, #0]
  2ef780:	4a07      	ldr	r2, [pc, #28]	(2ef7a0 <_ZN14ScriptCommands14VehicleDestroyD1Ev+0x30>)
  2ef782:	589a      	ldr	r2, [r3, r2]
  2ef784:	3208      	adds	r2, #8
  2ef786:	6082      	str	r2, [r0, #8]
  2ef788:	6940      	ldr	r0, [r0, #20]
  2ef78a:	2800      	cmp	r0, #0
  2ef78c:	d001      	beq.n	2ef792 <_ZN14ScriptCommands14VehicleDestroyD1Ev+0x22>
  2ef78e:	f791 fe43 	bl	281418 <_ZdaPv>
  2ef792:	1c20      	adds	r0, r4, #0
  2ef794:	bd10      	pop	{r4, pc}
  2ef796:	46c0      	nop			(mov r8, r8)
  2ef798:	0038440c 	.word	0x0038440c
  2ef79c:	00003684 	.word	0x00003684
  2ef7a0:	00002e60 	.word	0x00002e60
