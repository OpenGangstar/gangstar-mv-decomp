/* _ZN12FollowCameraD1Ev
 * FollowCamera::~FollowCamera()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46151
 * Address: 0x00352f81  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:FollowCamera
 * Source file candidate: FollowCamera.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46151
 * Status: analysis listing
 */

00352f80 <_ZN12FollowCameraD1Ev>:
  352f80:	b510      	push	{r4, lr}
  352f82:	4b05      	ldr	r3, [pc, #20]	(352f98 <_ZN12FollowCameraD1Ev+0x18>)
  352f84:	4a05      	ldr	r2, [pc, #20]	(352f9c <_ZN12FollowCameraD1Ev+0x1c>)
  352f86:	1c04      	adds	r4, r0, #0
  352f88:	447b      	add	r3, pc
  352f8a:	589a      	ldr	r2, [r3, r2]
  352f8c:	3208      	adds	r2, #8
  352f8e:	6002      	str	r2, [r0, #0]
  352f90:	f7fd f8c0 	bl	350114 <_ZN6CameraD2Ev>
  352f94:	1c20      	adds	r0, r4, #0
  352f96:	bd10      	pop	{r4, pc}
  352f98:	00320bfc 	.word	0x00320bfc
  352f9c:	00000eb8 	.word	0x00000eb8
