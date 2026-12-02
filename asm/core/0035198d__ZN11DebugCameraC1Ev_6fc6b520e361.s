/* _ZN11DebugCameraC1Ev
 * DebugCamera::DebugCamera()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 72135
 * Address: 0x0035198d  Size: 0x4c
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:DebugCamera
 * Source file candidate: DebugCamera.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 72135
 * Status: analysis listing
 */

0035198c <_ZN11DebugCameraC1Ev>:
  35198c:	b570      	push	{r4, r5, r6, lr}
  35198e:	4d0e      	ldr	r5, [pc, #56]	(3519c8 <_ZN11DebugCameraC1Ev+0x3c>)
  351990:	1c04      	adds	r4, r0, #0
  351992:	f7fe fc11 	bl	3501b8 <_ZN6CameraC2Ev>
  351996:	4b0d      	ldr	r3, [pc, #52]	(3519cc <_ZN11DebugCameraC1Ev+0x40>)
  351998:	447d      	add	r5, pc
  35199a:	1c20      	adds	r0, r4, #0
  35199c:	58eb      	ldr	r3, [r5, r3]
  35199e:	2500      	movs	r5, #0
  3519a0:	6325      	str	r5, [r4, #48]
  3519a2:	3308      	adds	r3, #8
  3519a4:	6023      	str	r3, [r4, #0]
  3519a6:	4b0a      	ldr	r3, [pc, #40]	(3519d0 <_ZN11DebugCameraC1Ev+0x44>)
  3519a8:	6365      	str	r5, [r4, #52]
  3519aa:	63a5      	str	r5, [r4, #56]
  3519ac:	6423      	str	r3, [r4, #64]
  3519ae:	4b09      	ldr	r3, [pc, #36]	(3519d4 <_ZN11DebugCameraC1Ev+0x48>)
  3519b0:	63e5      	str	r5, [r4, #60]
  3519b2:	2100      	movs	r1, #0
  3519b4:	6463      	str	r3, [r4, #68]
  3519b6:	2200      	movs	r2, #0
  3519b8:	f7ff ff44 	bl	351844 <_ZN11DebugCamera4initEP11LevelObjecti>
  3519bc:	2300      	movs	r3, #0
  3519be:	62e3      	str	r3, [r4, #44]
  3519c0:	2320      	movs	r3, #32
  3519c2:	54e5      	strb	r5, [r4, r3]
  3519c4:	1c20      	adds	r0, r4, #0
  3519c6:	bd70      	pop	{r4, r5, r6, pc}
  3519c8:	003221ec 	.word	0x003221ec
  3519cc:	00000a1c 	.word	0x00000a1c
  3519d0:	42480000 	.word	0x42480000
  3519d4:	3dcccccd 	.word	0x3dcccccd
