/* _ZN11DebugCameraC2Ev
 * DebugCamera::DebugCamera()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56922
 * Address: 0x003519d9  Size: 0x4c
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:DebugCamera
 * Source file candidate: DebugCamera.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56922
 * Status: analysis listing
 */

003519d8 <_ZN11DebugCameraC2Ev>:
  3519d8:	b570      	push	{r4, r5, r6, lr}
  3519da:	4d0e      	ldr	r5, [pc, #56]	(351a14 <_ZN11DebugCameraC2Ev+0x3c>)
  3519dc:	1c04      	adds	r4, r0, #0
  3519de:	f7fe fbeb 	bl	3501b8 <_ZN6CameraC2Ev>
  3519e2:	4b0d      	ldr	r3, [pc, #52]	(351a18 <_ZN11DebugCameraC2Ev+0x40>)
  3519e4:	447d      	add	r5, pc
  3519e6:	1c20      	adds	r0, r4, #0
  3519e8:	58eb      	ldr	r3, [r5, r3]
  3519ea:	2500      	movs	r5, #0
  3519ec:	6325      	str	r5, [r4, #48]
  3519ee:	3308      	adds	r3, #8
  3519f0:	6023      	str	r3, [r4, #0]
  3519f2:	4b0a      	ldr	r3, [pc, #40]	(351a1c <_ZN11DebugCameraC2Ev+0x44>)
  3519f4:	6365      	str	r5, [r4, #52]
  3519f6:	63a5      	str	r5, [r4, #56]
  3519f8:	6423      	str	r3, [r4, #64]
  3519fa:	4b09      	ldr	r3, [pc, #36]	(351a20 <_ZN11DebugCameraC2Ev+0x48>)
  3519fc:	63e5      	str	r5, [r4, #60]
  3519fe:	2100      	movs	r1, #0
  351a00:	6463      	str	r3, [r4, #68]
  351a02:	2200      	movs	r2, #0
  351a04:	f7ff ff1e 	bl	351844 <_ZN11DebugCamera4initEP11LevelObjecti>
  351a08:	2300      	movs	r3, #0
  351a0a:	62e3      	str	r3, [r4, #44]
  351a0c:	2320      	movs	r3, #32
  351a0e:	54e5      	strb	r5, [r4, r3]
  351a10:	1c20      	adds	r0, r4, #0
  351a12:	bd70      	pop	{r4, r5, r6, pc}
  351a14:	003221a0 	.word	0x003221a0
  351a18:	00000a1c 	.word	0x00000a1c
  351a1c:	42480000 	.word	0x42480000
  351a20:	3dcccccd 	.word	0x3dcccccd
