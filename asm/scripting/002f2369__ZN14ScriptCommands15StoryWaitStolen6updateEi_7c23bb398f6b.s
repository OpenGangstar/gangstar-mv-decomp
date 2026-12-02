/* _ZN14ScriptCommands15StoryWaitStolen6updateEi
 * ScriptCommands::StoryWaitStolen::update(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46059
 * Address: 0x002f2369  Size: 0x78
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46059
 * Status: analysis listing
 */

002f2368 <_ZN14ScriptCommands15StoryWaitStolen6updateEi>:
  2f2368:	b570      	push	{r4, r5, r6, lr}
  2f236a:	6842      	ldr	r2, [r0, #4]
  2f236c:	4b1a      	ldr	r3, [pc, #104]	(2f23d8 <_ZN14ScriptCommands15StoryWaitStolen6updateEi+0x70>)
  2f236e:	6954      	ldr	r4, [r2, #20]
  2f2370:	4a1a      	ldr	r2, [pc, #104]	(2f23dc <_ZN14ScriptCommands15StoryWaitStolen6updateEi+0x74>)
  2f2372:	447b      	add	r3, pc
  2f2374:	589d      	ldr	r5, [r3, r2]
  2f2376:	6828      	ldr	r0, [r5, #0]
  2f2378:	6803      	ldr	r3, [r0, #0]
  2f237a:	6c5b      	ldr	r3, [r3, #68]
  2f237c:	4798      	blx	r3
  2f237e:	2800      	cmp	r0, #0
  2f2380:	d01f      	beq.n	2f23c2 <_ZN14ScriptCommands15StoryWaitStolen6updateEi+0x5a>
  2f2382:	6828      	ldr	r0, [r5, #0]
  2f2384:	6803      	ldr	r3, [r0, #0]
  2f2386:	6c5b      	ldr	r3, [r3, #68]
  2f2388:	4798      	blx	r3
  2f238a:	69c3      	ldr	r3, [r0, #28]
  2f238c:	2b00      	cmp	r3, #0
  2f238e:	d018      	beq.n	2f23c2 <_ZN14ScriptCommands15StoryWaitStolen6updateEi+0x5a>
  2f2390:	6828      	ldr	r0, [r5, #0]
  2f2392:	6803      	ldr	r3, [r0, #0]
  2f2394:	6c5b      	ldr	r3, [r3, #68]
  2f2396:	4798      	blx	r3
  2f2398:	69e1      	ldr	r1, [r4, #28]
  2f239a:	69c0      	ldr	r0, [r0, #28]
  2f239c:	f78c ea5e 	blx	27e85c <_stack+0x1fe85c>
  2f23a0:	2800      	cmp	r0, #0
  2f23a2:	d10e      	bne.n	2f23c2 <_ZN14ScriptCommands15StoryWaitStolen6updateEi+0x5a>
  2f23a4:	2101      	movs	r1, #1
  2f23a6:	1c20      	adds	r0, r4, #0
  2f23a8:	4249      	negs	r1, r1
  2f23aa:	f7af fc91 	bl	2a1cd0 <_ZN11LevelObject13showHighlightEi>
  2f23ae:	1c20      	adds	r0, r4, #0
  2f23b0:	2100      	movs	r1, #0
  2f23b2:	2201      	movs	r2, #1
  2f23b4:	f7c4 fac2 	bl	2b693c <_ZN11CHudManager16displayOnMinimapEP11LevelObjectbb>
  2f23b8:	6828      	ldr	r0, [r5, #0]
  2f23ba:	3004      	adds	r0, #4
  2f23bc:	f01a fa48 	bl	30c850 <_ZNK9Character17isSeatedInVehicleEv>
  2f23c0:	e009      	b.n	2f23d6 <_ZN14ScriptCommands15StoryWaitStolen6updateEi+0x6e>
  2f23c2:	1c20      	adds	r0, r4, #0
  2f23c4:	2101      	movs	r1, #1
  2f23c6:	f7af fc83 	bl	2a1cd0 <_ZN11LevelObject13showHighlightEi>
  2f23ca:	1c20      	adds	r0, r4, #0
  2f23cc:	2101      	movs	r1, #1
  2f23ce:	2201      	movs	r2, #1
  2f23d0:	f7c4 fab4 	bl	2b693c <_ZN11CHudManager16displayOnMinimapEP11LevelObjectbb>
  2f23d4:	2000      	movs	r0, #0
  2f23d6:	bd70      	pop	{r4, r5, r6, pc}
  2f23d8:	00381812 	.word	0x00381812
  2f23dc:	00002844 	.word	0x00002844
