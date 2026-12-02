/* _ZN9FPSCameraD2Ev
 * FPSCamera::~FPSCamera()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70343
 * Address: 0x003534ad  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:FPSCamera
 * Source file candidate: FPSCamera.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70343
 * Status: analysis listing
 */

003534ac <_ZN9FPSCameraD2Ev>:
  3534ac:	b510      	push	{r4, lr}
  3534ae:	4b05      	ldr	r3, [pc, #20]	(3534c4 <_ZN9FPSCameraD2Ev+0x18>)
  3534b0:	4a05      	ldr	r2, [pc, #20]	(3534c8 <_ZN9FPSCameraD2Ev+0x1c>)
  3534b2:	1c04      	adds	r4, r0, #0
  3534b4:	447b      	add	r3, pc
  3534b6:	589a      	ldr	r2, [r3, r2]
  3534b8:	3208      	adds	r2, #8
  3534ba:	6002      	str	r2, [r0, #0]
  3534bc:	f7fc fe2a 	bl	350114 <_ZN6CameraD2Ev>
  3534c0:	1c20      	adds	r0, r4, #0
  3534c2:	bd10      	pop	{r4, pc}
  3534c4:	003206d0 	.word	0x003206d0
  3534c8:	00002e78 	.word	0x00002e78
