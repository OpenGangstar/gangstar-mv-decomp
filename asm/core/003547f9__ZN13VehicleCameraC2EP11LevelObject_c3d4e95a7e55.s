/* _ZN13VehicleCameraC2EP11LevelObject
 * VehicleCamera::VehicleCamera(LevelObject*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60998
 * Address: 0x003547f9  Size: 0x44
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:VehicleCamera
 * Source file candidate: VehicleCamera.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60998
 * Status: analysis listing
 */

003547f8 <_ZN13VehicleCameraC2EP11LevelObject>:
  3547f8:	b570      	push	{r4, r5, r6, lr}
  3547fa:	4d0e      	ldr	r5, [pc, #56]	(354834 <_ZN13VehicleCameraC2EP11LevelObject+0x3c>)
  3547fc:	1c04      	adds	r4, r0, #0
  3547fe:	1c0e      	adds	r6, r1, #0
  354800:	f7fb fcda 	bl	3501b8 <_ZN6CameraC2Ev>
  354804:	4b0c      	ldr	r3, [pc, #48]	(354838 <_ZN13VehicleCameraC2EP11LevelObject+0x40>)
  354806:	447d      	add	r5, pc
  354808:	2200      	movs	r2, #0
  35480a:	58eb      	ldr	r3, [r5, r3]
  35480c:	1c20      	adds	r0, r4, #0
  35480e:	1c31      	adds	r1, r6, #0
  354810:	3308      	adds	r3, #8
  354812:	6023      	str	r3, [r4, #0]
  354814:	2300      	movs	r3, #0
  354816:	6363      	str	r3, [r4, #52]
  354818:	63a3      	str	r3, [r4, #56]
  35481a:	63e3      	str	r3, [r4, #60]
  35481c:	6423      	str	r3, [r4, #64]
  35481e:	6463      	str	r3, [r4, #68]
  354820:	64a3      	str	r3, [r4, #72]
  354822:	6523      	str	r3, [r4, #80]
  354824:	6563      	str	r3, [r4, #84]
  354826:	2358      	movs	r3, #88
  354828:	54e2      	strb	r2, [r4, r3]
  35482a:	f7ff fef1 	bl	354610 <_ZN13VehicleCamera4initEP11LevelObjecti>
  35482e:	1c20      	adds	r0, r4, #0
  354830:	bd70      	pop	{r4, r5, r6, pc}
  354832:	46c0      	nop			(mov r8, r8)
  354834:	0031f37e 	.word	0x0031f37e
  354838:	000017c4 	.word	0x000017c4
