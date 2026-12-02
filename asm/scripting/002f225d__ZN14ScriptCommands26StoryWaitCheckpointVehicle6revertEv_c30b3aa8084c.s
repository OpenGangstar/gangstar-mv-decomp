/* _ZN14ScriptCommands26StoryWaitCheckpointVehicle6revertEv
 * ScriptCommands::StoryWaitCheckpointVehicle::revert()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64978
 * Address: 0x002f225d  Size: 0x44
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64978
 * Status: analysis listing
 */

002f225c <_ZN14ScriptCommands26StoryWaitCheckpointVehicle6revertEv>:
  2f225c:	b570      	push	{r4, r5, r6, lr}
  2f225e:	1c05      	adds	r5, r0, #0
  2f2260:	6969      	ldr	r1, [r5, #20]
  2f2262:	6840      	ldr	r0, [r0, #4]
  2f2264:	f7f5 fe08 	bl	2e7e78 <_ZNK6Script10findObjectEPKc>
  2f2268:	4c0b      	ldr	r4, [pc, #44]	(2f2298 <_ZN14ScriptCommands26StoryWaitCheckpointVehicle6revertEv+0x3c>)
  2f226a:	4b0c      	ldr	r3, [pc, #48]	(2f229c <_ZN14ScriptCommands26StoryWaitCheckpointVehicle6revertEv+0x40>)
  2f226c:	447c      	add	r4, pc
  2f226e:	58e2      	ldr	r2, [r4, r3]
  2f2270:	2324      	movs	r3, #36
  2f2272:	5cc3      	ldrb	r3, [r0, r3]
  2f2274:	56d3      	ldrsb	r3, [r2, r3]
  2f2276:	2b16      	cmp	r3, #22
  2f2278:	d00d      	beq.n	2f2296 <_ZN14ScriptCommands26StoryWaitCheckpointVehicle6revertEv+0x3a>
  2f227a:	6969      	ldr	r1, [r5, #20]
  2f227c:	6868      	ldr	r0, [r5, #4]
  2f227e:	f7f5 fdfb 	bl	2e7e78 <_ZNK6Script10findObjectEPKc>
  2f2282:	6802      	ldr	r2, [r0, #0]
  2f2284:	23ac      	movs	r3, #172
  2f2286:	1c04      	adds	r4, r0, #0
  2f2288:	58d3      	ldr	r3, [r2, r3]
  2f228a:	4798      	blx	r3
  2f228c:	1c20      	adds	r0, r4, #0
  2f228e:	2100      	movs	r1, #0
  2f2290:	2201      	movs	r2, #1
  2f2292:	f7c4 fb53 	bl	2b693c <_ZN11CHudManager16displayOnMinimapEP11LevelObjectbb>
  2f2296:	bd70      	pop	{r4, r5, r6, pc}
  2f2298:	00381918 	.word	0x00381918
  2f229c:	000005a4 	.word	0x000005a4
