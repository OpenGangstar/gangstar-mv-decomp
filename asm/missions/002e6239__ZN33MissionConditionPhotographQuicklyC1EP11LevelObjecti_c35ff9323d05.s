/* _ZN33MissionConditionPhotographQuicklyC1EP11LevelObjecti
 * MissionConditionPhotographQuickly::MissionConditionPhotographQuickly(LevelObject*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54247
 * Address: 0x002e6239  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:MissionConditionPhotographQuickly
 * Source file candidate: MissionConditionPhotographQuickly.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54247
 * Status: analysis listing
 */

002e6238 <_ZN33MissionConditionPhotographQuicklyC1EP11LevelObjecti>:
  2e6238:	b510      	push	{r4, lr}
  2e623a:	4b09      	ldr	r3, [pc, #36]	(2e6260 <_ZN33MissionConditionPhotographQuicklyC1EP11LevelObjecti+0x28>)
  2e623c:	1c04      	adds	r4, r0, #0
  2e623e:	4809      	ldr	r0, [pc, #36]	(2e6264 <_ZN33MissionConditionPhotographQuicklyC1EP11LevelObjecti+0x2c>)
  2e6240:	6062      	str	r2, [r4, #4]
  2e6242:	2200      	movs	r2, #0
  2e6244:	7222      	strb	r2, [r4, #8]
  2e6246:	447b      	add	r3, pc
  2e6248:	4a07      	ldr	r2, [pc, #28]	(2e6268 <_ZN33MissionConditionPhotographQuicklyC1EP11LevelObjecti+0x30>)
  2e624a:	5818      	ldr	r0, [r3, r0]
  2e624c:	60e1      	str	r1, [r4, #12]
  2e624e:	589b      	ldr	r3, [r3, r2]
  2e6250:	3008      	adds	r0, #8
  2e6252:	6020      	str	r0, [r4, #0]
  2e6254:	6818      	ldr	r0, [r3, #0]
  2e6256:	f045 f9fd 	bl	32b654 <_ZN6Player14addPhotoTargetEP11LevelObject>
  2e625a:	1c20      	adds	r0, r4, #0
  2e625c:	bd10      	pop	{r4, pc}
  2e625e:	46c0      	nop			(mov r8, r8)
  2e6260:	0038d93e 	.word	0x0038d93e
  2e6264:	000029b4 	.word	0x000029b4
  2e6268:	00002844 	.word	0x00002844
