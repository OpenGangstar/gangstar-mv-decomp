/* _ZN12FlyingCameraC1EP11LevelObject
 * FlyingCamera::FlyingCamera(LevelObject*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46211
 * Address: 0x003524b5  Size: 0x54
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:FlyingCamera
 * Source file candidate: FlyingCamera.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46211
 * Status: analysis listing
 */

003524b4 <_ZN12FlyingCameraC1EP11LevelObject>:
  3524b4:	b570      	push	{r4, r5, r6, lr}
  3524b6:	4d12      	ldr	r5, [pc, #72]	(352500 <_ZN12FlyingCameraC1EP11LevelObject+0x4c>)
  3524b8:	1c04      	adds	r4, r0, #0
  3524ba:	1c0e      	adds	r6, r1, #0
  3524bc:	f7fd fe7c 	bl	3501b8 <_ZN6CameraC2Ev>
  3524c0:	4b10      	ldr	r3, [pc, #64]	(352504 <_ZN12FlyingCameraC1EP11LevelObject+0x50>)
  3524c2:	447d      	add	r5, pc
  3524c4:	2200      	movs	r2, #0
  3524c6:	58eb      	ldr	r3, [r5, r3]
  3524c8:	1c20      	adds	r0, r4, #0
  3524ca:	1c31      	adds	r1, r6, #0
  3524cc:	3308      	adds	r3, #8
  3524ce:	6023      	str	r3, [r4, #0]
  3524d0:	2300      	movs	r3, #0
  3524d2:	62e3      	str	r3, [r4, #44]
  3524d4:	6323      	str	r3, [r4, #48]
  3524d6:	6363      	str	r3, [r4, #52]
  3524d8:	6423      	str	r3, [r4, #64]
  3524da:	6463      	str	r3, [r4, #68]
  3524dc:	64a3      	str	r3, [r4, #72]
  3524de:	64e3      	str	r3, [r4, #76]
  3524e0:	6523      	str	r3, [r4, #80]
  3524e2:	6563      	str	r3, [r4, #84]
  3524e4:	65e3      	str	r3, [r4, #92]
  3524e6:	6623      	str	r3, [r4, #96]
  3524e8:	6663      	str	r3, [r4, #100]
  3524ea:	66a3      	str	r3, [r4, #104]
  3524ec:	66e3      	str	r3, [r4, #108]
  3524ee:	6723      	str	r3, [r4, #112]
  3524f0:	67a3      	str	r3, [r4, #120]
  3524f2:	67e3      	str	r3, [r4, #124]
  3524f4:	2380      	movs	r3, #128
  3524f6:	54e2      	strb	r2, [r4, r3]
  3524f8:	f7ff feec 	bl	3522d4 <_ZN12FlyingCamera4initEP11LevelObjecti>
  3524fc:	1c20      	adds	r0, r4, #0
  3524fe:	bd70      	pop	{r4, r5, r6, pc}
  352500:	003216c2 	.word	0x003216c2
  352504:	0000351c 	.word	0x0000351c
