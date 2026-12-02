/* _ZN4Data14VehicleSetLockD1Ev
 * Data::VehicleSetLock::~VehicleSetLock()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55783
 * Address: 0x002efc9d  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::VehicleSetLock
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55783
 * Status: analysis listing
 */

002efc9c <_ZN4Data14VehicleSetLockD1Ev>:
  2efc9c:	b510      	push	{r4, lr}
  2efc9e:	4b07      	ldr	r3, [pc, #28]	(2efcbc <_ZN4Data14VehicleSetLockD1Ev+0x20>)
  2efca0:	4a07      	ldr	r2, [pc, #28]	(2efcc0 <_ZN4Data14VehicleSetLockD1Ev+0x24>)
  2efca2:	1c04      	adds	r4, r0, #0
  2efca4:	447b      	add	r3, pc
  2efca6:	589a      	ldr	r2, [r3, r2]
  2efca8:	3208      	adds	r2, #8
  2efcaa:	6002      	str	r2, [r0, #0]
  2efcac:	6900      	ldr	r0, [r0, #16]
  2efcae:	2800      	cmp	r0, #0
  2efcb0:	d001      	beq.n	2efcb6 <_ZN4Data14VehicleSetLockD1Ev+0x1a>
  2efcb2:	f791 fbb1 	bl	281418 <_ZdaPv>
  2efcb6:	1c20      	adds	r0, r4, #0
  2efcb8:	bd10      	pop	{r4, pc}
  2efcba:	46c0      	nop			(mov r8, r8)
  2efcbc:	00383ee0 	.word	0x00383ee0
  2efcc0:	000035c4 	.word	0x000035c4
