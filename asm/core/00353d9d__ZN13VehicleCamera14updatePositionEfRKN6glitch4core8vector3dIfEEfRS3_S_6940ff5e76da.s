/* _ZN13VehicleCamera14updatePositionEfRKN6glitch4core8vector3dIfEEfRS3_S6_ff
 * VehicleCamera::updatePosition(float, glitch::core::vector3d<float> const&, float, glitch::core::vector3d<float>&, glitch::core::vector3d<float>&, float, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56108
 * Address: 0x00353d9d  Size: 0x1d8
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:VehicleCamera
 * Source file candidate: VehicleCamera.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56108
 * Status: analysis listing
 */

00353d9c <_ZN13VehicleCamera14updatePositionEfRKN6glitch4core8vector3dIfEEfRS3_S6_ff>:
  353d9c:	b5f0      	push	{r4, r5, r6, r7, lr}
  353d9e:	465f      	mov	r7, fp
  353da0:	4656      	mov	r6, sl
  353da2:	464d      	mov	r5, r9
  353da4:	4644      	mov	r4, r8
  353da6:	b4f0      	push	{r4, r5, r6, r7}
  353da8:	b095      	sub	sp, #84
  353daa:	469a      	mov	sl, r3
  353dac:	9b1e      	ldr	r3, [sp, #120]
  353dae:	1c04      	adds	r4, r0, #0
  353db0:	468b      	mov	fp, r1
  353db2:	68c0      	ldr	r0, [r0, #12]
  353db4:	6851      	ldr	r1, [r2, #4]
  353db6:	1c15      	adds	r5, r2, #0
  353db8:	4699      	mov	r9, r3
  353dba:	f72a ed74 	blx	27e8a4 <_stack+0x1fe8a4>
  353dbe:	68a9      	ldr	r1, [r5, #8]
  353dc0:	1c07      	adds	r7, r0, #0
  353dc2:	6920      	ldr	r0, [r4, #16]
  353dc4:	f72a ed6e 	blx	27e8a4 <_stack+0x1fe8a4>
  353dc8:	6829      	ldr	r1, [r5, #0]
  353dca:	4680      	mov	r8, r0
  353dcc:	68a0      	ldr	r0, [r4, #8]
  353dce:	f72a ed6a 	blx	27e8a4 <_stack+0x1fe8a4>
  353dd2:	ae11      	add	r6, sp, #68
  353dd4:	4643      	mov	r3, r8
  353dd6:	9011      	str	r0, [sp, #68]
  353dd8:	6077      	str	r7, [r6, #4]
  353dda:	60b3      	str	r3, [r6, #8]
  353ddc:	1c30      	adds	r0, r6, #0
  353dde:	f73c f84b 	bl	28fe78 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  353de2:	464b      	mov	r3, r9
  353de4:	6819      	ldr	r1, [r3, #0]
  353de6:	9811      	ldr	r0, [sp, #68]
  353de8:	f72b e9d0 	blx	27f18c <_stack+0x1ff18c>
  353dec:	464b      	mov	r3, r9
  353dee:	6859      	ldr	r1, [r3, #4]
  353df0:	1c07      	adds	r7, r0, #0
  353df2:	6870      	ldr	r0, [r6, #4]
  353df4:	f72b e9ca 	blx	27f18c <_stack+0x1ff18c>
  353df8:	1c01      	adds	r1, r0, #0
  353dfa:	1c38      	adds	r0, r7, #0
  353dfc:	f72b e8ee 	blx	27efdc <_stack+0x1fefdc>
  353e00:	464b      	mov	r3, r9
  353e02:	6899      	ldr	r1, [r3, #8]
  353e04:	1c07      	adds	r7, r0, #0
  353e06:	68b0      	ldr	r0, [r6, #8]
  353e08:	f72b e9c0 	blx	27f18c <_stack+0x1ff18c>
  353e0c:	1c01      	adds	r1, r0, #0
  353e0e:	1c38      	adds	r0, r7, #0
  353e10:	f72b e8e4 	blx	27efdc <_stack+0x1fefdc>
  353e14:	f72a ed5e 	blx	27e8d4 <_stack+0x1fe8d4>
  353e18:	6d61      	ldr	r1, [r4, #84]
  353e1a:	1c07      	adds	r7, r0, #0
  353e1c:	4658      	mov	r0, fp
  353e1e:	f72b e9b6 	blx	27f18c <_stack+0x1ff18c>
  353e22:	4953      	ldr	r1, [pc, #332]	(353f70 <_ZN13VehicleCamera14updatePositionEfRKN6glitch4core8vector3dIfEEfRS3_S6_ff+0x1d4>)
  353e24:	4680      	mov	r8, r0
  353e26:	f72b e9b2 	blx	27f18c <_stack+0x1ff18c>
  353e2a:	4951      	ldr	r1, [pc, #324]	(353f70 <_ZN13VehicleCamera14updatePositionEfRKN6glitch4core8vector3dIfEEfRS3_S6_ff+0x1d4>)
  353e2c:	9001      	str	r0, [sp, #4]
  353e2e:	1c38      	adds	r0, r7, #0
  353e30:	f72b e9ac 	blx	27f18c <_stack+0x1ff18c>
  353e34:	1c01      	adds	r1, r0, #0
  353e36:	9801      	ldr	r0, [sp, #4]
  353e38:	f72b e8d0 	blx	27efdc <_stack+0x1fefdc>
  353e3c:	9921      	ldr	r1, [sp, #132]
  353e3e:	1c07      	adds	r7, r0, #0
  353e40:	f72a ed9c 	blx	27e97c <_stack+0x1fe97c>
  353e44:	2800      	cmp	r0, #0
  353e46:	d03b      	beq.n	353ec0 <_ZN13VehicleCamera14updatePositionEfRKN6glitch4core8vector3dIfEEfRS3_S6_ff+0x124>
  353e48:	1c38      	adds	r0, r7, #0
  353e4a:	9920      	ldr	r1, [sp, #128]
  353e4c:	f72a efbe 	blx	27edcc <_stack+0x1fedcc>
  353e50:	2800      	cmp	r0, #0
  353e52:	d035      	beq.n	353ec0 <_ZN13VehicleCamera14updatePositionEfRKN6glitch4core8vector3dIfEEfRS3_S6_ff+0x124>
  353e54:	af07      	add	r7, sp, #28
  353e56:	2300      	movs	r3, #0
  353e58:	607b      	str	r3, [r7, #4]
  353e5a:	60bb      	str	r3, [r7, #8]
  353e5c:	9307      	str	r3, [sp, #28]
  353e5e:	23fe      	movs	r3, #254
  353e60:	059b      	lsls	r3, r3, #22
  353e62:	60fb      	str	r3, [r7, #12]
  353e64:	4641      	mov	r1, r8
  353e66:	9a1f      	ldr	r2, [sp, #124]
  353e68:	1c38      	adds	r0, r7, #0
  353e6a:	f751 f90b 	bl	2a5084 <_ZN6glitch4core10quaternion13fromAngleAxisEfRKNS0_8vector3dIfEE>
  353e6e:	1c38      	adds	r0, r7, #0
  353e70:	f73b ffb2 	bl	28fdd8 <_ZN6glitch4core10quaternion9normalizeEv>
  353e74:	2300      	movs	r3, #0
  353e76:	6563      	str	r3, [r4, #84]
  353e78:	ab0e      	add	r3, sp, #56
  353e7a:	1c32      	adds	r2, r6, #0
  353e7c:	4698      	mov	r8, r3
  353e7e:	1c18      	adds	r0, r3, #0
  353e80:	1c39      	adds	r1, r7, #0
  353e82:	f73a fb5f 	bl	28e544 <_ZNK6glitch4core10quaternionmlERKNS0_8vector3dIfEE>
  353e86:	4643      	mov	r3, r8
  353e88:	6859      	ldr	r1, [r3, #4]
  353e8a:	4650      	mov	r0, sl
  353e8c:	f72b e97e 	blx	27f18c <_stack+0x1ff18c>
  353e90:	6869      	ldr	r1, [r5, #4]
  353e92:	f72b e8a4 	blx	27efdc <_stack+0x1fefdc>
  353e96:	4643      	mov	r3, r8
  353e98:	9001      	str	r0, [sp, #4]
  353e9a:	6899      	ldr	r1, [r3, #8]
  353e9c:	4650      	mov	r0, sl
  353e9e:	f72b e976 	blx	27f18c <_stack+0x1ff18c>
  353ea2:	68a9      	ldr	r1, [r5, #8]
  353ea4:	f72b e89a 	blx	27efdc <_stack+0x1fefdc>
  353ea8:	990e      	ldr	r1, [sp, #56]
  353eaa:	1c07      	adds	r7, r0, #0
  353eac:	4650      	mov	r0, sl
  353eae:	f72b e96e 	blx	27f18c <_stack+0x1ff18c>
  353eb2:	6829      	ldr	r1, [r5, #0]
  353eb4:	f72b e892 	blx	27efdc <_stack+0x1fefdc>
  353eb8:	9b01      	ldr	r3, [sp, #4]
  353eba:	60a0      	str	r0, [r4, #8]
  353ebc:	6127      	str	r7, [r4, #16]
  353ebe:	60e3      	str	r3, [r4, #12]
  353ec0:	af03      	add	r7, sp, #12
  353ec2:	2300      	movs	r3, #0
  353ec4:	607b      	str	r3, [r7, #4]
  353ec6:	60bb      	str	r3, [r7, #8]
  353ec8:	4698      	mov	r8, r3
  353eca:	9303      	str	r3, [sp, #12]
  353ecc:	23fe      	movs	r3, #254
  353ece:	059b      	lsls	r3, r3, #22
  353ed0:	60fb      	str	r3, [r7, #12]
  353ed2:	6d21      	ldr	r1, [r4, #80]
  353ed4:	4658      	mov	r0, fp
  353ed6:	f72b e95a 	blx	27f18c <_stack+0x1ff18c>
  353eda:	464a      	mov	r2, r9
  353edc:	1c01      	adds	r1, r0, #0
  353ede:	1c38      	adds	r0, r7, #0
  353ee0:	f751 f8d0 	bl	2a5084 <_ZN6glitch4core10quaternion13fromAngleAxisEfRKNS0_8vector3dIfEE>
  353ee4:	1c38      	adds	r0, r7, #0
  353ee6:	f73b ff77 	bl	28fdd8 <_ZN6glitch4core10quaternion9normalizeEv>
  353eea:	4643      	mov	r3, r8
  353eec:	6523      	str	r3, [r4, #80]
  353eee:	6869      	ldr	r1, [r5, #4]
  353ef0:	68e0      	ldr	r0, [r4, #12]
  353ef2:	f72a ecd8 	blx	27e8a4 <_stack+0x1fe8a4>
  353ef6:	68a9      	ldr	r1, [r5, #8]
  353ef8:	4680      	mov	r8, r0
  353efa:	6920      	ldr	r0, [r4, #16]
  353efc:	f72a ecd2 	blx	27e8a4 <_stack+0x1fe8a4>
  353f00:	6829      	ldr	r1, [r5, #0]
  353f02:	4681      	mov	r9, r0
  353f04:	68a0      	ldr	r0, [r4, #8]
  353f06:	f72a ecce 	blx	27e8a4 <_stack+0x1fe8a4>
  353f0a:	4643      	mov	r3, r8
  353f0c:	6073      	str	r3, [r6, #4]
  353f0e:	464b      	mov	r3, r9
  353f10:	9011      	str	r0, [sp, #68]
  353f12:	60b3      	str	r3, [r6, #8]
  353f14:	1c30      	adds	r0, r6, #0
  353f16:	f73b ffaf 	bl	28fe78 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  353f1a:	ab0b      	add	r3, sp, #44
  353f1c:	1c32      	adds	r2, r6, #0
  353f1e:	4698      	mov	r8, r3
  353f20:	1c18      	adds	r0, r3, #0
  353f22:	1c39      	adds	r1, r7, #0
  353f24:	f73a fb0e 	bl	28e544 <_ZNK6glitch4core10quaternionmlERKNS0_8vector3dIfEE>
  353f28:	4643      	mov	r3, r8
  353f2a:	6859      	ldr	r1, [r3, #4]
  353f2c:	4650      	mov	r0, sl
  353f2e:	f72b e92e 	blx	27f18c <_stack+0x1ff18c>
  353f32:	6869      	ldr	r1, [r5, #4]
  353f34:	f72b e852 	blx	27efdc <_stack+0x1fefdc>
  353f38:	4643      	mov	r3, r8
  353f3a:	6899      	ldr	r1, [r3, #8]
  353f3c:	1c07      	adds	r7, r0, #0
  353f3e:	4650      	mov	r0, sl
  353f40:	f72b e924 	blx	27f18c <_stack+0x1ff18c>
  353f44:	68a9      	ldr	r1, [r5, #8]
  353f46:	f72b e84a 	blx	27efdc <_stack+0x1fefdc>
  353f4a:	990b      	ldr	r1, [sp, #44]
  353f4c:	1c06      	adds	r6, r0, #0
  353f4e:	4650      	mov	r0, sl
  353f50:	f72b e91c 	blx	27f18c <_stack+0x1ff18c>
  353f54:	6829      	ldr	r1, [r5, #0]
  353f56:	f72b e842 	blx	27efdc <_stack+0x1fefdc>
  353f5a:	b015      	add	sp, #84
  353f5c:	60e7      	str	r7, [r4, #12]
  353f5e:	6126      	str	r6, [r4, #16]
  353f60:	60a0      	str	r0, [r4, #8]
  353f62:	bc3c      	pop	{r2, r3, r4, r5}
  353f64:	4690      	mov	r8, r2
  353f66:	4699      	mov	r9, r3
  353f68:	46a2      	mov	sl, r4
  353f6a:	46ab      	mov	fp, r5
  353f6c:	bdf0      	pop	{r4, r5, r6, r7, pc}
  353f6e:	46c0      	nop			(mov r8, r8)
  353f70:	42652ee0 	.word	0x42652ee0
