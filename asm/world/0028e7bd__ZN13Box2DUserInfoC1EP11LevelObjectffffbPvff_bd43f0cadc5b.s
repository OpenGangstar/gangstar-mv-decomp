/* _ZN13Box2DUserInfoC1EP11LevelObjectffffbPvff
 * Box2DUserInfo::Box2DUserInfo(LevelObject*, float, float, float, float, bool, void*, float, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50107
 * Address: 0x0028e7bd  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:Box2DUserInfo; source-marker subsystem differs:rendering
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50107
 * Status: analysis listing
 */

0028e7bc <_ZN13Box2DUserInfoC1EP11LevelObjectffffbPvff>:
  28e7bc:	b510      	push	{r4, lr}
  28e7be:	ac04      	add	r4, sp, #16
  28e7c0:	7824      	ldrb	r4, [r4, #0]
  28e7c2:	6083      	str	r3, [r0, #8]
  28e7c4:	9b02      	ldr	r3, [sp, #8]
  28e7c6:	6001      	str	r1, [r0, #0]
  28e7c8:	6042      	str	r2, [r0, #4]
  28e7ca:	60c3      	str	r3, [r0, #12]
  28e7cc:	9b03      	ldr	r3, [sp, #12]
  28e7ce:	7504      	strb	r4, [r0, #20]
  28e7d0:	6103      	str	r3, [r0, #16]
  28e7d2:	9b05      	ldr	r3, [sp, #20]
  28e7d4:	6183      	str	r3, [r0, #24]
  28e7d6:	9b06      	ldr	r3, [sp, #24]
  28e7d8:	61c3      	str	r3, [r0, #28]
  28e7da:	9b07      	ldr	r3, [sp, #28]
  28e7dc:	6203      	str	r3, [r0, #32]
  28e7de:	bd10      	pop	{r4, pc}
