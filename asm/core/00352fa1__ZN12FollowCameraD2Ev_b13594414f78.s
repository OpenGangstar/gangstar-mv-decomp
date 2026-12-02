/* _ZN12FollowCameraD2Ev
 * FollowCamera::~FollowCamera()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69663
 * Address: 0x00352fa1  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:FollowCamera
 * Source file candidate: FollowCamera.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69663
 * Status: analysis listing
 */

00352fa0 <_ZN12FollowCameraD2Ev>:
  352fa0:	b510      	push	{r4, lr}
  352fa2:	4b05      	ldr	r3, [pc, #20]	(352fb8 <_ZN12FollowCameraD2Ev+0x18>)
  352fa4:	4a05      	ldr	r2, [pc, #20]	(352fbc <_ZN12FollowCameraD2Ev+0x1c>)
  352fa6:	1c04      	adds	r4, r0, #0
  352fa8:	447b      	add	r3, pc
  352faa:	589a      	ldr	r2, [r3, r2]
  352fac:	3208      	adds	r2, #8
  352fae:	6002      	str	r2, [r0, #0]
  352fb0:	f7fd f8b0 	bl	350114 <_ZN6CameraD2Ev>
  352fb4:	1c20      	adds	r0, r4, #0
  352fb6:	bd10      	pop	{r4, pc}
  352fb8:	00320bdc 	.word	0x00320bdc
  352fbc:	00000eb8 	.word	0x00000eb8
