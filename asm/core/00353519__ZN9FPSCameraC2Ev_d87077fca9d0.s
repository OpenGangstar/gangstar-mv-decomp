/* _ZN9FPSCameraC2Ev
 * FPSCamera::FPSCamera()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62141
 * Address: 0x00353519  Size: 0x4c
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:FPSCamera
 * Source file candidate: FPSCamera.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62141
 * Status: analysis listing
 */

00353518 <_ZN9FPSCameraC2Ev>:
  353518:	b570      	push	{r4, r5, r6, lr}
  35351a:	4d0e      	ldr	r5, [pc, #56]	(353554 <_ZN9FPSCameraC2Ev+0x3c>)
  35351c:	1c04      	adds	r4, r0, #0
  35351e:	f7fc fe4b 	bl	3501b8 <_ZN6CameraC2Ev>
  353522:	4b0d      	ldr	r3, [pc, #52]	(353558 <_ZN9FPSCameraC2Ev+0x40>)
  353524:	447d      	add	r5, pc
  353526:	1c20      	adds	r0, r4, #0
  353528:	58eb      	ldr	r3, [r5, r3]
  35352a:	2500      	movs	r5, #0
  35352c:	6325      	str	r5, [r4, #48]
  35352e:	3308      	adds	r3, #8
  353530:	6023      	str	r3, [r4, #0]
  353532:	4b0a      	ldr	r3, [pc, #40]	(35355c <_ZN9FPSCameraC2Ev+0x44>)
  353534:	6365      	str	r5, [r4, #52]
  353536:	63a5      	str	r5, [r4, #56]
  353538:	6423      	str	r3, [r4, #64]
  35353a:	4b09      	ldr	r3, [pc, #36]	(353560 <_ZN9FPSCameraC2Ev+0x48>)
  35353c:	63e5      	str	r5, [r4, #60]
  35353e:	2100      	movs	r1, #0
  353540:	6463      	str	r3, [r4, #68]
  353542:	2200      	movs	r2, #0
  353544:	f7ff ff2c 	bl	3533a0 <_ZN9FPSCamera4initEP11LevelObjecti>
  353548:	2300      	movs	r3, #0
  35354a:	62e3      	str	r3, [r4, #44]
  35354c:	2320      	movs	r3, #32
  35354e:	54e5      	strb	r5, [r4, r3]
  353550:	1c20      	adds	r0, r4, #0
  353552:	bd70      	pop	{r4, r5, r6, pc}
  353554:	00320660 	.word	0x00320660
  353558:	00002e78 	.word	0x00002e78
  35355c:	42480000 	.word	0x42480000
  353560:	3dcccccd 	.word	0x3dcccccd
