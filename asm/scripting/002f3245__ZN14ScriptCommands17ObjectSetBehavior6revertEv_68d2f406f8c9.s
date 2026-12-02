/* _ZN14ScriptCommands17ObjectSetBehavior6revertEv
 * ScriptCommands::ObjectSetBehavior::revert()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48515
 * Address: 0x002f3245  Size: 0x4e
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48515
 * Status: analysis listing
 */

002f3244 <_ZN14ScriptCommands17ObjectSetBehavior6revertEv>:
  2f3244:	b570      	push	{r4, r5, r6, lr}
  2f3246:	1c04      	adds	r4, r0, #0
  2f3248:	69a1      	ldr	r1, [r4, #24]
  2f324a:	6840      	ldr	r0, [r0, #4]
  2f324c:	f7f4 fe14 	bl	2e7e78 <_ZNK6Script10findObjectEPKc>
  2f3250:	1c05      	adds	r5, r0, #0
  2f3252:	f7aa faf5 	bl	29d840 <_ZN17GameObjectManager11isCharacterEPK11LevelObject>
  2f3256:	2800      	cmp	r0, #0
  2f3258:	d00b      	beq.n	2f3272 <_ZN14ScriptCommands17ObjectSetBehavior6revertEv+0x2e>
  2f325a:	682a      	ldr	r2, [r5, #0]
  2f325c:	23b6      	movs	r3, #182
  2f325e:	005b      	lsls	r3, r3, #1
  2f3260:	58d3      	ldr	r3, [r2, r3]
  2f3262:	1c28      	adds	r0, r5, #0
  2f3264:	4798      	blx	r3
  2f3266:	2800      	cmp	r0, #0
  2f3268:	d002      	beq.n	2f3270 <_ZN14ScriptCommands17ObjectSetBehavior6revertEv+0x2c>
  2f326a:	69e1      	ldr	r1, [r4, #28]
  2f326c:	f7d4 ff7e 	bl	2c816c <_ZN12AIController11setBehaviorEPK8Behavior>
  2f3270:	bd70      	pop	{r4, r5, r6, pc}
  2f3272:	1c28      	adds	r0, r5, #0
  2f3274:	f7aa fa7e 	bl	29d774 <_ZN17GameObjectManager9isVehicleEPK11LevelObject>
  2f3278:	2800      	cmp	r0, #0
  2f327a:	d0f9      	beq.n	2f3270 <_ZN14ScriptCommands17ObjectSetBehavior6revertEv+0x2c>
  2f327c:	23a0      	movs	r3, #160
  2f327e:	009b      	lsls	r3, r3, #2
  2f3280:	58e8      	ldr	r0, [r5, r3]
  2f3282:	2800      	cmp	r0, #0
  2f3284:	d0f4      	beq.n	2f3270 <_ZN14ScriptCommands17ObjectSetBehavior6revertEv+0x2c>
  2f3286:	6802      	ldr	r2, [r0, #0]
  2f3288:	23b6      	movs	r3, #182
  2f328a:	005b      	lsls	r3, r3, #1
  2f328c:	58d3      	ldr	r3, [r2, r3]
  2f328e:	4798      	blx	r3
  2f3290:	e7e9      	b.n	2f3266 <_ZN14ScriptCommands17ObjectSetBehavior6revertEv+0x22>
