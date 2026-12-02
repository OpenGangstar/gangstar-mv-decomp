/* _ZN33MissionConditionPhotographQuicklyC2EP11LevelObjecti
 * MissionConditionPhotographQuickly::MissionConditionPhotographQuickly(LevelObject*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59983
 * Address: 0x002e626d  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:MissionConditionPhotographQuickly
 * Source file candidate: MissionConditionPhotographQuickly.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59983
 * Status: analysis listing
 */

002e626c <_ZN33MissionConditionPhotographQuicklyC2EP11LevelObjecti>:
  2e626c:	b510      	push	{r4, lr}
  2e626e:	4b09      	ldr	r3, [pc, #36]	(2e6294 <_ZN33MissionConditionPhotographQuicklyC2EP11LevelObjecti+0x28>)
  2e6270:	1c04      	adds	r4, r0, #0
  2e6272:	4809      	ldr	r0, [pc, #36]	(2e6298 <_ZN33MissionConditionPhotographQuicklyC2EP11LevelObjecti+0x2c>)
  2e6274:	6062      	str	r2, [r4, #4]
  2e6276:	2200      	movs	r2, #0
  2e6278:	7222      	strb	r2, [r4, #8]
  2e627a:	447b      	add	r3, pc
  2e627c:	4a07      	ldr	r2, [pc, #28]	(2e629c <_ZN33MissionConditionPhotographQuicklyC2EP11LevelObjecti+0x30>)
  2e627e:	5818      	ldr	r0, [r3, r0]
  2e6280:	60e1      	str	r1, [r4, #12]
  2e6282:	589b      	ldr	r3, [r3, r2]
  2e6284:	3008      	adds	r0, #8
  2e6286:	6020      	str	r0, [r4, #0]
  2e6288:	6818      	ldr	r0, [r3, #0]
  2e628a:	f045 f9e3 	bl	32b654 <_ZN6Player14addPhotoTargetEP11LevelObject>
  2e628e:	1c20      	adds	r0, r4, #0
  2e6290:	bd10      	pop	{r4, pc}
  2e6292:	46c0      	nop			(mov r8, r8)
  2e6294:	0038d90a 	.word	0x0038d90a
  2e6298:	000029b4 	.word	0x000029b4
  2e629c:	00002844 	.word	0x00002844
