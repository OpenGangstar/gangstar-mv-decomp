/* _ZN9FPSCameraC1Ev
 * FPSCamera::FPSCamera()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70230
 * Address: 0x003534cd  Size: 0x4c
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:FPSCamera
 * Source file candidate: FPSCamera.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70230
 * Status: analysis listing
 */

003534cc <_ZN9FPSCameraC1Ev>:
  3534cc:	b570      	push	{r4, r5, r6, lr}
  3534ce:	4d0e      	ldr	r5, [pc, #56]	(353508 <_ZN9FPSCameraC1Ev+0x3c>)
  3534d0:	1c04      	adds	r4, r0, #0
  3534d2:	f7fc fe71 	bl	3501b8 <_ZN6CameraC2Ev>
  3534d6:	4b0d      	ldr	r3, [pc, #52]	(35350c <_ZN9FPSCameraC1Ev+0x40>)
  3534d8:	447d      	add	r5, pc
  3534da:	1c20      	adds	r0, r4, #0
  3534dc:	58eb      	ldr	r3, [r5, r3]
  3534de:	2500      	movs	r5, #0
  3534e0:	6325      	str	r5, [r4, #48]
  3534e2:	3308      	adds	r3, #8
  3534e4:	6023      	str	r3, [r4, #0]
  3534e6:	4b0a      	ldr	r3, [pc, #40]	(353510 <_ZN9FPSCameraC1Ev+0x44>)
  3534e8:	6365      	str	r5, [r4, #52]
  3534ea:	63a5      	str	r5, [r4, #56]
  3534ec:	6423      	str	r3, [r4, #64]
  3534ee:	4b09      	ldr	r3, [pc, #36]	(353514 <_ZN9FPSCameraC1Ev+0x48>)
  3534f0:	63e5      	str	r5, [r4, #60]
  3534f2:	2100      	movs	r1, #0
  3534f4:	6463      	str	r3, [r4, #68]
  3534f6:	2200      	movs	r2, #0
  3534f8:	f7ff ff52 	bl	3533a0 <_ZN9FPSCamera4initEP11LevelObjecti>
  3534fc:	2300      	movs	r3, #0
  3534fe:	62e3      	str	r3, [r4, #44]
  353500:	2320      	movs	r3, #32
  353502:	54e5      	strb	r5, [r4, r3]
  353504:	1c20      	adds	r0, r4, #0
  353506:	bd70      	pop	{r4, r5, r6, pc}
  353508:	003206ac 	.word	0x003206ac
  35350c:	00002e78 	.word	0x00002e78
  353510:	42480000 	.word	0x42480000
  353514:	3dcccccd 	.word	0x3dcccccd
