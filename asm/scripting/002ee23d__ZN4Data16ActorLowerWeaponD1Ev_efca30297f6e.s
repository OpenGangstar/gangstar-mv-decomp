/* _ZN4Data16ActorLowerWeaponD1Ev
 * Data::ActorLowerWeapon::~ActorLowerWeapon()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50552
 * Address: 0x002ee23d  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorLowerWeapon
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50552
 * Status: analysis listing
 */

002ee23c <_ZN4Data16ActorLowerWeaponD1Ev>:
  2ee23c:	b510      	push	{r4, lr}
  2ee23e:	4b07      	ldr	r3, [pc, #28]	(2ee25c <_ZN4Data16ActorLowerWeaponD1Ev+0x20>)
  2ee240:	4a07      	ldr	r2, [pc, #28]	(2ee260 <_ZN4Data16ActorLowerWeaponD1Ev+0x24>)
  2ee242:	1c04      	adds	r4, r0, #0
  2ee244:	447b      	add	r3, pc
  2ee246:	589a      	ldr	r2, [r3, r2]
  2ee248:	3208      	adds	r2, #8
  2ee24a:	6002      	str	r2, [r0, #0]
  2ee24c:	68c0      	ldr	r0, [r0, #12]
  2ee24e:	2800      	cmp	r0, #0
  2ee250:	d001      	beq.n	2ee256 <_ZN4Data16ActorLowerWeaponD1Ev+0x1a>
  2ee252:	f793 f8e1 	bl	281418 <_ZdaPv>
  2ee256:	1c20      	adds	r0, r4, #0
  2ee258:	bd10      	pop	{r4, pc}
  2ee25a:	46c0      	nop			(mov r8, r8)
  2ee25c:	00385940 	.word	0x00385940
  2ee260:	00001898 	.word	0x00001898
