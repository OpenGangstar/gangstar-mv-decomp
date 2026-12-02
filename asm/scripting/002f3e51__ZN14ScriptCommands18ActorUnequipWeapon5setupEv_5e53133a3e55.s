/* _ZN14ScriptCommands18ActorUnequipWeapon5setupEv
 * ScriptCommands::ActorUnequipWeapon::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68876
 * Address: 0x002f3e51  Size: 0x2e
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68876
 * Status: analysis listing
 */

002f3e50 <_ZN14ScriptCommands18ActorUnequipWeapon5setupEv>:
  2f3e50:	b510      	push	{r4, lr}
  2f3e52:	1c03      	adds	r3, r0, #0
  2f3e54:	6959      	ldr	r1, [r3, #20]
  2f3e56:	6840      	ldr	r0, [r0, #4]
  2f3e58:	f7f4 f80e 	bl	2e7e78 <_ZNK6Script10findObjectEPKc>
  2f3e5c:	1c04      	adds	r4, r0, #0
  2f3e5e:	f018 faf7 	bl	30c450 <_ZNK9Character8isPlayerEv>
  2f3e62:	2800      	cmp	r0, #0
  2f3e64:	d104      	bne.n	2f3e70 <_ZN14ScriptCommands18ActorUnequipWeapon5setupEv+0x20>
  2f3e66:	1c20      	adds	r0, r4, #0
  2f3e68:	2101      	movs	r1, #1
  2f3e6a:	f023 fb37 	bl	3174dc <_ZN9Character12changeWeaponEi>
  2f3e6e:	bd10      	pop	{r4, pc}
  2f3e70:	6822      	ldr	r2, [r4, #0]
  2f3e72:	23f8      	movs	r3, #248
  2f3e74:	1c20      	adds	r0, r4, #0
  2f3e76:	58d3      	ldr	r3, [r2, r3]
  2f3e78:	2101      	movs	r1, #1
  2f3e7a:	4798      	blx	r3
  2f3e7c:	e7f7      	b.n	2f3e6e <_ZN14ScriptCommands18ActorUnequipWeapon5setupEv+0x1e>
