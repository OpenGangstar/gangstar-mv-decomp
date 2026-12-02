/* _ZN14ScriptCommands14ActorSetWeaponD1Ev
 * ScriptCommands::ActorSetWeapon::~ActorSetWeapon()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67669
 * Address: 0x002ed771  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67669
 * Status: analysis listing
 */

002ed770 <_ZN14ScriptCommands14ActorSetWeaponD1Ev>:
  2ed770:	b510      	push	{r4, lr}
  2ed772:	4b09      	ldr	r3, [pc, #36]	(2ed798 <_ZN14ScriptCommands14ActorSetWeaponD1Ev+0x28>)
  2ed774:	4a09      	ldr	r2, [pc, #36]	(2ed79c <_ZN14ScriptCommands14ActorSetWeaponD1Ev+0x2c>)
  2ed776:	1c04      	adds	r4, r0, #0
  2ed778:	447b      	add	r3, pc
  2ed77a:	589a      	ldr	r2, [r3, r2]
  2ed77c:	3208      	adds	r2, #8
  2ed77e:	6002      	str	r2, [r0, #0]
  2ed780:	4a07      	ldr	r2, [pc, #28]	(2ed7a0 <_ZN14ScriptCommands14ActorSetWeaponD1Ev+0x30>)
  2ed782:	589a      	ldr	r2, [r3, r2]
  2ed784:	3208      	adds	r2, #8
  2ed786:	6082      	str	r2, [r0, #8]
  2ed788:	6980      	ldr	r0, [r0, #24]
  2ed78a:	2800      	cmp	r0, #0
  2ed78c:	d001      	beq.n	2ed792 <_ZN14ScriptCommands14ActorSetWeaponD1Ev+0x22>
  2ed78e:	f793 fe43 	bl	281418 <_ZdaPv>
  2ed792:	1c20      	adds	r0, r4, #0
  2ed794:	bd10      	pop	{r4, pc}
  2ed796:	46c0      	nop			(mov r8, r8)
  2ed798:	0038640c 	.word	0x0038640c
  2ed79c:	0000311c 	.word	0x0000311c
  2ed7a0:	000012d4 	.word	0x000012d4
