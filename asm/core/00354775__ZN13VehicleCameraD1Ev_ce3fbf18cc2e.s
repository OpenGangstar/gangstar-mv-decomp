/* _ZN13VehicleCameraD1Ev
 * VehicleCamera::~VehicleCamera()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46451
 * Address: 0x00354775  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:VehicleCamera
 * Source file candidate: VehicleCamera.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46451
 * Status: analysis listing
 */

00354774 <_ZN13VehicleCameraD1Ev>:
  354774:	b510      	push	{r4, lr}
  354776:	4b05      	ldr	r3, [pc, #20]	(35478c <_ZN13VehicleCameraD1Ev+0x18>)
  354778:	4a05      	ldr	r2, [pc, #20]	(354790 <_ZN13VehicleCameraD1Ev+0x1c>)
  35477a:	1c04      	adds	r4, r0, #0
  35477c:	447b      	add	r3, pc
  35477e:	589a      	ldr	r2, [r3, r2]
  354780:	3208      	adds	r2, #8
  354782:	6002      	str	r2, [r0, #0]
  354784:	f7fb fcc6 	bl	350114 <_ZN6CameraD2Ev>
  354788:	1c20      	adds	r0, r4, #0
  35478a:	bd10      	pop	{r4, pc}
  35478c:	0031f408 	.word	0x0031f408
  354790:	000017c4 	.word	0x000017c4
