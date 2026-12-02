/* _ZN12FlyingCameraD1Ev
 * FlyingCamera::~FlyingCamera()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63816
 * Address: 0x00352475  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:FlyingCamera
 * Source file candidate: FlyingCamera.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63816
 * Status: analysis listing
 */

00352474 <_ZN12FlyingCameraD1Ev>:
  352474:	b510      	push	{r4, lr}
  352476:	4b05      	ldr	r3, [pc, #20]	(35248c <_ZN12FlyingCameraD1Ev+0x18>)
  352478:	4a05      	ldr	r2, [pc, #20]	(352490 <_ZN12FlyingCameraD1Ev+0x1c>)
  35247a:	1c04      	adds	r4, r0, #0
  35247c:	447b      	add	r3, pc
  35247e:	589a      	ldr	r2, [r3, r2]
  352480:	3208      	adds	r2, #8
  352482:	6002      	str	r2, [r0, #0]
  352484:	f7fd fe46 	bl	350114 <_ZN6CameraD2Ev>
  352488:	1c20      	adds	r0, r4, #0
  35248a:	bd10      	pop	{r4, pc}
  35248c:	00321708 	.word	0x00321708
  352490:	0000351c 	.word	0x0000351c
