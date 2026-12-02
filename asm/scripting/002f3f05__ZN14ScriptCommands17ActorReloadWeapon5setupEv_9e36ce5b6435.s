/* _ZN14ScriptCommands17ActorReloadWeapon5setupEv
 * ScriptCommands::ActorReloadWeapon::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60172
 * Address: 0x002f3f05  Size: 0x3c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60172
 * Status: analysis listing
 */

002f3f04 <_ZN14ScriptCommands17ActorReloadWeapon5setupEv>:
  2f3f04:	b570      	push	{r4, r5, r6, lr}
  2f3f06:	1c03      	adds	r3, r0, #0
  2f3f08:	6959      	ldr	r1, [r3, #20]
  2f3f0a:	6840      	ldr	r0, [r0, #4]
  2f3f0c:	f7f3 ffb4 	bl	2e7e78 <_ZNK6Script10findObjectEPKc>
  2f3f10:	6803      	ldr	r3, [r0, #0]
  2f3f12:	259e      	movs	r5, #158
  2f3f14:	006d      	lsls	r5, r5, #1
  2f3f16:	595b      	ldr	r3, [r3, r5]
  2f3f18:	1c04      	adds	r4, r0, #0
  2f3f1a:	4798      	blx	r3
  2f3f1c:	2800      	cmp	r0, #0
  2f3f1e:	d00e      	beq.n	2f3f3e <_ZN14ScriptCommands17ActorReloadWeapon5setupEv+0x3a>
  2f3f20:	6823      	ldr	r3, [r4, #0]
  2f3f22:	1c20      	adds	r0, r4, #0
  2f3f24:	595b      	ldr	r3, [r3, r5]
  2f3f26:	4798      	blx	r3
  2f3f28:	6822      	ldr	r2, [r4, #0]
  2f3f2a:	23a0      	movs	r3, #160
  2f3f2c:	005b      	lsls	r3, r3, #1
  2f3f2e:	1c05      	adds	r5, r0, #0
  2f3f30:	58d3      	ldr	r3, [r2, r3]
  2f3f32:	1c20      	adds	r0, r4, #0
  2f3f34:	4798      	blx	r3
  2f3f36:	1c01      	adds	r1, r0, #0
  2f3f38:	1c28      	adds	r0, r5, #0
  2f3f3a:	f7d1 fda5 	bl	2c5a88 <_ZN6Weapon6reloadEP11WeaponInfos>
  2f3f3e:	bd70      	pop	{r4, r5, r6, pc}
