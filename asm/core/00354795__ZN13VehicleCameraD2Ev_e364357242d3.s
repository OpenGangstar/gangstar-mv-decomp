/* _ZN13VehicleCameraD2Ev
 * VehicleCamera::~VehicleCamera()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48608
 * Address: 0x00354795  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:VehicleCamera
 * Source file candidate: VehicleCamera.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48608
 * Status: analysis listing
 */

00354794 <_ZN13VehicleCameraD2Ev>:
  354794:	b510      	push	{r4, lr}
  354796:	4b05      	ldr	r3, [pc, #20]	(3547ac <_ZN13VehicleCameraD2Ev+0x18>)
  354798:	4a05      	ldr	r2, [pc, #20]	(3547b0 <_ZN13VehicleCameraD2Ev+0x1c>)
  35479a:	1c04      	adds	r4, r0, #0
  35479c:	447b      	add	r3, pc
  35479e:	589a      	ldr	r2, [r3, r2]
  3547a0:	3208      	adds	r2, #8
  3547a2:	6002      	str	r2, [r0, #0]
  3547a4:	f7fb fcb6 	bl	350114 <_ZN6CameraD2Ev>
  3547a8:	1c20      	adds	r0, r4, #0
  3547aa:	bd10      	pop	{r4, pc}
  3547ac:	0031f3e8 	.word	0x0031f3e8
  3547b0:	000017c4 	.word	0x000017c4
