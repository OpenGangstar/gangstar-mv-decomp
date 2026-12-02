/* _ZN14ScriptCommands14ActorSetWeaponD0Ev
 * ScriptCommands::ActorSetWeapon::~ActorSetWeapon()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59199
 * Address: 0x002f8705  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59199
 * Status: analysis listing
 */

002f8704 <_ZN14ScriptCommands14ActorSetWeaponD0Ev>:
  2f8704:	b510      	push	{r4, lr}
  2f8706:	4b0a      	ldr	r3, [pc, #40]	(2f8730 <_ZN14ScriptCommands14ActorSetWeaponD0Ev+0x2c>)
  2f8708:	4a0a      	ldr	r2, [pc, #40]	(2f8734 <_ZN14ScriptCommands14ActorSetWeaponD0Ev+0x30>)
  2f870a:	1c04      	adds	r4, r0, #0
  2f870c:	447b      	add	r3, pc
  2f870e:	589a      	ldr	r2, [r3, r2]
  2f8710:	3208      	adds	r2, #8
  2f8712:	6002      	str	r2, [r0, #0]
  2f8714:	4a08      	ldr	r2, [pc, #32]	(2f8738 <_ZN14ScriptCommands14ActorSetWeaponD0Ev+0x34>)
  2f8716:	589a      	ldr	r2, [r3, r2]
  2f8718:	3208      	adds	r2, #8
  2f871a:	6082      	str	r2, [r0, #8]
  2f871c:	6980      	ldr	r0, [r0, #24]
  2f871e:	2800      	cmp	r0, #0
  2f8720:	d001      	beq.n	2f8726 <_ZN14ScriptCommands14ActorSetWeaponD0Ev+0x22>
  2f8722:	f788 fe79 	bl	281418 <_ZdaPv>
  2f8726:	1c20      	adds	r0, r4, #0
  2f8728:	f788 fe7c 	bl	281424 <_ZdlPv>
  2f872c:	1c20      	adds	r0, r4, #0
  2f872e:	bd10      	pop	{r4, pc}
  2f8730:	0037b478 	.word	0x0037b478
  2f8734:	0000311c 	.word	0x0000311c
  2f8738:	000012d4 	.word	0x000012d4
