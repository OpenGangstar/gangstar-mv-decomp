/* _ZN11SceneCamera4LoadERKN7Structs11SceneCameraE
 * SceneCamera::Load(Structs::SceneCamera const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 72099
 * Address: 0x00353ae1  Size: 0x54
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:SceneCamera
 * Source file candidate: SceneCamera.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 72099
 * Status: analysis listing
 */

00353ae0 <_ZN11SceneCamera4LoadERKN7Structs11SceneCameraE>:
  353ae0:	b5f0      	push	{r4, r5, r6, r7, lr}
  353ae2:	1c07      	adds	r7, r0, #0
  353ae4:	372c      	adds	r7, #44
  353ae6:	1c04      	adds	r4, r0, #0
  353ae8:	b085      	sub	sp, #20
  353aea:	2200      	movs	r2, #0
  353aec:	1c38      	adds	r0, r7, #0
  353aee:	1c0d      	adds	r5, r1, #0
  353af0:	f74e f9ea 	bl	2a1ec8 <_ZN11LevelObject4LoadERKN7Structs15GameObjectBasicEPN6glitch7collada15CColladaFactoryE>
  353af4:	6ae3      	ldr	r3, [r4, #44]
  353af6:	ae01      	add	r6, sp, #4
  353af8:	1c39      	adds	r1, r7, #0
  353afa:	1c30      	adds	r0, r6, #0
  353afc:	6ddb      	ldr	r3, [r3, #92]
  353afe:	4798      	blx	r3
  353b00:	9b01      	ldr	r3, [sp, #4]
  353b02:	60a3      	str	r3, [r4, #8]
  353b04:	6873      	ldr	r3, [r6, #4]
  353b06:	60e3      	str	r3, [r4, #12]
  353b08:	68b3      	ldr	r3, [r6, #8]
  353b0a:	6123      	str	r3, [r4, #16]
  353b0c:	6d28      	ldr	r0, [r5, #80]
  353b0e:	f72b e940 	blx	27ed90 <_stack+0x1fed90>
  353b12:	1c06      	adds	r6, r0, #0
  353b14:	6d68      	ldr	r0, [r5, #84]
  353b16:	f72b e93c 	blx	27ed90 <_stack+0x1fed90>
  353b1a:	1c07      	adds	r7, r0, #0
  353b1c:	6da8      	ldr	r0, [r5, #88]
  353b1e:	f72b e938 	blx	27ed90 <_stack+0x1fed90>
  353b22:	2380      	movs	r3, #128
  353b24:	b005      	add	sp, #20
  353b26:	67a6      	str	r6, [r4, #120]
  353b28:	67e7      	str	r7, [r4, #124]
  353b2a:	6166      	str	r6, [r4, #20]
  353b2c:	61a7      	str	r7, [r4, #24]
  353b2e:	50e0      	str	r0, [r4, r3]
  353b30:	61e0      	str	r0, [r4, #28]
  353b32:	bdf0      	pop	{r4, r5, r6, r7, pc}
