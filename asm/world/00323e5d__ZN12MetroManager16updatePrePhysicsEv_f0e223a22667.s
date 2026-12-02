/* _ZN12MetroManager16updatePrePhysicsEv
 * MetroManager::updatePrePhysics()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64101
 * Address: 0x00323e5d  Size: 0x12c
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:MetroManager
 * Source file candidate: Metro.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64101
 * Status: analysis listing
 */

00323e5c <_ZN12MetroManager16updatePrePhysicsEv>:
  323e5c:	b5f0      	push	{r4, r5, r6, r7, lr}
  323e5e:	465f      	mov	r7, fp
  323e60:	4656      	mov	r6, sl
  323e62:	464d      	mov	r5, r9
  323e64:	4644      	mov	r4, r8
  323e66:	b4f0      	push	{r4, r5, r6, r7}
  323e68:	4b44      	ldr	r3, [pc, #272]	(323f7c <_ZN12MetroManager16updatePrePhysicsEv+0x120>)
  323e6a:	4a45      	ldr	r2, [pc, #276]	(323f80 <_ZN12MetroManager16updatePrePhysicsEv+0x124>)
  323e6c:	b08b      	sub	sp, #44
  323e6e:	447b      	add	r3, pc
  323e70:	589b      	ldr	r3, [r3, r2]
  323e72:	1c06      	adds	r6, r0, #0
  323e74:	781b      	ldrb	r3, [r3, #0]
  323e76:	2b00      	cmp	r3, #0
  323e78:	d066      	beq.n	323f48 <_ZN12MetroManager16updatePrePhysicsEv+0xec>
  323e7a:	6803      	ldr	r3, [r0, #0]
  323e7c:	6875      	ldr	r5, [r6, #4]
  323e7e:	1c18      	adds	r0, r3, #0
  323e80:	1aea      	subs	r2, r5, r3
  323e82:	1192      	asrs	r2, r2, #6
  323e84:	2a00      	cmp	r2, #0
  323e86:	d071      	beq.n	323f6c <_ZN12MetroManager16updatePrePhysicsEv+0x110>
  323e88:	2200      	movs	r2, #0
  323e8a:	9201      	str	r2, [sp, #4]
  323e8c:	4693      	mov	fp, r2
  323e8e:	2201      	movs	r2, #1
  323e90:	4252      	negs	r2, r2
  323e92:	9200      	str	r2, [sp, #0]
  323e94:	9a01      	ldr	r2, [sp, #4]
  323e96:	1c19      	adds	r1, r3, #0
  323e98:	2400      	movs	r4, #0
  323e9a:	0192      	lsls	r2, r2, #6
  323e9c:	4691      	mov	r9, r2
  323e9e:	4449      	add	r1, r9
  323ea0:	684a      	ldr	r2, [r1, #4]
  323ea2:	2a00      	cmp	r2, #0
  323ea4:	d04e      	beq.n	323f44 <_ZN12MetroManager16updatePrePhysicsEv+0xe8>
  323ea6:	4649      	mov	r1, r9
  323ea8:	1842      	adds	r2, r0, r1
  323eaa:	6852      	ldr	r2, [r2, #4]
  323eac:	6ed1      	ldr	r1, [r2, #108]
  323eae:	6e92      	ldr	r2, [r2, #104]
  323eb0:	1a8a      	subs	r2, r1, r2
  323eb2:	2a17      	cmp	r2, #23
  323eb4:	dd46      	ble.n	323f44 <_ZN12MetroManager16updatePrePhysicsEv+0xe8>
  323eb6:	aa06      	add	r2, sp, #24
  323eb8:	a803      	add	r0, sp, #12
  323eba:	2700      	movs	r7, #0
  323ebc:	4690      	mov	r8, r2
  323ebe:	4682      	mov	sl, r0
  323ec0:	ad09      	add	r5, sp, #36
  323ec2:	4641      	mov	r1, r8
  323ec4:	4652      	mov	r2, sl
  323ec6:	600c      	str	r4, [r1, #0]
  323ec8:	604c      	str	r4, [r1, #4]
  323eca:	608c      	str	r4, [r1, #8]
  323ecc:	6014      	str	r4, [r2, #0]
  323ece:	6054      	str	r4, [r2, #4]
  323ed0:	6094      	str	r4, [r2, #8]
  323ed2:	444b      	add	r3, r9
  323ed4:	1c39      	adds	r1, r7, #0
  323ed6:	6858      	ldr	r0, [r3, #4]
  323ed8:	4642      	mov	r2, r8
  323eda:	f002 ff5d 	bl	326d98 <_ZNK4Path11getWaypointEiRN6glitch4core8vector3dIfEE>
  323ede:	6833      	ldr	r3, [r6, #0]
  323ee0:	3701      	adds	r7, #1
  323ee2:	1c39      	adds	r1, r7, #0
  323ee4:	444b      	add	r3, r9
  323ee6:	6858      	ldr	r0, [r3, #4]
  323ee8:	4652      	mov	r2, sl
  323eea:	f002 ff55 	bl	326d98 <_ZNK4Path11getWaypointEiRN6glitch4core8vector3dIfEE>
  323eee:	465b      	mov	r3, fp
  323ef0:	702b      	strb	r3, [r5, #0]
  323ef2:	706b      	strb	r3, [r5, #1]
  323ef4:	4668      	mov	r0, sp
  323ef6:	7800      	ldrb	r0, [r0, #0]
  323ef8:	70eb      	strb	r3, [r5, #3]
  323efa:	4651      	mov	r1, sl
  323efc:	70a8      	strb	r0, [r5, #2]
  323efe:	682a      	ldr	r2, [r5, #0]
  323f00:	4640      	mov	r0, r8
  323f02:	f76e fc2b 	bl	29275c <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  323f06:	6833      	ldr	r3, [r6, #0]
  323f08:	4648      	mov	r0, r9
  323f0a:	181a      	adds	r2, r3, r0
  323f0c:	6852      	ldr	r2, [r2, #4]
  323f0e:	1c19      	adds	r1, r3, #0
  323f10:	6ed0      	ldr	r0, [r2, #108]
  323f12:	6e92      	ldr	r2, [r2, #104]
  323f14:	1a82      	subs	r2, r0, r2
  323f16:	481b      	ldr	r0, [pc, #108]	(323f84 <_ZN12MetroManager16updatePrePhysicsEv+0x128>)
  323f18:	1092      	asrs	r2, r2, #2
  323f1a:	4342      	muls	r2, r0
  323f1c:	3a01      	subs	r2, #1
  323f1e:	42ba      	cmp	r2, r7
  323f20:	dccf      	bgt.n	323ec2 <_ZN12MetroManager16updatePrePhysicsEv+0x66>
  323f22:	6875      	ldr	r5, [r6, #4]
  323f24:	9a01      	ldr	r2, [sp, #4]
  323f26:	3201      	adds	r2, #1
  323f28:	9201      	str	r2, [sp, #4]
  323f2a:	9801      	ldr	r0, [sp, #4]
  323f2c:	1a6a      	subs	r2, r5, r1
  323f2e:	1192      	asrs	r2, r2, #6
  323f30:	4290      	cmp	r0, r2
  323f32:	d20d      	bcs.n	323f50 <_ZN12MetroManager16updatePrePhysicsEv+0xf4>
  323f34:	9a01      	ldr	r2, [sp, #4]
  323f36:	1c08      	adds	r0, r1, #0
  323f38:	0192      	lsls	r2, r2, #6
  323f3a:	4691      	mov	r9, r2
  323f3c:	4449      	add	r1, r9
  323f3e:	684a      	ldr	r2, [r1, #4]
  323f40:	2a00      	cmp	r2, #0
  323f42:	d1b0      	bne.n	323ea6 <_ZN12MetroManager16updatePrePhysicsEv+0x4a>
  323f44:	1c01      	adds	r1, r0, #0
  323f46:	e7ed      	b.n	323f24 <_ZN12MetroManager16updatePrePhysicsEv+0xc8>
  323f48:	6801      	ldr	r1, [r0, #0]
  323f4a:	6842      	ldr	r2, [r0, #4]
  323f4c:	1a52      	subs	r2, r2, r1
  323f4e:	1192      	asrs	r2, r2, #6
  323f50:	2400      	movs	r4, #0
  323f52:	2a00      	cmp	r2, #0
  323f54:	d00a      	beq.n	323f6c <_ZN12MetroManager16updatePrePhysicsEv+0x110>
  323f56:	01a0      	lsls	r0, r4, #6
  323f58:	1808      	adds	r0, r1, r0
  323f5a:	f7ff fe87 	bl	323c6c <_ZN12MetroManager9MetroPath16updatePrePhysicsEv>
  323f5e:	6831      	ldr	r1, [r6, #0]
  323f60:	6873      	ldr	r3, [r6, #4]
  323f62:	3401      	adds	r4, #1
  323f64:	1a5b      	subs	r3, r3, r1
  323f66:	119b      	asrs	r3, r3, #6
  323f68:	429c      	cmp	r4, r3
  323f6a:	d3f4      	bcc.n	323f56 <_ZN12MetroManager16updatePrePhysicsEv+0xfa>
  323f6c:	b00b      	add	sp, #44
  323f6e:	bc3c      	pop	{r2, r3, r4, r5}
  323f70:	4690      	mov	r8, r2
  323f72:	4699      	mov	r9, r3
  323f74:	46a2      	mov	sl, r4
  323f76:	46ab      	mov	fp, r5
  323f78:	bdf0      	pop	{r4, r5, r6, r7, pc}
  323f7a:	46c0      	nop			(mov r8, r8)
  323f7c:	0034fd16 	.word	0x0034fd16
  323f80:	00000d10 	.word	0x00000d10
  323f84:	aaaaaaab 	.word	0xaaaaaaab
