/* _ZN11SceneCameraD1Ev
 * SceneCamera::~SceneCamera()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 72496
 * Address: 0x00353bfd  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:SceneCamera
 * Source file candidate: SceneCamera.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 72496
 * Status: analysis listing
 */

00353bfc <_ZN11SceneCameraD1Ev>:
  353bfc:	b510      	push	{r4, lr}
  353bfe:	4b09      	ldr	r3, [pc, #36]	(353c24 <_ZN11SceneCameraD1Ev+0x28>)
  353c00:	4a09      	ldr	r2, [pc, #36]	(353c28 <_ZN11SceneCameraD1Ev+0x2c>)
  353c02:	1c04      	adds	r4, r0, #0
  353c04:	447b      	add	r3, pc
  353c06:	589a      	ldr	r2, [r3, r2]
  353c08:	1c13      	adds	r3, r2, #0
  353c0a:	3308      	adds	r3, #8
  353c0c:	3244      	adds	r2, #68
  353c0e:	6003      	str	r3, [r0, #0]
  353c10:	62c2      	str	r2, [r0, #44]
  353c12:	302c      	adds	r0, #44
  353c14:	f7dc f838 	bl	32fc88 <_ZN14TransformationD2Ev>
  353c18:	1c20      	adds	r0, r4, #0
  353c1a:	f7fc fa7b 	bl	350114 <_ZN6CameraD2Ev>
  353c1e:	1c20      	adds	r0, r4, #0
  353c20:	bd10      	pop	{r4, pc}
  353c22:	46c0      	nop			(mov r8, r8)
  353c24:	0031ff80 	.word	0x0031ff80
  353c28:	00001dd4 	.word	0x00001dd4
