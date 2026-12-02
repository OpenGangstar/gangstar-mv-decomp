/* _ZN14ScriptCommands17ObjectSetBehavior5setupEv
 * ScriptCommands::ObjectSetBehavior::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55551
 * Address: 0x002f3349  Size: 0x66
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55551
 * Status: analysis listing
 */

002f3348 <_ZN14ScriptCommands17ObjectSetBehavior5setupEv>:
  2f3348:	b570      	push	{r4, r5, r6, lr}
  2f334a:	1c04      	adds	r4, r0, #0
  2f334c:	69a1      	ldr	r1, [r4, #24]
  2f334e:	6840      	ldr	r0, [r0, #4]
  2f3350:	f7f4 fd92 	bl	2e7e78 <_ZNK6Script10findObjectEPKc>
  2f3354:	1c05      	adds	r5, r0, #0
  2f3356:	f7aa fa73 	bl	29d840 <_ZN17GameObjectManager11isCharacterEPK11LevelObject>
  2f335a:	2800      	cmp	r0, #0
  2f335c:	d016      	beq.n	2f338c <_ZN14ScriptCommands17ObjectSetBehavior5setupEv+0x44>
  2f335e:	682a      	ldr	r2, [r5, #0]
  2f3360:	23b6      	movs	r3, #182
  2f3362:	005b      	lsls	r3, r3, #1
  2f3364:	1c28      	adds	r0, r5, #0
  2f3366:	58d3      	ldr	r3, [r2, r3]
  2f3368:	4798      	blx	r3
  2f336a:	1c05      	adds	r5, r0, #0
  2f336c:	2d00      	cmp	r5, #0
  2f336e:	d00c      	beq.n	2f338a <_ZN14ScriptCommands17ObjectSetBehavior5setupEv+0x42>
  2f3370:	1c28      	adds	r0, r5, #0
  2f3372:	f7d4 fefd 	bl	2c8170 <_ZNK12AIController11getBehaviorEv>
  2f3376:	61e0      	str	r0, [r4, #28]
  2f3378:	f7d5 fe5a 	bl	2c9030 <_ZN15BehaviorManager11getInstanceEv>
  2f337c:	6921      	ldr	r1, [r4, #16]
  2f337e:	f7d5 fe61 	bl	2c9044 <_ZNK15BehaviorManager11getBehaviorEi>
  2f3382:	1c01      	adds	r1, r0, #0
  2f3384:	1c28      	adds	r0, r5, #0
  2f3386:	f7d4 fef1 	bl	2c816c <_ZN12AIController11setBehaviorEPK8Behavior>
  2f338a:	bd70      	pop	{r4, r5, r6, pc}
  2f338c:	1c28      	adds	r0, r5, #0
  2f338e:	f7aa f9f1 	bl	29d774 <_ZN17GameObjectManager9isVehicleEPK11LevelObject>
  2f3392:	2800      	cmp	r0, #0
  2f3394:	d0f9      	beq.n	2f338a <_ZN14ScriptCommands17ObjectSetBehavior5setupEv+0x42>
  2f3396:	23a0      	movs	r3, #160
  2f3398:	009b      	lsls	r3, r3, #2
  2f339a:	58e8      	ldr	r0, [r5, r3]
  2f339c:	2800      	cmp	r0, #0
  2f339e:	d0f4      	beq.n	2f338a <_ZN14ScriptCommands17ObjectSetBehavior5setupEv+0x42>
  2f33a0:	6802      	ldr	r2, [r0, #0]
  2f33a2:	23b6      	movs	r3, #182
  2f33a4:	005b      	lsls	r3, r3, #1
  2f33a6:	58d3      	ldr	r3, [r2, r3]
  2f33a8:	4798      	blx	r3
  2f33aa:	1c05      	adds	r5, r0, #0
  2f33ac:	e7de      	b.n	2f336c <_ZN14ScriptCommands17ObjectSetBehavior5setupEv+0x24>
