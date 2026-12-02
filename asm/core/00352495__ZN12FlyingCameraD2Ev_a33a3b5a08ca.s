/* _ZN12FlyingCameraD2Ev
 * FlyingCamera::~FlyingCamera()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53134
 * Address: 0x00352495  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:FlyingCamera
 * Source file candidate: FlyingCamera.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53134
 * Status: analysis listing
 */

00352494 <_ZN12FlyingCameraD2Ev>:
  352494:	b510      	push	{r4, lr}
  352496:	4b05      	ldr	r3, [pc, #20]	(3524ac <_ZN12FlyingCameraD2Ev+0x18>)
  352498:	4a05      	ldr	r2, [pc, #20]	(3524b0 <_ZN12FlyingCameraD2Ev+0x1c>)
  35249a:	1c04      	adds	r4, r0, #0
  35249c:	447b      	add	r3, pc
  35249e:	589a      	ldr	r2, [r3, r2]
  3524a0:	3208      	adds	r2, #8
  3524a2:	6002      	str	r2, [r0, #0]
  3524a4:	f7fd fe36 	bl	350114 <_ZN6CameraD2Ev>
  3524a8:	1c20      	adds	r0, r4, #0
  3524aa:	bd10      	pop	{r4, pc}
  3524ac:	003216e8 	.word	0x003216e8
  3524b0:	0000351c 	.word	0x0000351c
