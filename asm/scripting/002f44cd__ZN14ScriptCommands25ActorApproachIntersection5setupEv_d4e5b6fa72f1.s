/* _ZN14ScriptCommands25ActorApproachIntersection5setupEv
 * ScriptCommands::ActorApproachIntersection::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53258
 * Address: 0x002f44cd  Size: 0x4a
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53258
 * Status: analysis listing
 */

002f44cc <_ZN14ScriptCommands25ActorApproachIntersection5setupEv>:
  2f44cc:	b510      	push	{r4, lr}
  2f44ce:	1c03      	adds	r3, r0, #0
  2f44d0:	6959      	ldr	r1, [r3, #20]
  2f44d2:	6840      	ldr	r0, [r0, #4]
  2f44d4:	f7f3 fcd0 	bl	2e7e78 <_ZNK6Script10findObjectEPKc>
  2f44d8:	6802      	ldr	r2, [r0, #0]
  2f44da:	2386      	movs	r3, #134
  2f44dc:	005b      	lsls	r3, r3, #1
  2f44de:	58d3      	ldr	r3, [r2, r3]
  2f44e0:	1c04      	adds	r4, r0, #0
  2f44e2:	4798      	blx	r3
  2f44e4:	6802      	ldr	r2, [r0, #0]
  2f44e6:	238c      	movs	r3, #140
  2f44e8:	58d3      	ldr	r3, [r2, r3]
  2f44ea:	4798      	blx	r3
  2f44ec:	2100      	movs	r1, #0
  2f44ee:	f78a e9a4 	blx	27e838 <_stack+0x1fe838>
  2f44f2:	2800      	cmp	r0, #0
  2f44f4:	d104      	bne.n	2f4500 <_ZN14ScriptCommands25ActorApproachIntersection5setupEv+0x34>
  2f44f6:	f037 ffb1 	bl	32c45c <_ZN9SpawnZone16GetChasedVehicleEv>
  2f44fa:	2800      	cmp	r0, #0
  2f44fc:	d004      	beq.n	2f4508 <_ZN14ScriptCommands25ActorApproachIntersection5setupEv+0x3c>
  2f44fe:	bd10      	pop	{r4, pc}
  2f4500:	1c20      	adds	r0, r4, #0
  2f4502:	f01b fb01 	bl	30fb08 <_ZN9Character10slowToStopEv>
  2f4506:	e7fa      	b.n	2f44fe <_ZN14ScriptCommands25ActorApproachIntersection5setupEv+0x32>
  2f4508:	6823      	ldr	r3, [r4, #0]
  2f450a:	1c20      	adds	r0, r4, #0
  2f450c:	2155      	movs	r1, #85
  2f450e:	6b9b      	ldr	r3, [r3, #56]
  2f4510:	2200      	movs	r2, #0
  2f4512:	4798      	blx	r3
  2f4514:	e7f3      	b.n	2f44fe <_ZN14ScriptCommands25ActorApproachIntersection5setupEv+0x32>
