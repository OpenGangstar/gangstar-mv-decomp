/* _ZN14ScriptCommands18ActorUnequipWeaponD0Ev
 * ScriptCommands::ActorUnequipWeapon::~ActorUnequipWeapon()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54797
 * Address: 0x002f95dd  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54797
 * Status: analysis listing
 */

002f95dc <_ZN14ScriptCommands18ActorUnequipWeaponD0Ev>:
  2f95dc:	b510      	push	{r4, lr}
  2f95de:	4b0a      	ldr	r3, [pc, #40]	(2f9608 <_ZN14ScriptCommands18ActorUnequipWeaponD0Ev+0x2c>)
  2f95e0:	4a0a      	ldr	r2, [pc, #40]	(2f960c <_ZN14ScriptCommands18ActorUnequipWeaponD0Ev+0x30>)
  2f95e2:	1c04      	adds	r4, r0, #0
  2f95e4:	447b      	add	r3, pc
  2f95e6:	589a      	ldr	r2, [r3, r2]
  2f95e8:	3208      	adds	r2, #8
  2f95ea:	6002      	str	r2, [r0, #0]
  2f95ec:	4a08      	ldr	r2, [pc, #32]	(2f9610 <_ZN14ScriptCommands18ActorUnequipWeaponD0Ev+0x34>)
  2f95ee:	589a      	ldr	r2, [r3, r2]
  2f95f0:	3208      	adds	r2, #8
  2f95f2:	6082      	str	r2, [r0, #8]
  2f95f4:	6940      	ldr	r0, [r0, #20]
  2f95f6:	2800      	cmp	r0, #0
  2f95f8:	d001      	beq.n	2f95fe <_ZN14ScriptCommands18ActorUnequipWeaponD0Ev+0x22>
  2f95fa:	f787 ff0d 	bl	281418 <_ZdaPv>
  2f95fe:	1c20      	adds	r0, r4, #0
  2f9600:	f787 ff10 	bl	281424 <_ZdlPv>
  2f9604:	1c20      	adds	r0, r4, #0
  2f9606:	bd10      	pop	{r4, pc}
  2f9608:	0037a5a0 	.word	0x0037a5a0
  2f960c:	00002a3c 	.word	0x00002a3c
  2f9610:	00000b10 	.word	0x00000b10
