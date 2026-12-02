/* _ZN12FollowCamera6updateEf
 * FollowCamera::update(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60705
 * Address: 0x00352c79  Size: 0x2f4
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:FollowCamera
 * Source file candidate: FollowCamera.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60705
 * Status: analysis listing
 */

00352c78 <_ZN12FollowCamera6updateEf>:
  352c78:	b5f0      	push	{r4, r5, r6, r7, lr}
  352c7a:	465f      	mov	r7, fp
  352c7c:	4656      	mov	r6, sl
  352c7e:	464d      	mov	r5, r9
  352c80:	4644      	mov	r4, r8
  352c82:	b4f0      	push	{r4, r5, r6, r7}
  352c84:	2320      	movs	r3, #32
  352c86:	4daf      	ldr	r5, [pc, #700]	(352f44 <_ZN12FollowCamera6updateEf+0x2cc>)
  352c88:	5cc3      	ldrb	r3, [r0, r3]
  352c8a:	b09f      	sub	sp, #124
  352c8c:	447d      	add	r5, pc
  352c8e:	1c04      	adds	r4, r0, #0
  352c90:	2b00      	cmp	r3, #0
  352c92:	d112      	bne.n	352cba <_ZN12FollowCamera6updateEf+0x42>
  352c94:	6846      	ldr	r6, [r0, #4]
  352c96:	6932      	ldr	r2, [r6, #16]
  352c98:	2a00      	cmp	r2, #0
  352c9a:	d004      	beq.n	352ca6 <_ZN12FollowCamera6updateEf+0x2e>
  352c9c:	238e      	movs	r3, #142
  352c9e:	005b      	lsls	r3, r3, #1
  352ca0:	58d3      	ldr	r3, [r2, r3]
  352ca2:	07da      	lsls	r2, r3, #31
  352ca4:	d40a      	bmi.n	352cbc <_ZN12FollowCamera6updateEf+0x44>
  352ca6:	f7fe f8e1 	bl	350e6c <_ZN13CameraManager11getInstanceEv>
  352caa:	21fa      	movs	r1, #250
  352cac:	6cc0      	ldr	r0, [r0, #76]
  352cae:	0589      	lsls	r1, r1, #22
  352cb0:	f72b ee64 	blx	27e97c <_stack+0x1fe97c>
  352cb4:	2800      	cmp	r0, #0
  352cb6:	d000      	beq.n	352cba <_ZN12FollowCamera6updateEf+0x42>
  352cb8:	e12d      	b.n	352f16 <_ZN12FollowCamera6updateEf+0x29e>
  352cba:	6866      	ldr	r6, [r4, #4]
  352cbc:	2e00      	cmp	r6, #0
  352cbe:	d100      	bne.n	352cc2 <_ZN12FollowCamera6updateEf+0x4a>
  352cc0:	e0be      	b.n	352e40 <_ZN12FollowCamera6updateEf+0x1c8>
  352cc2:	4ba1      	ldr	r3, [pc, #644]	(352f48 <_ZN12FollowCamera6updateEf+0x2d0>)
  352cc4:	58eb      	ldr	r3, [r5, r3]
  352cc6:	681b      	ldr	r3, [r3, #0]
  352cc8:	6b1b      	ldr	r3, [r3, #48]
  352cca:	885a      	ldrh	r2, [r3, #2]
  352ccc:	4b9f      	ldr	r3, [pc, #636]	(352f4c <_ZN12FollowCamera6updateEf+0x2d4>)
  352cce:	429a      	cmp	r2, r3
  352cd0:	d100      	bne.n	352cd4 <_ZN12FollowCamera6updateEf+0x5c>
  352cd2:	e129      	b.n	352f28 <_ZN12FollowCamera6updateEf+0x2b0>
  352cd4:	6b21      	ldr	r1, [r4, #48]
  352cd6:	6920      	ldr	r0, [r4, #16]
  352cd8:	f72b ede4 	blx	27e8a4 <_stack+0x1fe8a4>
  352cdc:	6833      	ldr	r3, [r6, #0]
  352cde:	ad1b      	add	r5, sp, #108
  352ce0:	1c31      	adds	r1, r6, #0
  352ce2:	6ddb      	ldr	r3, [r3, #92]
  352ce4:	4681      	mov	r9, r0
  352ce6:	1c28      	adds	r0, r5, #0
  352ce8:	4798      	blx	r3
  352cea:	991b      	ldr	r1, [sp, #108]
  352cec:	68a0      	ldr	r0, [r4, #8]
  352cee:	f72b edda 	blx	27e8a4 <_stack+0x1fe8a4>
  352cf2:	6869      	ldr	r1, [r5, #4]
  352cf4:	1c06      	adds	r6, r0, #0
  352cf6:	68e0      	ldr	r0, [r4, #12]
  352cf8:	f72b edd4 	blx	27e8a4 <_stack+0x1fe8a4>
  352cfc:	68a9      	ldr	r1, [r5, #8]
  352cfe:	1c07      	adds	r7, r0, #0
  352d00:	6920      	ldr	r0, [r4, #16]
  352d02:	f72b edd0 	blx	27e8a4 <_stack+0x1fe8a4>
  352d06:	1c31      	adds	r1, r6, #0
  352d08:	1c05      	adds	r5, r0, #0
  352d0a:	1c30      	adds	r0, r6, #0
  352d0c:	f72c ea3e 	blx	27f18c <_stack+0x1ff18c>
  352d10:	1c39      	adds	r1, r7, #0
  352d12:	1c06      	adds	r6, r0, #0
  352d14:	1c38      	adds	r0, r7, #0
  352d16:	f72c ea3a 	blx	27f18c <_stack+0x1ff18c>
  352d1a:	1c01      	adds	r1, r0, #0
  352d1c:	1c30      	adds	r0, r6, #0
  352d1e:	f72c e95e 	blx	27efdc <_stack+0x1fefdc>
  352d22:	1c29      	adds	r1, r5, #0
  352d24:	1c06      	adds	r6, r0, #0
  352d26:	1c28      	adds	r0, r5, #0
  352d28:	f72c ea30 	blx	27f18c <_stack+0x1ff18c>
  352d2c:	1c01      	adds	r1, r0, #0
  352d2e:	1c30      	adds	r0, r6, #0
  352d30:	f72c e954 	blx	27efdc <_stack+0x1fefdc>
  352d34:	f72b ee2e 	blx	27e994 <_stack+0x1fe994>
  352d38:	4b85      	ldr	r3, [pc, #532]	(352f50 <_ZN12FollowCamera6updateEf+0x2d8>)
  352d3a:	4298      	cmp	r0, r3
  352d3c:	dd00      	ble.n	352d40 <_ZN12FollowCamera6updateEf+0xc8>
  352d3e:	e086      	b.n	352e4e <_ZN12FollowCamera6updateEf+0x1d6>
  352d40:	2201      	movs	r2, #1
  352d42:	232c      	movs	r3, #44
  352d44:	54e2      	strb	r2, [r4, r3]
  352d46:	6861      	ldr	r1, [r4, #4]
  352d48:	4b82      	ldr	r3, [pc, #520]	(352f54 <_ZN12FollowCamera6updateEf+0x2dc>)
  352d4a:	5ccb      	ldrb	r3, [r1, r3]
  352d4c:	2b00      	cmp	r3, #0
  352d4e:	d02d      	beq.n	352dac <_ZN12FollowCamera6updateEf+0x134>
  352d50:	4d81      	ldr	r5, [pc, #516]	(352f58 <_ZN12FollowCamera6updateEf+0x2e0>)
  352d52:	594b      	ldr	r3, [r1, r5]
  352d54:	2b00      	cmp	r3, #0
  352d56:	d029      	beq.n	352dac <_ZN12FollowCamera6updateEf+0x134>
  352d58:	680a      	ldr	r2, [r1, #0]
  352d5a:	2394      	movs	r3, #148
  352d5c:	005b      	lsls	r3, r3, #1
  352d5e:	58d3      	ldr	r3, [r2, r3]
  352d60:	ae12      	add	r6, sp, #72
  352d62:	1c30      	adds	r0, r6, #0
  352d64:	469a      	mov	sl, r3
  352d66:	6dd3      	ldr	r3, [r2, #92]
  352d68:	4798      	blx	r3
  352d6a:	6867      	ldr	r7, [r4, #4]
  352d6c:	5979      	ldr	r1, [r7, r5]
  352d6e:	ad0f      	add	r5, sp, #60
  352d70:	1c28      	adds	r0, r5, #0
  352d72:	680b      	ldr	r3, [r1, #0]
  352d74:	6ddb      	ldr	r3, [r3, #92]
  352d76:	4798      	blx	r3
  352d78:	6869      	ldr	r1, [r5, #4]
  352d7a:	6870      	ldr	r0, [r6, #4]
  352d7c:	f72b ed92 	blx	27e8a4 <_stack+0x1fe8a4>
  352d80:	68a9      	ldr	r1, [r5, #8]
  352d82:	4680      	mov	r8, r0
  352d84:	68b0      	ldr	r0, [r6, #8]
  352d86:	f72b ed8e 	blx	27e8a4 <_stack+0x1fe8a4>
  352d8a:	990f      	ldr	r1, [sp, #60]
  352d8c:	1c06      	adds	r6, r0, #0
  352d8e:	9812      	ldr	r0, [sp, #72]
  352d90:	f72b ed88 	blx	27e8a4 <_stack+0x1fe8a4>
  352d94:	ad0c      	add	r5, sp, #48
  352d96:	4643      	mov	r3, r8
  352d98:	900c      	str	r0, [sp, #48]
  352d9a:	606b      	str	r3, [r5, #4]
  352d9c:	60ae      	str	r6, [r5, #8]
  352d9e:	1c28      	adds	r0, r5, #0
  352da0:	f73d f86a 	bl	28fe78 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  352da4:	1c01      	adds	r1, r0, #0
  352da6:	1c38      	adds	r0, r7, #0
  352da8:	47d0      	blx	sl
  352daa:	6861      	ldr	r1, [r4, #4]
  352dac:	680a      	ldr	r2, [r1, #0]
  352dae:	2396      	movs	r3, #150
  352db0:	005b      	lsls	r3, r3, #1
  352db2:	58d3      	ldr	r3, [r2, r3]
  352db4:	1c08      	adds	r0, r1, #0
  352db6:	4798      	blx	r3
  352db8:	6802      	ldr	r2, [r0, #0]
  352dba:	6846      	ldr	r6, [r0, #4]
  352dbc:	6887      	ldr	r7, [r0, #8]
  352dbe:	6860      	ldr	r0, [r4, #4]
  352dc0:	4692      	mov	sl, r2
  352dc2:	2394      	movs	r3, #148
  352dc4:	6802      	ldr	r2, [r0, #0]
  352dc6:	ad09      	add	r5, sp, #36
  352dc8:	58d3      	ldr	r3, [r2, r3]
  352dca:	4798      	blx	r3
  352dcc:	6861      	ldr	r1, [r4, #4]
  352dce:	6320      	str	r0, [r4, #48]
  352dd0:	1c28      	adds	r0, r5, #0
  352dd2:	680b      	ldr	r3, [r1, #0]
  352dd4:	6ddb      	ldr	r3, [r3, #92]
  352dd6:	4798      	blx	r3
  352dd8:	6863      	ldr	r3, [r4, #4]
  352dda:	4a60      	ldr	r2, [pc, #384]	(352f5c <_ZN12FollowCamera6updateEf+0x2e4>)
  352ddc:	5c9a      	ldrb	r2, [r3, r2]
  352dde:	2a00      	cmp	r2, #0
  352de0:	d000      	beq.n	352de4 <_ZN12FollowCamera6updateEf+0x16c>
  352de2:	e07a      	b.n	352eda <_ZN12FollowCamera6updateEf+0x262>
  352de4:	1c30      	adds	r0, r6, #0
  352de6:	495e      	ldr	r1, [pc, #376]	(352f60 <_ZN12FollowCamera6updateEf+0x2e8>)
  352de8:	f72c e9d0 	blx	27f18c <_stack+0x1ff18c>
  352dec:	6869      	ldr	r1, [r5, #4]
  352dee:	f72c e8f6 	blx	27efdc <_stack+0x1fefdc>
  352df2:	495b      	ldr	r1, [pc, #364]	(352f60 <_ZN12FollowCamera6updateEf+0x2e8>)
  352df4:	4680      	mov	r8, r0
  352df6:	1c38      	adds	r0, r7, #0
  352df8:	f72c e9c8 	blx	27f18c <_stack+0x1ff18c>
  352dfc:	68a9      	ldr	r1, [r5, #8]
  352dfe:	f72c e8ee 	blx	27efdc <_stack+0x1fefdc>
  352e02:	4957      	ldr	r1, [pc, #348]	(352f60 <_ZN12FollowCamera6updateEf+0x2e8>)
  352e04:	1c07      	adds	r7, r0, #0
  352e06:	4650      	mov	r0, sl
  352e08:	f72c e9c0 	blx	27f18c <_stack+0x1ff18c>
  352e0c:	9909      	ldr	r1, [sp, #36]
  352e0e:	f72c e8e6 	blx	27efdc <_stack+0x1fefdc>
  352e12:	ae03      	add	r6, sp, #12
  352e14:	4643      	mov	r3, r8
  352e16:	6073      	str	r3, [r6, #4]
  352e18:	9003      	str	r0, [sp, #12]
  352e1a:	1c31      	adds	r1, r6, #0
  352e1c:	1c20      	adds	r0, r4, #0
  352e1e:	60b7      	str	r7, [r6, #8]
  352e20:	f7fd f8aa 	bl	34ff78 <_ZN6Camera11setPositionERKN6glitch4core8vector3dIfEE>
  352e24:	6b20      	ldr	r0, [r4, #48]
  352e26:	4649      	mov	r1, r9
  352e28:	f72c e8d8 	blx	27efdc <_stack+0x1fefdc>
  352e2c:	1c29      	adds	r1, r5, #0
  352e2e:	6120      	str	r0, [r4, #16]
  352e30:	1c20      	adds	r0, r4, #0
  352e32:	f7fd f8a9 	bl	34ff88 <_ZN6Camera9setLookAtERKN6glitch4core8vector3dIfEE>
  352e36:	6b20      	ldr	r0, [r4, #48]
  352e38:	494a      	ldr	r1, [pc, #296]	(352f64 <_ZN12FollowCamera6updateEf+0x2ec>)
  352e3a:	f72c e8d0 	blx	27efdc <_stack+0x1fefdc>
  352e3e:	61e0      	str	r0, [r4, #28]
  352e40:	b01f      	add	sp, #124
  352e42:	bc3c      	pop	{r2, r3, r4, r5}
  352e44:	4690      	mov	r8, r2
  352e46:	4699      	mov	r9, r3
  352e48:	46a2      	mov	sl, r4
  352e4a:	46ab      	mov	fp, r5
  352e4c:	bdf0      	pop	{r4, r5, r6, r7, pc}
  352e4e:	252c      	movs	r5, #44
  352e50:	5d63      	ldrb	r3, [r4, r5]
  352e52:	2b00      	cmp	r3, #0
  352e54:	d100      	bne.n	352e58 <_ZN12FollowCamera6updateEf+0x1e0>
  352e56:	e776      	b.n	352d46 <_ZN12FollowCamera6updateEf+0xce>
  352e58:	6866      	ldr	r6, [r4, #4]
  352e5a:	2394      	movs	r3, #148
  352e5c:	005b      	lsls	r3, r3, #1
  352e5e:	6832      	ldr	r2, [r6, #0]
  352e60:	af18      	add	r7, sp, #96
  352e62:	1c38      	adds	r0, r7, #0
  352e64:	58d3      	ldr	r3, [r2, r3]
  352e66:	1c21      	adds	r1, r4, #0
  352e68:	9301      	str	r3, [sp, #4]
  352e6a:	6823      	ldr	r3, [r4, #0]
  352e6c:	695b      	ldr	r3, [r3, #20]
  352e6e:	4798      	blx	r3
  352e70:	687b      	ldr	r3, [r7, #4]
  352e72:	68bf      	ldr	r7, [r7, #8]
  352e74:	2280      	movs	r2, #128
  352e76:	0612      	lsls	r2, r2, #24
  352e78:	46b8      	mov	r8, r7
  352e7a:	4640      	mov	r0, r8
  352e7c:	2100      	movs	r1, #0
  352e7e:	4693      	mov	fp, r2
  352e80:	469a      	mov	sl, r3
  352e82:	f72c e984 	blx	27f18c <_stack+0x1ff18c>
  352e86:	44d3      	add	fp, sl
  352e88:	1c01      	adds	r1, r0, #0
  352e8a:	4658      	mov	r0, fp
  352e8c:	f72c e8a6 	blx	27efdc <_stack+0x1fefdc>
  352e90:	2380      	movs	r3, #128
  352e92:	061b      	lsls	r3, r3, #24
  352e94:	9015      	str	r0, [sp, #84]
  352e96:	1c18      	adds	r0, r3, #0
  352e98:	4440      	add	r0, r8
  352e9a:	2100      	movs	r1, #0
  352e9c:	f72c e976 	blx	27f18c <_stack+0x1ff18c>
  352ea0:	9918      	ldr	r1, [sp, #96]
  352ea2:	f72c e89c 	blx	27efdc <_stack+0x1fefdc>
  352ea6:	9a18      	ldr	r2, [sp, #96]
  352ea8:	2380      	movs	r3, #128
  352eaa:	061b      	lsls	r3, r3, #24
  352eac:	af15      	add	r7, sp, #84
  352eae:	6078      	str	r0, [r7, #4]
  352eb0:	2100      	movs	r1, #0
  352eb2:	18d0      	adds	r0, r2, r3
  352eb4:	f72c e96a 	blx	27f18c <_stack+0x1ff18c>
  352eb8:	2100      	movs	r1, #0
  352eba:	4680      	mov	r8, r0
  352ebc:	4650      	mov	r0, sl
  352ebe:	f72c e966 	blx	27f18c <_stack+0x1ff18c>
  352ec2:	1c01      	adds	r1, r0, #0
  352ec4:	4640      	mov	r0, r8
  352ec6:	f72c e88a 	blx	27efdc <_stack+0x1fefdc>
  352eca:	60b8      	str	r0, [r7, #8]
  352ecc:	1c39      	adds	r1, r7, #0
  352ece:	1c30      	adds	r0, r6, #0
  352ed0:	9a01      	ldr	r2, [sp, #4]
  352ed2:	4790      	blx	r2
  352ed4:	2300      	movs	r3, #0
  352ed6:	5563      	strb	r3, [r4, r5]
  352ed8:	e735      	b.n	352d46 <_ZN12FollowCamera6updateEf+0xce>
  352eda:	aa06      	add	r2, sp, #24
  352edc:	4690      	mov	r8, r2
  352ede:	22ba      	movs	r2, #186
  352ee0:	0092      	lsls	r2, r2, #2
  352ee2:	5899      	ldr	r1, [r3, r2]
  352ee4:	4640      	mov	r0, r8
  352ee6:	f096 fb5b 	bl	3e95a0 <_ZNK6glitch5scene10ISceneNode19getAbsolutePositionEv>
  352eea:	68ab      	ldr	r3, [r5, #8]
  352eec:	4642      	mov	r2, r8
  352eee:	6890      	ldr	r0, [r2, #8]
  352ef0:	1c19      	adds	r1, r3, #0
  352ef2:	469b      	mov	fp, r3
  352ef4:	f72b ecd6 	blx	27e8a4 <_stack+0x1fe8a4>
  352ef8:	491b      	ldr	r1, [pc, #108]	(352f68 <_ZN12FollowCamera6updateEf+0x2f0>)
  352efa:	f72b ecd4 	blx	27e8a4 <_stack+0x1fe8a4>
  352efe:	4680      	mov	r8, r0
  352f00:	4641      	mov	r1, r8
  352f02:	4658      	mov	r0, fp
  352f04:	f72c e86a 	blx	27efdc <_stack+0x1fefdc>
  352f08:	60a8      	str	r0, [r5, #8]
  352f0a:	6b20      	ldr	r0, [r4, #48]
  352f0c:	4641      	mov	r1, r8
  352f0e:	f72c e866 	blx	27efdc <_stack+0x1fefdc>
  352f12:	6320      	str	r0, [r4, #48]
  352f14:	e766      	b.n	352de4 <_ZN12FollowCamera6updateEf+0x16c>
  352f16:	6860      	ldr	r0, [r4, #4]
  352f18:	2800      	cmp	r0, #0
  352f1a:	d00f      	beq.n	352f3c <_ZN12FollowCamera6updateEf+0x2c4>
  352f1c:	3804      	subs	r0, #4
  352f1e:	6803      	ldr	r3, [r0, #0]
  352f20:	6b5b      	ldr	r3, [r3, #52]
  352f22:	2100      	movs	r1, #0
  352f24:	4798      	blx	r3
  352f26:	e6c8      	b.n	352cba <_ZN12FollowCamera6updateEf+0x42>
  352f28:	1c31      	adds	r1, r6, #0
  352f2a:	2200      	movs	r2, #0
  352f2c:	1c20      	adds	r0, r4, #0
  352f2e:	f7ff fd4f 	bl	3529d0 <_ZN12FollowCamera5_initEP11LevelObjecti>
  352f32:	2201      	movs	r2, #1
  352f34:	232c      	movs	r3, #44
  352f36:	54e2      	strb	r2, [r4, r3]
  352f38:	6866      	ldr	r6, [r4, #4]
  352f3a:	e6cb      	b.n	352cd4 <_ZN12FollowCamera6updateEf+0x5c>
  352f3c:	6803      	ldr	r3, [r0, #0]
  352f3e:	2000      	movs	r0, #0
  352f40:	6b5b      	ldr	r3, [r3, #52]
  352f42:	e7ee      	b.n	352f22 <_ZN12FollowCamera6updateEf+0x2aa>
  352f44:	00320ef8 	.word	0x00320ef8
  352f48:	00000a24 	.word	0x00000a24
  352f4c:	00005ffd 	.word	0x00005ffd
  352f50:	00031704 	.word	0x00031704
  352f54:	00000676 	.word	0x00000676
  352f58:	0000064c 	.word	0x0000064c
  352f5c:	00000456 	.word	0x00000456
  352f60:	43e10000 	.word	0x43e10000
  352f64:	43340000 	.word	0x43340000
  352f68:	42b6f9b4 	.word	0x42b6f9b4
