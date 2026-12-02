/* _ZN11SceneCameraC1Ev
 * SceneCamera::SceneCamera()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48028
 * Address: 0x00353c85  Size: 0x5c
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:SceneCamera
 * Source file candidate: SceneCamera.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48028
 * Status: analysis listing
 */

00353c84 <_ZN11SceneCameraC1Ev>:
  353c84:	b570      	push	{r4, r5, r6, lr}
  353c86:	1c04      	adds	r4, r0, #0
  353c88:	f7fc fa96 	bl	3501b8 <_ZN6CameraC2Ev>
  353c8c:	1c20      	adds	r0, r4, #0
  353c8e:	4d12      	ldr	r5, [pc, #72]	(353cd8 <_ZN11SceneCameraC1Ev+0x54>)
  353c90:	302c      	adds	r0, #44
  353c92:	f7dc f823 	bl	32fcdc <_ZN14TransformationC2Ev>
  353c96:	4b11      	ldr	r3, [pc, #68]	(353cdc <_ZN11SceneCameraC1Ev+0x58>)
  353c98:	447d      	add	r5, pc
  353c9a:	1c20      	adds	r0, r4, #0
  353c9c:	58eb      	ldr	r3, [r5, r3]
  353c9e:	2100      	movs	r1, #0
  353ca0:	1c1a      	adds	r2, r3, #0
  353ca2:	3208      	adds	r2, #8
  353ca4:	3344      	adds	r3, #68
  353ca6:	6022      	str	r2, [r4, #0]
  353ca8:	62e3      	str	r3, [r4, #44]
  353caa:	2280      	movs	r2, #128
  353cac:	2300      	movs	r3, #0
  353cae:	50a3      	str	r3, [r4, r2]
  353cb0:	2284      	movs	r2, #132
  353cb2:	50a3      	str	r3, [r4, r2]
  353cb4:	2288      	movs	r2, #136
  353cb6:	50a3      	str	r3, [r4, r2]
  353cb8:	228c      	movs	r2, #140
  353cba:	50a3      	str	r3, [r4, r2]
  353cbc:	2290      	movs	r2, #144
  353cbe:	50a3      	str	r3, [r4, r2]
  353cc0:	2294      	movs	r2, #148
  353cc2:	50a3      	str	r3, [r4, r2]
  353cc4:	2298      	movs	r2, #152
  353cc6:	50a3      	str	r3, [r4, r2]
  353cc8:	67a3      	str	r3, [r4, #120]
  353cca:	67e3      	str	r3, [r4, #124]
  353ccc:	2200      	movs	r2, #0
  353cce:	f7ff ff31 	bl	353b34 <_ZN11SceneCamera4initEP11LevelObjecti>
  353cd2:	1c20      	adds	r0, r4, #0
  353cd4:	bd70      	pop	{r4, r5, r6, pc}
  353cd6:	46c0      	nop			(mov r8, r8)
  353cd8:	0031feec 	.word	0x0031feec
  353cdc:	00001dd4 	.word	0x00001dd4
