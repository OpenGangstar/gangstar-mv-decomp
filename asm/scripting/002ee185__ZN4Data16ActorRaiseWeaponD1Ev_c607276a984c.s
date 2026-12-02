/* _ZN4Data16ActorRaiseWeaponD1Ev
 * Data::ActorRaiseWeapon::~ActorRaiseWeapon()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 72434
 * Address: 0x002ee185  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorRaiseWeapon
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 72434
 * Status: analysis listing
 */

002ee184 <_ZN4Data16ActorRaiseWeaponD1Ev>:
  2ee184:	b510      	push	{r4, lr}
  2ee186:	4b07      	ldr	r3, [pc, #28]	(2ee1a4 <_ZN4Data16ActorRaiseWeaponD1Ev+0x20>)
  2ee188:	4a07      	ldr	r2, [pc, #28]	(2ee1a8 <_ZN4Data16ActorRaiseWeaponD1Ev+0x24>)
  2ee18a:	1c04      	adds	r4, r0, #0
  2ee18c:	447b      	add	r3, pc
  2ee18e:	589a      	ldr	r2, [r3, r2]
  2ee190:	3208      	adds	r2, #8
  2ee192:	6002      	str	r2, [r0, #0]
  2ee194:	68c0      	ldr	r0, [r0, #12]
  2ee196:	2800      	cmp	r0, #0
  2ee198:	d001      	beq.n	2ee19e <_ZN4Data16ActorRaiseWeaponD1Ev+0x1a>
  2ee19a:	f793 f93d 	bl	281418 <_ZdaPv>
  2ee19e:	1c20      	adds	r0, r4, #0
  2ee1a0:	bd10      	pop	{r4, pc}
  2ee1a2:	46c0      	nop			(mov r8, r8)
  2ee1a4:	003859f8 	.word	0x003859f8
  2ee1a8:	00002f04 	.word	0x00002f04
