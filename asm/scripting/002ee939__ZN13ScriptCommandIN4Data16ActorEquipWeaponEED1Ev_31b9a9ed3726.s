/* _ZN13ScriptCommandIN4Data16ActorEquipWeaponEED1Ev
 * ScriptCommand<Data::ActorEquipWeapon>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57637
 * Address: 0x002ee939  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57637
 * Status: analysis listing
 */

002ee938 <_ZN13ScriptCommandIN4Data16ActorEquipWeaponEED1Ev>:
  2ee938:	b510      	push	{r4, lr}
  2ee93a:	4b09      	ldr	r3, [pc, #36]	(2ee960 <_ZN13ScriptCommandIN4Data16ActorEquipWeaponEED1Ev+0x28>)
  2ee93c:	4a09      	ldr	r2, [pc, #36]	(2ee964 <_ZN13ScriptCommandIN4Data16ActorEquipWeaponEED1Ev+0x2c>)
  2ee93e:	1c04      	adds	r4, r0, #0
  2ee940:	447b      	add	r3, pc
  2ee942:	589a      	ldr	r2, [r3, r2]
  2ee944:	3208      	adds	r2, #8
  2ee946:	6002      	str	r2, [r0, #0]
  2ee948:	4a07      	ldr	r2, [pc, #28]	(2ee968 <_ZN13ScriptCommandIN4Data16ActorEquipWeaponEED1Ev+0x30>)
  2ee94a:	589a      	ldr	r2, [r3, r2]
  2ee94c:	3208      	adds	r2, #8
  2ee94e:	6082      	str	r2, [r0, #8]
  2ee950:	6940      	ldr	r0, [r0, #20]
  2ee952:	2800      	cmp	r0, #0
  2ee954:	d001      	beq.n	2ee95a <_ZN13ScriptCommandIN4Data16ActorEquipWeaponEED1Ev+0x22>
  2ee956:	f792 fd5f 	bl	281418 <_ZdaPv>
  2ee95a:	1c20      	adds	r0, r4, #0
  2ee95c:	bd10      	pop	{r4, pc}
  2ee95e:	46c0      	nop			(mov r8, r8)
  2ee960:	00385244 	.word	0x00385244
  2ee964:	00000af4 	.word	0x00000af4
  2ee968:	00003110 	.word	0x00003110
