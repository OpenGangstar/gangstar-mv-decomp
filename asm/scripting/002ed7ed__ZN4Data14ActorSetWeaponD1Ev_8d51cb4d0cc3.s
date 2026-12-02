/* _ZN4Data14ActorSetWeaponD1Ev
 * Data::ActorSetWeapon::~ActorSetWeapon()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61947
 * Address: 0x002ed7ed  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorSetWeapon
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61947
 * Status: analysis listing
 */

002ed7ec <_ZN4Data14ActorSetWeaponD1Ev>:
  2ed7ec:	b510      	push	{r4, lr}
  2ed7ee:	4b07      	ldr	r3, [pc, #28]	(2ed80c <_ZN4Data14ActorSetWeaponD1Ev+0x20>)
  2ed7f0:	4a07      	ldr	r2, [pc, #28]	(2ed810 <_ZN4Data14ActorSetWeaponD1Ev+0x24>)
  2ed7f2:	1c04      	adds	r4, r0, #0
  2ed7f4:	447b      	add	r3, pc
  2ed7f6:	589a      	ldr	r2, [r3, r2]
  2ed7f8:	3208      	adds	r2, #8
  2ed7fa:	6002      	str	r2, [r0, #0]
  2ed7fc:	6900      	ldr	r0, [r0, #16]
  2ed7fe:	2800      	cmp	r0, #0
  2ed800:	d001      	beq.n	2ed806 <_ZN4Data14ActorSetWeaponD1Ev+0x1a>
  2ed802:	f793 fe09 	bl	281418 <_ZdaPv>
  2ed806:	1c20      	adds	r0, r4, #0
  2ed808:	bd10      	pop	{r4, pc}
  2ed80a:	46c0      	nop			(mov r8, r8)
  2ed80c:	00386390 	.word	0x00386390
  2ed810:	000012d4 	.word	0x000012d4
