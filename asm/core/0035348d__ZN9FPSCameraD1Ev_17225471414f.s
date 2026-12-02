/* _ZN9FPSCameraD1Ev
 * FPSCamera::~FPSCamera()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48974
 * Address: 0x0035348d  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:FPSCamera
 * Source file candidate: FPSCamera.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48974
 * Status: analysis listing
 */

0035348c <_ZN9FPSCameraD1Ev>:
  35348c:	b510      	push	{r4, lr}
  35348e:	4b05      	ldr	r3, [pc, #20]	(3534a4 <_ZN9FPSCameraD1Ev+0x18>)
  353490:	4a05      	ldr	r2, [pc, #20]	(3534a8 <_ZN9FPSCameraD1Ev+0x1c>)
  353492:	1c04      	adds	r4, r0, #0
  353494:	447b      	add	r3, pc
  353496:	589a      	ldr	r2, [r3, r2]
  353498:	3208      	adds	r2, #8
  35349a:	6002      	str	r2, [r0, #0]
  35349c:	f7fc fe3a 	bl	350114 <_ZN6CameraD2Ev>
  3534a0:	1c20      	adds	r0, r4, #0
  3534a2:	bd10      	pop	{r4, pc}
  3534a4:	003206f0 	.word	0x003206f0
  3534a8:	00002e78 	.word	0x00002e78
