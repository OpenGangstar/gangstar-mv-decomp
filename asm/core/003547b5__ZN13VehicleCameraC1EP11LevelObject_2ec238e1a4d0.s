/* _ZN13VehicleCameraC1EP11LevelObject
 * VehicleCamera::VehicleCamera(LevelObject*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61980
 * Address: 0x003547b5  Size: 0x44
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:VehicleCamera
 * Source file candidate: VehicleCamera.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61980
 * Status: analysis listing
 */

003547b4 <_ZN13VehicleCameraC1EP11LevelObject>:
  3547b4:	b570      	push	{r4, r5, r6, lr}
  3547b6:	4d0e      	ldr	r5, [pc, #56]	(3547f0 <_ZN13VehicleCameraC1EP11LevelObject+0x3c>)
  3547b8:	1c04      	adds	r4, r0, #0
  3547ba:	1c0e      	adds	r6, r1, #0
  3547bc:	f7fb fcfc 	bl	3501b8 <_ZN6CameraC2Ev>
  3547c0:	4b0c      	ldr	r3, [pc, #48]	(3547f4 <_ZN13VehicleCameraC1EP11LevelObject+0x40>)
  3547c2:	447d      	add	r5, pc
  3547c4:	2200      	movs	r2, #0
  3547c6:	58eb      	ldr	r3, [r5, r3]
  3547c8:	1c20      	adds	r0, r4, #0
  3547ca:	1c31      	adds	r1, r6, #0
  3547cc:	3308      	adds	r3, #8
  3547ce:	6023      	str	r3, [r4, #0]
  3547d0:	2300      	movs	r3, #0
  3547d2:	6363      	str	r3, [r4, #52]
  3547d4:	63a3      	str	r3, [r4, #56]
  3547d6:	63e3      	str	r3, [r4, #60]
  3547d8:	6423      	str	r3, [r4, #64]
  3547da:	6463      	str	r3, [r4, #68]
  3547dc:	64a3      	str	r3, [r4, #72]
  3547de:	6523      	str	r3, [r4, #80]
  3547e0:	6563      	str	r3, [r4, #84]
  3547e2:	2358      	movs	r3, #88
  3547e4:	54e2      	strb	r2, [r4, r3]
  3547e6:	f7ff ff13 	bl	354610 <_ZN13VehicleCamera4initEP11LevelObjecti>
  3547ea:	1c20      	adds	r0, r4, #0
  3547ec:	bd70      	pop	{r4, r5, r6, pc}
  3547ee:	46c0      	nop			(mov r8, r8)
  3547f0:	0031f3c2 	.word	0x0031f3c2
  3547f4:	000017c4 	.word	0x000017c4
