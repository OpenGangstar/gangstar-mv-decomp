/* _ZN11SceneCamera6updateEf
 * SceneCamera::update(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71306
 * Address: 0x00353a55  Size: 0x8a
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:SceneCamera
 * Source file candidate: SceneCamera.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71306
 * Status: analysis listing
 */

00353a54 <_ZN11SceneCamera6updateEf>:
  353a54:	b5f0      	push	{r4, r5, r6, r7, lr}
  353a56:	6841      	ldr	r1, [r0, #4]
  353a58:	b08d      	sub	sp, #52
  353a5a:	1c04      	adds	r4, r0, #0
  353a5c:	2900      	cmp	r1, #0
  353a5e:	d03c      	beq.n	353ada <_ZN11SceneCamera6updateEf+0x86>
  353a60:	680b      	ldr	r3, [r1, #0]
  353a62:	ad09      	add	r5, sp, #36
  353a64:	1c28      	adds	r0, r5, #0
  353a66:	6ddb      	ldr	r3, [r3, #92]
  353a68:	4798      	blx	r3
  353a6a:	2388      	movs	r3, #136
  353a6c:	58e1      	ldr	r1, [r4, r3]
  353a6e:	6868      	ldr	r0, [r5, #4]
  353a70:	f72b eab4 	blx	27efdc <_stack+0x1fefdc>
  353a74:	238c      	movs	r3, #140
  353a76:	58e1      	ldr	r1, [r4, r3]
  353a78:	1c06      	adds	r6, r0, #0
  353a7a:	68a8      	ldr	r0, [r5, #8]
  353a7c:	f72b eaae 	blx	27efdc <_stack+0x1fefdc>
  353a80:	2384      	movs	r3, #132
  353a82:	58e1      	ldr	r1, [r4, r3]
  353a84:	1c07      	adds	r7, r0, #0
  353a86:	9809      	ldr	r0, [sp, #36]
  353a88:	f72b eaa8 	blx	27efdc <_stack+0x1fefdc>
  353a8c:	ad06      	add	r5, sp, #24
  353a8e:	1c29      	adds	r1, r5, #0
  353a90:	9006      	str	r0, [sp, #24]
  353a92:	1c20      	adds	r0, r4, #0
  353a94:	606e      	str	r6, [r5, #4]
  353a96:	60af      	str	r7, [r5, #8]
  353a98:	f7fc fa6e 	bl	34ff78 <_ZN6Camera11setPositionERKN6glitch4core8vector3dIfEE>
  353a9c:	6861      	ldr	r1, [r4, #4]
  353a9e:	ad03      	add	r5, sp, #12
  353aa0:	1c28      	adds	r0, r5, #0
  353aa2:	680b      	ldr	r3, [r1, #0]
  353aa4:	6ddb      	ldr	r3, [r3, #92]
  353aa6:	4798      	blx	r3
  353aa8:	2394      	movs	r3, #148
  353aaa:	58e1      	ldr	r1, [r4, r3]
  353aac:	6868      	ldr	r0, [r5, #4]
  353aae:	f72b ea96 	blx	27efdc <_stack+0x1fefdc>
  353ab2:	2398      	movs	r3, #152
  353ab4:	58e1      	ldr	r1, [r4, r3]
  353ab6:	1c06      	adds	r6, r0, #0
  353ab8:	68a8      	ldr	r0, [r5, #8]
  353aba:	f72b ea90 	blx	27efdc <_stack+0x1fefdc>
  353abe:	2390      	movs	r3, #144
  353ac0:	1c07      	adds	r7, r0, #0
  353ac2:	58e1      	ldr	r1, [r4, r3]
  353ac4:	9803      	ldr	r0, [sp, #12]
  353ac6:	f72b ea8a 	blx	27efdc <_stack+0x1fefdc>
  353aca:	466d      	mov	r5, sp
  353acc:	9000      	str	r0, [sp, #0]
  353ace:	4669      	mov	r1, sp
  353ad0:	1c20      	adds	r0, r4, #0
  353ad2:	606e      	str	r6, [r5, #4]
  353ad4:	60af      	str	r7, [r5, #8]
  353ad6:	f7fc fa57 	bl	34ff88 <_ZN6Camera9setLookAtERKN6glitch4core8vector3dIfEE>
  353ada:	b00d      	add	sp, #52
  353adc:	bdf0      	pop	{r4, r5, r6, r7, pc}
