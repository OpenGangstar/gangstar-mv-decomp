/* _ZN14ScriptCommands15StoryWaitEscape5cleanEv
 * ScriptCommands::StoryWaitEscape::clean()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48303
 * Address: 0x002f28c9  Size: 0x40
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48303
 * Status: analysis listing
 */

002f28c8 <_ZN14ScriptCommands15StoryWaitEscape5cleanEv>:
  2f28c8:	b570      	push	{r4, r5, r6, lr}
  2f28ca:	f7db fa45 	bl	2cdd58 <_ZN12StoryManager11getInstanceEv>
  2f28ce:	f7db fa4d 	bl	2cdd6c <_ZNK12StoryManager13getEscapeListEv>
  2f28d2:	6804      	ldr	r4, [r0, #0]
  2f28d4:	f7db fa40 	bl	2cdd58 <_ZN12StoryManager11getInstanceEv>
  2f28d8:	f7db fa48 	bl	2cdd6c <_ZNK12StoryManager13getEscapeListEv>
  2f28dc:	6846      	ldr	r6, [r0, #4]
  2f28de:	42b4      	cmp	r4, r6
  2f28e0:	d00d      	beq.n	2f28fe <_ZN14ScriptCommands15StoryWaitEscape5cleanEv+0x36>
  2f28e2:	6825      	ldr	r5, [r4, #0]
  2f28e4:	2101      	movs	r1, #1
  2f28e6:	4249      	negs	r1, r1
  2f28e8:	1c28      	adds	r0, r5, #0
  2f28ea:	f7af f9f1 	bl	2a1cd0 <_ZN11LevelObject13showHighlightEi>
  2f28ee:	3408      	adds	r4, #8
  2f28f0:	1c28      	adds	r0, r5, #0
  2f28f2:	2100      	movs	r1, #0
  2f28f4:	2201      	movs	r2, #1
  2f28f6:	f7c4 f821 	bl	2b693c <_ZN11CHudManager16displayOnMinimapEP11LevelObjectbb>
  2f28fa:	42b4      	cmp	r4, r6
  2f28fc:	d1f1      	bne.n	2f28e2 <_ZN14ScriptCommands15StoryWaitEscape5cleanEv+0x1a>
  2f28fe:	f7db fa2b 	bl	2cdd58 <_ZN12StoryManager11getInstanceEv>
  2f2902:	f7db fdfb 	bl	2ce4fc <_ZN12StoryManager15clearEscapeListEv>
  2f2906:	bd70      	pop	{r4, r5, r6, pc}
