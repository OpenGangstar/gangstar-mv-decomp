/* _ZN13Box2DUserInfoC2EP11LevelObjectffffbPvff
 * Box2DUserInfo::Box2DUserInfo(LevelObject*, float, float, float, float, bool, void*, float, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60123
 * Address: 0x0028e799  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:Box2DUserInfo; source-marker subsystem differs:rendering
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60123
 * Status: analysis listing
 */

0028e798 <_ZN13Box2DUserInfoC2EP11LevelObjectffffbPvff>:
  28e798:	b510      	push	{r4, lr}
  28e79a:	ac04      	add	r4, sp, #16
  28e79c:	7824      	ldrb	r4, [r4, #0]
  28e79e:	6083      	str	r3, [r0, #8]
  28e7a0:	9b02      	ldr	r3, [sp, #8]
  28e7a2:	6001      	str	r1, [r0, #0]
  28e7a4:	6042      	str	r2, [r0, #4]
  28e7a6:	60c3      	str	r3, [r0, #12]
  28e7a8:	9b03      	ldr	r3, [sp, #12]
  28e7aa:	7504      	strb	r4, [r0, #20]
  28e7ac:	6103      	str	r3, [r0, #16]
  28e7ae:	9b05      	ldr	r3, [sp, #20]
  28e7b0:	6183      	str	r3, [r0, #24]
  28e7b2:	9b06      	ldr	r3, [sp, #24]
  28e7b4:	61c3      	str	r3, [r0, #28]
  28e7b6:	9b07      	ldr	r3, [sp, #28]
  28e7b8:	6203      	str	r3, [r0, #32]
  28e7ba:	bd10      	pop	{r4, pc}
