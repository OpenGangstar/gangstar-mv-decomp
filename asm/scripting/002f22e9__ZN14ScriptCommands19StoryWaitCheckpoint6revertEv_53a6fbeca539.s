/* _ZN14ScriptCommands19StoryWaitCheckpoint6revertEv
 * ScriptCommands::StoryWaitCheckpoint::revert()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68014
 * Address: 0x002f22e9  Size: 0x44
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68014
 * Status: analysis listing
 */

002f22e8 <_ZN14ScriptCommands19StoryWaitCheckpoint6revertEv>:
  2f22e8:	b570      	push	{r4, r5, r6, lr}
  2f22ea:	1c05      	adds	r5, r0, #0
  2f22ec:	6969      	ldr	r1, [r5, #20]
  2f22ee:	6840      	ldr	r0, [r0, #4]
  2f22f0:	f7f5 fdc2 	bl	2e7e78 <_ZNK6Script10findObjectEPKc>
  2f22f4:	4c0b      	ldr	r4, [pc, #44]	(2f2324 <_ZN14ScriptCommands19StoryWaitCheckpoint6revertEv+0x3c>)
  2f22f6:	4b0c      	ldr	r3, [pc, #48]	(2f2328 <_ZN14ScriptCommands19StoryWaitCheckpoint6revertEv+0x40>)
  2f22f8:	447c      	add	r4, pc
  2f22fa:	58e2      	ldr	r2, [r4, r3]
  2f22fc:	2324      	movs	r3, #36
  2f22fe:	5cc3      	ldrb	r3, [r0, r3]
  2f2300:	56d3      	ldrsb	r3, [r2, r3]
  2f2302:	2b16      	cmp	r3, #22
  2f2304:	d00d      	beq.n	2f2322 <_ZN14ScriptCommands19StoryWaitCheckpoint6revertEv+0x3a>
  2f2306:	6969      	ldr	r1, [r5, #20]
  2f2308:	6868      	ldr	r0, [r5, #4]
  2f230a:	f7f5 fdb5 	bl	2e7e78 <_ZNK6Script10findObjectEPKc>
  2f230e:	6802      	ldr	r2, [r0, #0]
  2f2310:	23ac      	movs	r3, #172
  2f2312:	1c04      	adds	r4, r0, #0
  2f2314:	58d3      	ldr	r3, [r2, r3]
  2f2316:	4798      	blx	r3
  2f2318:	1c20      	adds	r0, r4, #0
  2f231a:	2100      	movs	r1, #0
  2f231c:	2201      	movs	r2, #1
  2f231e:	f7c4 fb0d 	bl	2b693c <_ZN11CHudManager16displayOnMinimapEP11LevelObjectbb>
  2f2322:	bd70      	pop	{r4, r5, r6, pc}
  2f2324:	0038188c 	.word	0x0038188c
  2f2328:	000005a4 	.word	0x000005a4
