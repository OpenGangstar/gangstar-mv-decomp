/* _ZN11SceneCameraD2Ev
 * SceneCamera::~SceneCamera()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66291
 * Address: 0x00353c55  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:SceneCamera
 * Source file candidate: SceneCamera.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66291
 * Status: analysis listing
 */

00353c54 <_ZN11SceneCameraD2Ev>:
  353c54:	b510      	push	{r4, lr}
  353c56:	4b09      	ldr	r3, [pc, #36]	(353c7c <_ZN11SceneCameraD2Ev+0x28>)
  353c58:	4a09      	ldr	r2, [pc, #36]	(353c80 <_ZN11SceneCameraD2Ev+0x2c>)
  353c5a:	1c04      	adds	r4, r0, #0
  353c5c:	447b      	add	r3, pc
  353c5e:	589a      	ldr	r2, [r3, r2]
  353c60:	1c13      	adds	r3, r2, #0
  353c62:	3308      	adds	r3, #8
  353c64:	3244      	adds	r2, #68
  353c66:	6003      	str	r3, [r0, #0]
  353c68:	62c2      	str	r2, [r0, #44]
  353c6a:	302c      	adds	r0, #44
  353c6c:	f7dc f80c 	bl	32fc88 <_ZN14TransformationD2Ev>
  353c70:	1c20      	adds	r0, r4, #0
  353c72:	f7fc fa4f 	bl	350114 <_ZN6CameraD2Ev>
  353c76:	1c20      	adds	r0, r4, #0
  353c78:	bd10      	pop	{r4, pc}
  353c7a:	46c0      	nop			(mov r8, r8)
  353c7c:	0031ff28 	.word	0x0031ff28
  353c80:	00001dd4 	.word	0x00001dd4
