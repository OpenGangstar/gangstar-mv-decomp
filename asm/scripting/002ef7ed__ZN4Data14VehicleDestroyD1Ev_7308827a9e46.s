/* _ZN4Data14VehicleDestroyD1Ev
 * Data::VehicleDestroy::~VehicleDestroy()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64459
 * Address: 0x002ef7ed  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::VehicleDestroy
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64459
 * Status: analysis listing
 */

002ef7ec <_ZN4Data14VehicleDestroyD1Ev>:
  2ef7ec:	b510      	push	{r4, lr}
  2ef7ee:	4b07      	ldr	r3, [pc, #28]	(2ef80c <_ZN4Data14VehicleDestroyD1Ev+0x20>)
  2ef7f0:	4a07      	ldr	r2, [pc, #28]	(2ef810 <_ZN4Data14VehicleDestroyD1Ev+0x24>)
  2ef7f2:	1c04      	adds	r4, r0, #0
  2ef7f4:	447b      	add	r3, pc
  2ef7f6:	589a      	ldr	r2, [r3, r2]
  2ef7f8:	3208      	adds	r2, #8
  2ef7fa:	6002      	str	r2, [r0, #0]
  2ef7fc:	68c0      	ldr	r0, [r0, #12]
  2ef7fe:	2800      	cmp	r0, #0
  2ef800:	d001      	beq.n	2ef806 <_ZN4Data14VehicleDestroyD1Ev+0x1a>
  2ef802:	f791 fe09 	bl	281418 <_ZdaPv>
  2ef806:	1c20      	adds	r0, r4, #0
  2ef808:	bd10      	pop	{r4, pc}
  2ef80a:	46c0      	nop			(mov r8, r8)
  2ef80c:	00384390 	.word	0x00384390
  2ef810:	00002e60 	.word	0x00002e60
