/* _ZN4Data14VehicleDriveToD2Ev
 * Data::VehicleDriveTo::~VehicleDriveTo()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68386
 * Address: 0x002ef815  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::VehicleDriveTo
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68386
 * Status: analysis listing
 */

002ef814 <_ZN4Data14VehicleDriveToD2Ev>:
  2ef814:	b510      	push	{r4, lr}
  2ef816:	4b09      	ldr	r3, [pc, #36]	(2ef83c <_ZN4Data14VehicleDriveToD2Ev+0x28>)
  2ef818:	4a09      	ldr	r2, [pc, #36]	(2ef840 <_ZN4Data14VehicleDriveToD2Ev+0x2c>)
  2ef81a:	1c04      	adds	r4, r0, #0
  2ef81c:	447b      	add	r3, pc
  2ef81e:	589a      	ldr	r2, [r3, r2]
  2ef820:	3208      	adds	r2, #8
  2ef822:	6002      	str	r2, [r0, #0]
  2ef824:	68c0      	ldr	r0, [r0, #12]
  2ef826:	2800      	cmp	r0, #0
  2ef828:	d001      	beq.n	2ef82e <_ZN4Data14VehicleDriveToD2Ev+0x1a>
  2ef82a:	f791 fdf5 	bl	281418 <_ZdaPv>
  2ef82e:	69a0      	ldr	r0, [r4, #24]
  2ef830:	2800      	cmp	r0, #0
  2ef832:	d001      	beq.n	2ef838 <_ZN4Data14VehicleDriveToD2Ev+0x24>
  2ef834:	f791 fdf0 	bl	281418 <_ZdaPv>
  2ef838:	1c20      	adds	r0, r4, #0
  2ef83a:	bd10      	pop	{r4, pc}
  2ef83c:	00384368 	.word	0x00384368
  2ef840:	00002bf8 	.word	0x00002bf8
