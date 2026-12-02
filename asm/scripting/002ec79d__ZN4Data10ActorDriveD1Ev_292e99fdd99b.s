/* _ZN4Data10ActorDriveD1Ev
 * Data::ActorDrive::~ActorDrive()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63007
 * Address: 0x002ec79d  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorDrive
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63007
 * Status: analysis listing
 */

002ec79c <_ZN4Data10ActorDriveD1Ev>:
  2ec79c:	b510      	push	{r4, lr}
  2ec79e:	4b07      	ldr	r3, [pc, #28]	(2ec7bc <_ZN4Data10ActorDriveD1Ev+0x20>)
  2ec7a0:	4a07      	ldr	r2, [pc, #28]	(2ec7c0 <_ZN4Data10ActorDriveD1Ev+0x24>)
  2ec7a2:	1c04      	adds	r4, r0, #0
  2ec7a4:	447b      	add	r3, pc
  2ec7a6:	589a      	ldr	r2, [r3, r2]
  2ec7a8:	3208      	adds	r2, #8
  2ec7aa:	6002      	str	r2, [r0, #0]
  2ec7ac:	68c0      	ldr	r0, [r0, #12]
  2ec7ae:	2800      	cmp	r0, #0
  2ec7b0:	d001      	beq.n	2ec7b6 <_ZN4Data10ActorDriveD1Ev+0x1a>
  2ec7b2:	f794 fe31 	bl	281418 <_ZdaPv>
  2ec7b6:	1c20      	adds	r0, r4, #0
  2ec7b8:	bd10      	pop	{r4, pc}
  2ec7ba:	46c0      	nop			(mov r8, r8)
  2ec7bc:	003873e0 	.word	0x003873e0
  2ec7c0:	00001cf0 	.word	0x00001cf0
