/* _ZN14ScriptCommands14ActorSetWeapon5setupEv
 * ScriptCommands::ActorSetWeapon::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52655
 * Address: 0x002f4365  Size: 0x74
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52655
 * Status: analysis listing
 */

002f4364 <_ZN14ScriptCommands14ActorSetWeapon5setupEv>:
  2f4364:	b570      	push	{r4, r5, r6, lr}
  2f4366:	1c04      	adds	r4, r0, #0
  2f4368:	69a1      	ldr	r1, [r4, #24]
  2f436a:	6840      	ldr	r0, [r0, #4]
  2f436c:	f7f3 fd84 	bl	2e7e78 <_ZNK6Script10findObjectEPKc>
  2f4370:	6802      	ldr	r2, [r0, #0]
  2f4372:	239e      	movs	r3, #158
  2f4374:	005b      	lsls	r3, r3, #1
  2f4376:	58d3      	ldr	r3, [r2, r3]
  2f4378:	1c06      	adds	r6, r0, #0
  2f437a:	4798      	blx	r3
  2f437c:	f7d1 f8d2 	bl	2c5524 <_ZNK6Weapon13getWeaponTypeEv>
  2f4380:	4d13      	ldr	r5, [pc, #76]	(2f43d0 <_ZN14ScriptCommands14ActorSetWeapon5setupEv+0x6c>)
  2f4382:	69e2      	ldr	r2, [r4, #28]
  2f4384:	6220      	str	r0, [r4, #32]
  2f4386:	447d      	add	r5, pc
  2f4388:	2a00      	cmp	r2, #0
  2f438a:	dc1a      	bgt.n	2f43c2 <_ZN14ScriptCommands14ActorSetWeapon5setupEv+0x5e>
  2f438c:	2a00      	cmp	r2, #0
  2f438e:	d005      	beq.n	2f439c <_ZN14ScriptCommands14ActorSetWeapon5setupEv+0x38>
  2f4390:	4252      	negs	r2, r2
  2f4392:	1c20      	adds	r0, r4, #0
  2f4394:	1c31      	adds	r1, r6, #0
  2f4396:	f7ff ffaf 	bl	2f42f8 <_ZN14ScriptCommands14ActorSetWeapon12removeWeaponEP9Characteri>
  2f439a:	bd70      	pop	{r4, r5, r6, pc}
  2f439c:	1c31      	adds	r1, r6, #0
  2f439e:	1c20      	adds	r0, r4, #0
  2f43a0:	2201      	movs	r2, #1
  2f43a2:	2301      	movs	r3, #1
  2f43a4:	f7ff fede 	bl	2f4164 <_ZN14ScriptCommands14ActorSetWeapon9setWeaponEP9Characterib>
  2f43a8:	4b0a      	ldr	r3, [pc, #40]	(2f43d4 <_ZN14ScriptCommands14ActorSetWeapon5setupEv+0x70>)
  2f43aa:	1f30      	subs	r0, r6, #4
  2f43ac:	6802      	ldr	r2, [r0, #0]
  2f43ae:	58eb      	ldr	r3, [r5, r3]
  2f43b0:	681c      	ldr	r4, [r3, #0]
  2f43b2:	2390      	movs	r3, #144
  2f43b4:	58d3      	ldr	r3, [r2, r3]
  2f43b6:	4798      	blx	r3
  2f43b8:	1c01      	adds	r1, r0, #0
  2f43ba:	1c20      	adds	r0, r4, #0
  2f43bc:	f7d3 fe54 	bl	2c8068 <_ZN13WeaponManager14lockAllWeaponsER11WeaponInfos>
  2f43c0:	e7eb      	b.n	2f439a <_ZN14ScriptCommands14ActorSetWeapon5setupEv+0x36>
  2f43c2:	1c20      	adds	r0, r4, #0
  2f43c4:	1c31      	adds	r1, r6, #0
  2f43c6:	2301      	movs	r3, #1
  2f43c8:	f7ff fecc 	bl	2f4164 <_ZN14ScriptCommands14ActorSetWeapon9setWeaponEP9Characterib>
  2f43cc:	e7e5      	b.n	2f439a <_ZN14ScriptCommands14ActorSetWeapon5setupEv+0x36>
  2f43ce:	46c0      	nop			(mov r8, r8)
  2f43d0:	0037f7fe 	.word	0x0037f7fe
  2f43d4:	00001224 	.word	0x00001224
