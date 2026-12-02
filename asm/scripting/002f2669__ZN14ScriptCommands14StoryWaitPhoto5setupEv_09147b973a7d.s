/* _ZN14ScriptCommands14StoryWaitPhoto5setupEv
 * ScriptCommands::StoryWaitPhoto::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55936
 * Address: 0x002f2669  Size: 0x50
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55936
 * Status: analysis listing
 */

002f2668 <_ZN14ScriptCommands14StoryWaitPhoto5setupEv>:
  2f2668:	b570      	push	{r4, r5, r6, lr}
  2f266a:	1c04      	adds	r4, r0, #0
  2f266c:	6961      	ldr	r1, [r4, #20]
  2f266e:	6840      	ldr	r0, [r0, #4]
  2f2670:	f7f5 fc02 	bl	2e7e78 <_ZNK6Script10findObjectEPKc>
  2f2674:	6863      	ldr	r3, [r4, #4]
  2f2676:	1c06      	adds	r6, r0, #0
  2f2678:	2100      	movs	r1, #0
  2f267a:	6158      	str	r0, [r3, #20]
  2f267c:	f7af fb28 	bl	2a1cd0 <_ZN11LevelObject13showHighlightEi>
  2f2680:	4d0b      	ldr	r5, [pc, #44]	(2f26b0 <_ZN14ScriptCommands14StoryWaitPhoto5setupEv+0x48>)
  2f2682:	1c30      	adds	r0, r6, #0
  2f2684:	2101      	movs	r1, #1
  2f2686:	2201      	movs	r2, #1
  2f2688:	f7c4 f958 	bl	2b693c <_ZN11CHudManager16displayOnMinimapEP11LevelObjectbb>
  2f268c:	4b09      	ldr	r3, [pc, #36]	(2f26b4 <_ZN14ScriptCommands14StoryWaitPhoto5setupEv+0x4c>)
  2f268e:	447d      	add	r5, pc
  2f2690:	58eb      	ldr	r3, [r5, r3]
  2f2692:	6818      	ldr	r0, [r3, #0]
  2f2694:	6803      	ldr	r3, [r0, #0]
  2f2696:	6c9b      	ldr	r3, [r3, #72]
  2f2698:	4798      	blx	r3
  2f269a:	f7d2 ff4b 	bl	2c5534 <_ZNK6Weapon7getClipEv>
  2f269e:	2200      	movs	r2, #0
  2f26a0:	2320      	movs	r3, #32
  2f26a2:	54e2      	strb	r2, [r4, r3]
  2f26a4:	23fa      	movs	r3, #250
  2f26a6:	00db      	lsls	r3, r3, #3
  2f26a8:	61e0      	str	r0, [r4, #28]
  2f26aa:	61a3      	str	r3, [r4, #24]
  2f26ac:	bd70      	pop	{r4, r5, r6, pc}
  2f26ae:	46c0      	nop			(mov r8, r8)
  2f26b0:	003814f6 	.word	0x003814f6
  2f26b4:	00002844 	.word	0x00002844
