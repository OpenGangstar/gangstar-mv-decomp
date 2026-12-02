/* _ZN12FlyingCameraC2EP11LevelObject
 * FlyingCamera::FlyingCamera(LevelObject*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47019
 * Address: 0x00352509  Size: 0x54
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:FlyingCamera
 * Source file candidate: FlyingCamera.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47019
 * Status: analysis listing
 */

00352508 <_ZN12FlyingCameraC2EP11LevelObject>:
  352508:	b570      	push	{r4, r5, r6, lr}
  35250a:	4d12      	ldr	r5, [pc, #72]	(352554 <_ZN12FlyingCameraC2EP11LevelObject+0x4c>)
  35250c:	1c04      	adds	r4, r0, #0
  35250e:	1c0e      	adds	r6, r1, #0
  352510:	f7fd fe52 	bl	3501b8 <_ZN6CameraC2Ev>
  352514:	4b10      	ldr	r3, [pc, #64]	(352558 <_ZN12FlyingCameraC2EP11LevelObject+0x50>)
  352516:	447d      	add	r5, pc
  352518:	2200      	movs	r2, #0
  35251a:	58eb      	ldr	r3, [r5, r3]
  35251c:	1c20      	adds	r0, r4, #0
  35251e:	1c31      	adds	r1, r6, #0
  352520:	3308      	adds	r3, #8
  352522:	6023      	str	r3, [r4, #0]
  352524:	2300      	movs	r3, #0
  352526:	62e3      	str	r3, [r4, #44]
  352528:	6323      	str	r3, [r4, #48]
  35252a:	6363      	str	r3, [r4, #52]
  35252c:	6423      	str	r3, [r4, #64]
  35252e:	6463      	str	r3, [r4, #68]
  352530:	64a3      	str	r3, [r4, #72]
  352532:	64e3      	str	r3, [r4, #76]
  352534:	6523      	str	r3, [r4, #80]
  352536:	6563      	str	r3, [r4, #84]
  352538:	65e3      	str	r3, [r4, #92]
  35253a:	6623      	str	r3, [r4, #96]
  35253c:	6663      	str	r3, [r4, #100]
  35253e:	66a3      	str	r3, [r4, #104]
  352540:	66e3      	str	r3, [r4, #108]
  352542:	6723      	str	r3, [r4, #112]
  352544:	67a3      	str	r3, [r4, #120]
  352546:	67e3      	str	r3, [r4, #124]
  352548:	2380      	movs	r3, #128
  35254a:	54e2      	strb	r2, [r4, r3]
  35254c:	f7ff fec2 	bl	3522d4 <_ZN12FlyingCamera4initEP11LevelObjecti>
  352550:	1c20      	adds	r0, r4, #0
  352552:	bd70      	pop	{r4, r5, r6, pc}
  352554:	0032166e 	.word	0x0032166e
  352558:	0000351c 	.word	0x0000351c
