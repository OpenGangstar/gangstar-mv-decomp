/* _ZN11SceneCameraC2Ev
 * SceneCamera::SceneCamera()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48190
 * Address: 0x00353ce1  Size: 0x5c
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:SceneCamera
 * Source file candidate: SceneCamera.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48190
 * Status: analysis listing
 */

00353ce0 <_ZN11SceneCameraC2Ev>:
  353ce0:	b570      	push	{r4, r5, r6, lr}
  353ce2:	1c04      	adds	r4, r0, #0
  353ce4:	f7fc fa68 	bl	3501b8 <_ZN6CameraC2Ev>
  353ce8:	1c20      	adds	r0, r4, #0
  353cea:	4d12      	ldr	r5, [pc, #72]	(353d34 <_ZN11SceneCameraC2Ev+0x54>)
  353cec:	302c      	adds	r0, #44
  353cee:	f7db fff5 	bl	32fcdc <_ZN14TransformationC2Ev>
  353cf2:	4b11      	ldr	r3, [pc, #68]	(353d38 <_ZN11SceneCameraC2Ev+0x58>)
  353cf4:	447d      	add	r5, pc
  353cf6:	1c20      	adds	r0, r4, #0
  353cf8:	58eb      	ldr	r3, [r5, r3]
  353cfa:	2100      	movs	r1, #0
  353cfc:	1c1a      	adds	r2, r3, #0
  353cfe:	3208      	adds	r2, #8
  353d00:	3344      	adds	r3, #68
  353d02:	6022      	str	r2, [r4, #0]
  353d04:	62e3      	str	r3, [r4, #44]
  353d06:	2280      	movs	r2, #128
  353d08:	2300      	movs	r3, #0
  353d0a:	50a3      	str	r3, [r4, r2]
  353d0c:	2284      	movs	r2, #132
  353d0e:	50a3      	str	r3, [r4, r2]
  353d10:	2288      	movs	r2, #136
  353d12:	50a3      	str	r3, [r4, r2]
  353d14:	228c      	movs	r2, #140
  353d16:	50a3      	str	r3, [r4, r2]
  353d18:	2290      	movs	r2, #144
  353d1a:	50a3      	str	r3, [r4, r2]
  353d1c:	2294      	movs	r2, #148
  353d1e:	50a3      	str	r3, [r4, r2]
  353d20:	2298      	movs	r2, #152
  353d22:	50a3      	str	r3, [r4, r2]
  353d24:	67a3      	str	r3, [r4, #120]
  353d26:	67e3      	str	r3, [r4, #124]
  353d28:	2200      	movs	r2, #0
  353d2a:	f7ff ff03 	bl	353b34 <_ZN11SceneCamera4initEP11LevelObjecti>
  353d2e:	1c20      	adds	r0, r4, #0
  353d30:	bd70      	pop	{r4, r5, r6, pc}
  353d32:	46c0      	nop			(mov r8, r8)
  353d34:	0031fe90 	.word	0x0031fe90
  353d38:	00001dd4 	.word	0x00001dd4
