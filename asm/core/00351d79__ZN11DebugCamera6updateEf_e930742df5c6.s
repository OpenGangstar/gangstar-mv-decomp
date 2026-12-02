/* _ZN11DebugCamera6updateEf
 * DebugCamera::update(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50643
 * Address: 0x00351d79  Size: 0x128
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:DebugCamera
 * Source file candidate: DebugCamera.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50643
 * Status: analysis listing
 */

00351d78 <_ZN11DebugCamera6updateEf>:
  351d78:	b5f0      	push	{r4, r5, r6, r7, lr}
  351d7a:	4647      	mov	r7, r8
  351d7c:	b480      	push	{r7}
  351d7e:	2320      	movs	r3, #32
  351d80:	5cc3      	ldrb	r3, [r0, r3]
  351d82:	b09a      	sub	sp, #104
  351d84:	1c04      	adds	r4, r0, #0
  351d86:	2b00      	cmp	r3, #0
  351d88:	d103      	bne.n	351d92 <_ZN11DebugCamera6updateEf+0x1a>
  351d8a:	b01a      	add	sp, #104
  351d8c:	bc04      	pop	{r2}
  351d8e:	4690      	mov	r8, r2
  351d90:	bdf0      	pop	{r4, r5, r6, r7, pc}
  351d92:	f7ff ff35 	bl	351c00 <_ZN11DebugCamera17updateTouchInputsEv>
  351d96:	6862      	ldr	r2, [r4, #4]
  351d98:	2a00      	cmp	r2, #0
  351d9a:	d0f6      	beq.n	351d8a <_ZN11DebugCamera6updateEf+0x12>
  351d9c:	23bd      	movs	r3, #189
  351d9e:	ad14      	add	r5, sp, #80
  351da0:	009b      	lsls	r3, r3, #2
  351da2:	58d1      	ldr	r1, [r2, r3]
  351da4:	1c28      	adds	r0, r5, #0
  351da6:	f097 fbfb 	bl	3e95a0 <_ZNK6glitch5scene10ISceneNode19getAbsolutePositionEv>
  351daa:	6861      	ldr	r1, [r4, #4]
  351dac:	ae11      	add	r6, sp, #68
  351dae:	1c30      	adds	r0, r6, #0
  351db0:	680b      	ldr	r3, [r1, #0]
  351db2:	6e9b      	ldr	r3, [r3, #104]
  351db4:	4798      	blx	r3
  351db6:	6870      	ldr	r0, [r6, #4]
  351db8:	4936      	ldr	r1, [pc, #216]	(351e94 <_ZN11DebugCamera6updateEf+0x11c>)
  351dba:	f72d e9e8 	blx	27f18c <_stack+0x1ff18c>
  351dbe:	1c01      	adds	r1, r0, #0
  351dc0:	6868      	ldr	r0, [r5, #4]
  351dc2:	f72c ed70 	blx	27e8a4 <_stack+0x1fe8a4>
  351dc6:	4933      	ldr	r1, [pc, #204]	(351e94 <_ZN11DebugCamera6updateEf+0x11c>)
  351dc8:	1c07      	adds	r7, r0, #0
  351dca:	68b0      	ldr	r0, [r6, #8]
  351dcc:	f72d e9de 	blx	27f18c <_stack+0x1ff18c>
  351dd0:	1c01      	adds	r1, r0, #0
  351dd2:	68a8      	ldr	r0, [r5, #8]
  351dd4:	f72c ed66 	blx	27e8a4 <_stack+0x1fe8a4>
  351dd8:	492e      	ldr	r1, [pc, #184]	(351e94 <_ZN11DebugCamera6updateEf+0x11c>)
  351dda:	1c05      	adds	r5, r0, #0
  351ddc:	9811      	ldr	r0, [sp, #68]
  351dde:	f72d e9d6 	blx	27f18c <_stack+0x1ff18c>
  351de2:	1c01      	adds	r1, r0, #0
  351de4:	9814      	ldr	r0, [sp, #80]
  351de6:	f72c ed5e 	blx	27e8a4 <_stack+0x1fe8a4>
  351dea:	ae17      	add	r6, sp, #92
  351dec:	6077      	str	r7, [r6, #4]
  351dee:	60b5      	str	r5, [r6, #8]
  351df0:	6863      	ldr	r3, [r4, #4]
  351df2:	9017      	str	r0, [sp, #92]
  351df4:	af0e      	add	r7, sp, #56
  351df6:	6918      	ldr	r0, [r3, #16]
  351df8:	ad01      	add	r5, sp, #4
  351dfa:	6803      	ldr	r3, [r0, #0]
  351dfc:	6b9b      	ldr	r3, [r3, #56]
  351dfe:	4798      	blx	r3
  351e00:	6861      	ldr	r1, [r4, #4]
  351e02:	1c38      	adds	r0, r7, #0
  351e04:	680b      	ldr	r3, [r1, #0]
  351e06:	6e5b      	ldr	r3, [r3, #100]
  351e08:	4798      	blx	r3
  351e0a:	6861      	ldr	r1, [r4, #4]
  351e0c:	ab0b      	add	r3, sp, #44
  351e0e:	4698      	mov	r8, r3
  351e10:	680b      	ldr	r3, [r1, #0]
  351e12:	4640      	mov	r0, r8
  351e14:	6e9b      	ldr	r3, [r3, #104]
  351e16:	4798      	blx	r3
  351e18:	1c20      	adds	r0, r4, #0
  351e1a:	1c31      	adds	r1, r6, #0
  351e1c:	f7fe f8ac 	bl	34ff78 <_ZN6Camera11setPositionERKN6glitch4core8vector3dIfEE>
  351e20:	2300      	movs	r3, #0
  351e22:	606b      	str	r3, [r5, #4]
  351e24:	60ab      	str	r3, [r5, #8]
  351e26:	9301      	str	r3, [sp, #4]
  351e28:	23fe      	movs	r3, #254
  351e2a:	059b      	lsls	r3, r3, #22
  351e2c:	60eb      	str	r3, [r5, #12]
  351e2e:	6ae0      	ldr	r0, [r4, #44]
  351e30:	4919      	ldr	r1, [pc, #100]	(351e98 <_ZN11DebugCamera6updateEf+0x120>)
  351e32:	f72d e9ac 	blx	27f18c <_stack+0x1ff18c>
  351e36:	1c3a      	adds	r2, r7, #0
  351e38:	1c01      	adds	r1, r0, #0
  351e3a:	1c28      	adds	r0, r5, #0
  351e3c:	f753 f922 	bl	2a5084 <_ZN6glitch4core10quaternion13fromAngleAxisEfRKNS0_8vector3dIfEE>
  351e40:	af08      	add	r7, sp, #32
  351e42:	1c28      	adds	r0, r5, #0
  351e44:	f73d ffc8 	bl	28fdd8 <_ZN6glitch4core10quaternion9normalizeEv>
  351e48:	4642      	mov	r2, r8
  351e4a:	1c38      	adds	r0, r7, #0
  351e4c:	1c29      	adds	r1, r5, #0
  351e4e:	f73c fb79 	bl	28e544 <_ZNK6glitch4core10quaternionmlERKNS0_8vector3dIfEE>
  351e52:	6878      	ldr	r0, [r7, #4]
  351e54:	4911      	ldr	r1, [pc, #68]	(351e9c <_ZN11DebugCamera6updateEf+0x124>)
  351e56:	f72d e99a 	blx	27f18c <_stack+0x1ff18c>
  351e5a:	6871      	ldr	r1, [r6, #4]
  351e5c:	f72d e8be 	blx	27efdc <_stack+0x1fefdc>
  351e60:	490e      	ldr	r1, [pc, #56]	(351e9c <_ZN11DebugCamera6updateEf+0x124>)
  351e62:	4680      	mov	r8, r0
  351e64:	68b8      	ldr	r0, [r7, #8]
  351e66:	f72d e992 	blx	27f18c <_stack+0x1ff18c>
  351e6a:	68b1      	ldr	r1, [r6, #8]
  351e6c:	f72d e8b6 	blx	27efdc <_stack+0x1fefdc>
  351e70:	490a      	ldr	r1, [pc, #40]	(351e9c <_ZN11DebugCamera6updateEf+0x124>)
  351e72:	1c06      	adds	r6, r0, #0
  351e74:	9808      	ldr	r0, [sp, #32]
  351e76:	f72d e98a 	blx	27f18c <_stack+0x1ff18c>
  351e7a:	9917      	ldr	r1, [sp, #92]
  351e7c:	f72d e8ae 	blx	27efdc <_stack+0x1fefdc>
  351e80:	ad05      	add	r5, sp, #20
  351e82:	4643      	mov	r3, r8
  351e84:	9005      	str	r0, [sp, #20]
  351e86:	606b      	str	r3, [r5, #4]
  351e88:	60ae      	str	r6, [r5, #8]
  351e8a:	1c20      	adds	r0, r4, #0
  351e8c:	1c29      	adds	r1, r5, #0
  351e8e:	f7fe f87b 	bl	34ff88 <_ZN6Camera9setLookAtERKN6glitch4core8vector3dIfEE>
  351e92:	e77a      	b.n	351d8a <_ZN11DebugCamera6updateEf+0x12>
  351e94:	42c80000 	.word	0x42c80000
  351e98:	3c8efa35 	.word	0x3c8efa35
  351e9c:	43960000 	.word	0x43960000
