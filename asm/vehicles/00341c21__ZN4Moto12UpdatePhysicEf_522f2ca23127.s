/* _ZN4Moto12UpdatePhysicEf
 * Moto::UpdatePhysic(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62211
 * Address: 0x00341c21  Size: 0x2044
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Moto
 * Source file candidate: Moto.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62211
 * Status: analysis listing
 */

00341c20 <_ZN4Moto12UpdatePhysicEf>:
  341c20:	b5f0      	push	{r4, r5, r6, r7, lr}
  341c22:	465f      	mov	r7, fp
  341c24:	4656      	mov	r6, sl
  341c26:	464d      	mov	r5, r9
  341c28:	4644      	mov	r4, r8
  341c2a:	b4f0      	push	{r4, r5, r6, r7}
  341c2c:	4af5      	ldr	r2, [pc, #980]	(342004 <_ZN4Moto12UpdatePhysicEf+0x3e4>)
  341c2e:	4bf6      	ldr	r3, [pc, #984]	(342008 <_ZN4Moto12UpdatePhysicEf+0x3e8>)
  341c30:	b0cf      	sub	sp, #316
  341c32:	447a      	add	r2, pc
  341c34:	24ff      	movs	r4, #255
  341c36:	9208      	str	r2, [sp, #32]
  341c38:	1c05      	adds	r5, r0, #0
  341c3a:	00a4      	lsls	r4, r4, #2
  341c3c:	50c1      	str	r1, [r0, r3]
  341c3e:	4689      	mov	r9, r1
  341c40:	1c08      	adds	r0, r1, #0
  341c42:	49f2      	ldr	r1, [pc, #968]	(34200c <_ZN4Moto12UpdatePhysicEf+0x3ec>)
  341c44:	f73d eaa2 	blx	27f18c <_stack+0x1ff18c>
  341c48:	5929      	ldr	r1, [r5, r4]
  341c4a:	f73d e9c8 	blx	27efdc <_stack+0x1fefdc>
  341c4e:	2600      	movs	r6, #0
  341c50:	5128      	str	r0, [r5, r4]
  341c52:	1c31      	adds	r1, r6, #0
  341c54:	f73c efc4 	blx	27ebe0 <_stack+0x1febe0>
  341c58:	2800      	cmp	r0, #0
  341c5a:	d000      	beq.n	341c5e <_ZN4Moto12UpdatePhysicEf+0x3e>
  341c5c:	512e      	str	r6, [r5, r4]
  341c5e:	2384      	movs	r3, #132
  341c60:	58eb      	ldr	r3, [r5, r3]
  341c62:	2b00      	cmp	r3, #0
  341c64:	dd62      	ble.n	341d2c <_ZN4Moto12UpdatePhysicEf+0x10c>
  341c66:	2700      	movs	r7, #0
  341c68:	2388      	movs	r3, #136
  341c6a:	46b8      	mov	r8, r7
  341c6c:	469b      	mov	fp, r3
  341c6e:	1c2e      	adds	r6, r5, #0
  341c70:	6930      	ldr	r0, [r6, #16]
  341c72:	6803      	ldr	r3, [r0, #0]
  341c74:	6b9b      	ldr	r3, [r3, #56]
  341c76:	4798      	blx	r3
  341c78:	1c05      	adds	r5, r0, #0
  341c7a:	4658      	mov	r0, fp
  341c7c:	5834      	ldr	r4, [r6, r0]
  341c7e:	6829      	ldr	r1, [r5, #0]
  341c80:	19e4      	adds	r4, r4, r7
  341c82:	69a0      	ldr	r0, [r4, #24]
  341c84:	f73d ea82 	blx	27f18c <_stack+0x1ff18c>
  341c88:	6929      	ldr	r1, [r5, #16]
  341c8a:	4682      	mov	sl, r0
  341c8c:	69e0      	ldr	r0, [r4, #28]
  341c8e:	f73d ea7e 	blx	27f18c <_stack+0x1ff18c>
  341c92:	1c01      	adds	r1, r0, #0
  341c94:	4650      	mov	r0, sl
  341c96:	f73d e9a2 	blx	27efdc <_stack+0x1fefdc>
  341c9a:	6a29      	ldr	r1, [r5, #32]
  341c9c:	4682      	mov	sl, r0
  341c9e:	6a20      	ldr	r0, [r4, #32]
  341ca0:	f73d ea74 	blx	27f18c <_stack+0x1ff18c>
  341ca4:	1c01      	adds	r1, r0, #0
  341ca6:	4650      	mov	r0, sl
  341ca8:	f73d e998 	blx	27efdc <_stack+0x1fefdc>
  341cac:	6b29      	ldr	r1, [r5, #48]
  341cae:	f73d e996 	blx	27efdc <_stack+0x1fefdc>
  341cb2:	60e0      	str	r0, [r4, #12]
  341cb4:	6869      	ldr	r1, [r5, #4]
  341cb6:	69a0      	ldr	r0, [r4, #24]
  341cb8:	f73d ea68 	blx	27f18c <_stack+0x1ff18c>
  341cbc:	6969      	ldr	r1, [r5, #20]
  341cbe:	4682      	mov	sl, r0
  341cc0:	69e0      	ldr	r0, [r4, #28]
  341cc2:	f73d ea64 	blx	27f18c <_stack+0x1ff18c>
  341cc6:	1c01      	adds	r1, r0, #0
  341cc8:	4650      	mov	r0, sl
  341cca:	f73d e988 	blx	27efdc <_stack+0x1fefdc>
  341cce:	6a69      	ldr	r1, [r5, #36]
  341cd0:	4682      	mov	sl, r0
  341cd2:	6a20      	ldr	r0, [r4, #32]
  341cd4:	f73d ea5a 	blx	27f18c <_stack+0x1ff18c>
  341cd8:	1c01      	adds	r1, r0, #0
  341cda:	4650      	mov	r0, sl
  341cdc:	f73d e97e 	blx	27efdc <_stack+0x1fefdc>
  341ce0:	6b69      	ldr	r1, [r5, #52]
  341ce2:	f73d e97c 	blx	27efdc <_stack+0x1fefdc>
  341ce6:	6120      	str	r0, [r4, #16]
  341ce8:	68a9      	ldr	r1, [r5, #8]
  341cea:	69a0      	ldr	r0, [r4, #24]
  341cec:	f73d ea4e 	blx	27f18c <_stack+0x1ff18c>
  341cf0:	69a9      	ldr	r1, [r5, #24]
  341cf2:	4682      	mov	sl, r0
  341cf4:	69e0      	ldr	r0, [r4, #28]
  341cf6:	f73d ea4a 	blx	27f18c <_stack+0x1ff18c>
  341cfa:	1c01      	adds	r1, r0, #0
  341cfc:	4650      	mov	r0, sl
  341cfe:	f73d e96e 	blx	27efdc <_stack+0x1fefdc>
  341d02:	6aa9      	ldr	r1, [r5, #40]
  341d04:	4682      	mov	sl, r0
  341d06:	6a20      	ldr	r0, [r4, #32]
  341d08:	f73d ea40 	blx	27f18c <_stack+0x1ff18c>
  341d0c:	1c01      	adds	r1, r0, #0
  341d0e:	4650      	mov	r0, sl
  341d10:	f73d e964 	blx	27efdc <_stack+0x1fefdc>
  341d14:	6ba9      	ldr	r1, [r5, #56]
  341d16:	f73d e962 	blx	27efdc <_stack+0x1fefdc>
  341d1a:	2284      	movs	r2, #132
  341d1c:	6160      	str	r0, [r4, #20]
  341d1e:	58b3      	ldr	r3, [r6, r2]
  341d20:	2101      	movs	r1, #1
  341d22:	4488      	add	r8, r1
  341d24:	3748      	adds	r7, #72
  341d26:	4543      	cmp	r3, r8
  341d28:	dca2      	bgt.n	341c70 <_ZN4Moto12UpdatePhysicEf+0x50>
  341d2a:	1c35      	adds	r5, r6, #0
  341d2c:	23a0      	movs	r3, #160
  341d2e:	009b      	lsls	r3, r3, #2
  341d30:	58ec      	ldr	r4, [r5, r3]
  341d32:	2c00      	cmp	r4, #0
  341d34:	d101      	bne.n	341d3a <_ZN4Moto12UpdatePhysicEf+0x11a>
  341d36:	f001 fa6a 	bl	34320e <_ZN4Moto12UpdatePhysicEf+0x15ee>
  341d3a:	238f      	movs	r3, #143
  341d3c:	00db      	lsls	r3, r3, #3
  341d3e:	58e0      	ldr	r0, [r4, r3]
  341d40:	2100      	movs	r1, #0
  341d42:	f73c ef4e 	blx	27ebe0 <_stack+0x1febe0>
  341d46:	2800      	cmp	r0, #0
  341d48:	d100      	bne.n	341d4c <_ZN4Moto12UpdatePhysicEf+0x12c>
  341d4a:	e2c5      	b.n	3422d8 <_ZN4Moto12UpdatePhysicEf+0x6b8>
  341d4c:	6e6b      	ldr	r3, [r5, #100]
  341d4e:	2b00      	cmp	r3, #0
  341d50:	d000      	beq.n	341d54 <_ZN4Moto12UpdatePhysicEf+0x134>
  341d52:	e2c1      	b.n	3422d8 <_ZN4Moto12UpdatePhysicEf+0x6b8>
  341d54:	1c20      	adds	r0, r4, #0
  341d56:	302c      	adds	r0, #44
  341d58:	2117      	movs	r1, #23
  341d5a:	f7f3 fc5d 	bl	335618 <_ZNK17CharacterAnimator22isCurrentMainAnimationEi>
  341d5e:	1e04      	subs	r4, r0, #0
  341d60:	d101      	bne.n	341d66 <_ZN4Moto12UpdatePhysicEf+0x146>
  341d62:	f001 fa82 	bl	34326a <_ZN4Moto12UpdatePhysicEf+0x164a>
  341d66:	23a0      	movs	r3, #160
  341d68:	009b      	lsls	r3, r3, #2
  341d6a:	58e8      	ldr	r0, [r5, r3]
  341d6c:	248f      	movs	r4, #143
  341d6e:	00e4      	lsls	r4, r4, #3
  341d70:	5906      	ldr	r6, [r0, r4]
  341d72:	2100      	movs	r1, #0
  341d74:	1c30      	adds	r0, r6, #0
  341d76:	f73c ef34 	blx	27ebe0 <_stack+0x1febe0>
  341d7a:	2800      	cmp	r0, #0
  341d7c:	d00c      	beq.n	341d98 <_ZN4Moto12UpdatePhysicEf+0x178>
  341d7e:	23c6      	movs	r3, #198
  341d80:	005b      	lsls	r3, r3, #1
  341d82:	58e8      	ldr	r0, [r5, r3]
  341d84:	2100      	movs	r1, #0
  341d86:	f73c ed58 	blx	27e838 <_stack+0x1fe838>
  341d8a:	2800      	cmp	r0, #0
  341d8c:	d004      	beq.n	341d98 <_ZN4Moto12UpdatePhysicEf+0x178>
  341d8e:	6e6b      	ldr	r3, [r5, #100]
  341d90:	2b00      	cmp	r3, #0
  341d92:	d101      	bne.n	341d98 <_ZN4Moto12UpdatePhysicEf+0x178>
  341d94:	f001 f813 	bl	342dbe <_ZN4Moto12UpdatePhysicEf+0x119e>
  341d98:	1c30      	adds	r0, r6, #0
  341d9a:	2100      	movs	r1, #0
  341d9c:	f73c edee 	blx	27e97c <_stack+0x1fe97c>
  341da0:	2800      	cmp	r0, #0
  341da2:	d101      	bne.n	341da8 <_ZN4Moto12UpdatePhysicEf+0x188>
  341da4:	f000 fda8 	bl	3428f8 <_ZN4Moto12UpdatePhysicEf+0xcd8>
  341da8:	238a      	movs	r3, #138
  341daa:	00db      	lsls	r3, r3, #3
  341dac:	2200      	movs	r2, #0
  341dae:	54ea      	strb	r2, [r5, r3]
  341db0:	248c      	movs	r4, #140
  341db2:	00e4      	lsls	r4, r4, #3
  341db4:	5929      	ldr	r1, [r5, r4]
  341db6:	238a      	movs	r3, #138
  341db8:	00db      	lsls	r3, r3, #3
  341dba:	2600      	movs	r6, #0
  341dbc:	54ee      	strb	r6, [r5, r3]
  341dbe:	2900      	cmp	r1, #0
  341dc0:	d006      	beq.n	341dd0 <_ZN4Moto12UpdatePhysicEf+0x1b0>
  341dc2:	9f08      	ldr	r7, [sp, #32]
  341dc4:	4b92      	ldr	r3, [pc, #584]	(342010 <_ZN4Moto12UpdatePhysicEf+0x3f0>)
  341dc6:	58fb      	ldr	r3, [r7, r3]
  341dc8:	6818      	ldr	r0, [r3, #0]
  341dca:	f22a fdff 	bl	56c9cc <_ZN7b2World12DestroyJointEP7b2Joint>
  341dce:	512e      	str	r6, [r5, r4]
  341dd0:	239a      	movs	r3, #154
  341dd2:	009b      	lsls	r3, r3, #2
  341dd4:	58ec      	ldr	r4, [r5, r3]
  341dd6:	1c20      	adds	r0, r4, #0
  341dd8:	f73c ef0e 	blx	27ebf8 <_stack+0x1febf8>
  341ddc:	1c07      	adds	r7, r0, #0
  341dde:	1c20      	adds	r0, r4, #0
  341de0:	f73d e89c 	blx	27ef1c <_stack+0x1fef1c>
  341de4:	2394      	movs	r3, #148
  341de6:	009b      	lsls	r3, r3, #2
  341de8:	58ec      	ldr	r4, [r5, r3]
  341dea:	1c06      	adds	r6, r0, #0
  341dec:	68e0      	ldr	r0, [r4, #12]
  341dee:	9004      	str	r0, [sp, #16]
  341df0:	9904      	ldr	r1, [sp, #16]
  341df2:	1c38      	adds	r0, r7, #0
  341df4:	f73d e9ca 	blx	27f18c <_stack+0x1ff18c>
  341df8:	6961      	ldr	r1, [r4, #20]
  341dfa:	4680      	mov	r8, r0
  341dfc:	1c30      	adds	r0, r6, #0
  341dfe:	f73d e9c6 	blx	27f18c <_stack+0x1ff18c>
  341e02:	1c01      	adds	r1, r0, #0
  341e04:	4640      	mov	r0, r8
  341e06:	f73d e8ea 	blx	27efdc <_stack+0x1fefdc>
  341e0a:	900a      	str	r0, [sp, #40]
  341e0c:	6921      	ldr	r1, [r4, #16]
  341e0e:	1c38      	adds	r0, r7, #0
  341e10:	9105      	str	r1, [sp, #20]
  341e12:	f73d e9bc 	blx	27f18c <_stack+0x1ff18c>
  341e16:	69a1      	ldr	r1, [r4, #24]
  341e18:	1c07      	adds	r7, r0, #0
  341e1a:	1c30      	adds	r0, r6, #0
  341e1c:	f73d e9b6 	blx	27f18c <_stack+0x1ff18c>
  341e20:	1c01      	adds	r1, r0, #0
  341e22:	1c38      	adds	r0, r7, #0
  341e24:	f73d e8da 	blx	27efdc <_stack+0x1fefdc>
  341e28:	2388      	movs	r3, #136
  341e2a:	900b      	str	r0, [sp, #44]
  341e2c:	58ee      	ldr	r6, [r5, r3]
  341e2e:	4979      	ldr	r1, [pc, #484]	(342014 <_ZN4Moto12UpdatePhysicEf+0x3f4>)
  341e30:	68f0      	ldr	r0, [r6, #12]
  341e32:	f73d e940 	blx	27f0b4 <_stack+0x1ff0b4>
  341e36:	4977      	ldr	r1, [pc, #476]	(342014 <_ZN4Moto12UpdatePhysicEf+0x3f4>)
  341e38:	4682      	mov	sl, r0
  341e3a:	6930      	ldr	r0, [r6, #16]
  341e3c:	f73d e93a 	blx	27f0b4 <_stack+0x1ff0b4>
  341e40:	6ae2      	ldr	r2, [r4, #44]
  341e42:	4683      	mov	fp, r0
  341e44:	4650      	mov	r0, sl
  341e46:	1c11      	adds	r1, r2, #0
  341e48:	4690      	mov	r8, r2
  341e4a:	f73c ed2c 	blx	27e8a4 <_stack+0x1fe8a4>
  341e4e:	6ca7      	ldr	r7, [r4, #72]
  341e50:	9006      	str	r0, [sp, #24]
  341e52:	6b23      	ldr	r3, [r4, #48]
  341e54:	4658      	mov	r0, fp
  341e56:	46bb      	mov	fp, r7
  341e58:	1c19      	adds	r1, r3, #0
  341e5a:	469a      	mov	sl, r3
  341e5c:	f73c ed22 	blx	27e8a4 <_stack+0x1fe8a4>
  341e60:	2180      	movs	r1, #128
  341e62:	0609      	lsls	r1, r1, #24
  341e64:	448b      	add	fp, r1
  341e66:	4659      	mov	r1, fp
  341e68:	f73d e990 	blx	27f18c <_stack+0x1ff18c>
  341e6c:	9906      	ldr	r1, [sp, #24]
  341e6e:	9009      	str	r0, [sp, #36]
  341e70:	1c38      	adds	r0, r7, #0
  341e72:	f73d e98c 	blx	27f18c <_stack+0x1ff18c>
  341e76:	900c      	str	r0, [sp, #48]
  341e78:	6c22      	ldr	r2, [r4, #64]
  341e7a:	9809      	ldr	r0, [sp, #36]
  341e7c:	3648      	adds	r6, #72
  341e7e:	1c11      	adds	r1, r2, #0
  341e80:	9207      	str	r2, [sp, #28]
  341e82:	f73d e8ac 	blx	27efdc <_stack+0x1fefdc>
  341e86:	900d      	str	r0, [sp, #52]
  341e88:	6c64      	ldr	r4, [r4, #68]
  341e8a:	9406      	str	r4, [sp, #24]
  341e8c:	1c21      	adds	r1, r4, #0
  341e8e:	980c      	ldr	r0, [sp, #48]
  341e90:	f73d e8a4 	blx	27efdc <_stack+0x1fefdc>
  341e94:	9009      	str	r0, [sp, #36]
  341e96:	68f0      	ldr	r0, [r6, #12]
  341e98:	495e      	ldr	r1, [pc, #376]	(342014 <_ZN4Moto12UpdatePhysicEf+0x3f4>)
  341e9a:	f73d e90c 	blx	27f0b4 <_stack+0x1ff0b4>
  341e9e:	495d      	ldr	r1, [pc, #372]	(342014 <_ZN4Moto12UpdatePhysicEf+0x3f4>)
  341ea0:	1c04      	adds	r4, r0, #0
  341ea2:	6930      	ldr	r0, [r6, #16]
  341ea4:	f73d e906 	blx	27f0b4 <_stack+0x1ff0b4>
  341ea8:	4641      	mov	r1, r8
  341eaa:	1c06      	adds	r6, r0, #0
  341eac:	1c20      	adds	r0, r4, #0
  341eae:	f73c ecfa 	blx	27e8a4 <_stack+0x1fe8a4>
  341eb2:	4651      	mov	r1, sl
  341eb4:	1c04      	adds	r4, r0, #0
  341eb6:	1c30      	adds	r0, r6, #0
  341eb8:	f73c ecf4 	blx	27e8a4 <_stack+0x1fe8a4>
  341ebc:	1c01      	adds	r1, r0, #0
  341ebe:	4658      	mov	r0, fp
  341ec0:	f73d e964 	blx	27f18c <_stack+0x1ff18c>
  341ec4:	1c21      	adds	r1, r4, #0
  341ec6:	1c06      	adds	r6, r0, #0
  341ec8:	1c38      	adds	r0, r7, #0
  341eca:	f73d e960 	blx	27f18c <_stack+0x1ff18c>
  341ece:	1c31      	adds	r1, r6, #0
  341ed0:	1c04      	adds	r4, r0, #0
  341ed2:	9807      	ldr	r0, [sp, #28]
  341ed4:	f73d e882 	blx	27efdc <_stack+0x1fefdc>
  341ed8:	1c21      	adds	r1, r4, #0
  341eda:	4682      	mov	sl, r0
  341edc:	9806      	ldr	r0, [sp, #24]
  341ede:	f73d e87e 	blx	27efdc <_stack+0x1fefdc>
  341ee2:	24a0      	movs	r4, #160
  341ee4:	00a4      	lsls	r4, r4, #2
  341ee6:	4680      	mov	r8, r0
  341ee8:	5928      	ldr	r0, [r5, r4]
  341eea:	2800      	cmp	r0, #0
  341eec:	d101      	bne.n	341ef2 <_ZN4Moto12UpdatePhysicEf+0x2d2>
  341eee:	f000 feac 	bl	342c4a <_ZN4Moto12UpdatePhysicEf+0x102a>
  341ef2:	f7ca fabd 	bl	30c470 <_ZNK9Character15isCurrentPlayerEv>
  341ef6:	2800      	cmp	r0, #0
  341ef8:	d101      	bne.n	341efe <_ZN4Moto12UpdatePhysicEf+0x2de>
  341efa:	f000 fd67 	bl	3429cc <_ZN4Moto12UpdatePhysicEf+0xdac>
  341efe:	592c      	ldr	r4, [r5, r4]
  341f00:	2398      	movs	r3, #152
  341f02:	58e8      	ldr	r0, [r5, r3]
  341f04:	f73c ec8c 	blx	27e820 <_stack+0x1fe820>
  341f08:	990d      	ldr	r1, [sp, #52]
  341f0a:	1c07      	adds	r7, r0, #0
  341f0c:	980a      	ldr	r0, [sp, #40]
  341f0e:	f73d e93e 	blx	27f18c <_stack+0x1ff18c>
  341f12:	9909      	ldr	r1, [sp, #36]
  341f14:	1c06      	adds	r6, r0, #0
  341f16:	980b      	ldr	r0, [sp, #44]
  341f18:	f73d e938 	blx	27f18c <_stack+0x1ff18c>
  341f1c:	1c01      	adds	r1, r0, #0
  341f1e:	1c30      	adds	r0, r6, #0
  341f20:	f73d e85c 	blx	27efdc <_stack+0x1fefdc>
  341f24:	493c      	ldr	r1, [pc, #240]	(342018 <_ZN4Moto12UpdatePhysicEf+0x3f8>)
  341f26:	f73d e932 	blx	27f18c <_stack+0x1ff18c>
  341f2a:	1c39      	adds	r1, r7, #0
  341f2c:	f73d e92e 	blx	27f18c <_stack+0x1ff18c>
  341f30:	990a      	ldr	r1, [sp, #40]
  341f32:	1c06      	adds	r6, r0, #0
  341f34:	f73d e92a 	blx	27f18c <_stack+0x1ff18c>
  341f38:	990b      	ldr	r1, [sp, #44]
  341f3a:	9009      	str	r0, [sp, #36]
  341f3c:	1c30      	adds	r0, r6, #0
  341f3e:	f73d e926 	blx	27f18c <_stack+0x1ff18c>
  341f42:	4651      	mov	r1, sl
  341f44:	900b      	str	r0, [sp, #44]
  341f46:	9804      	ldr	r0, [sp, #16]
  341f48:	f73d e920 	blx	27f18c <_stack+0x1ff18c>
  341f4c:	4641      	mov	r1, r8
  341f4e:	1c06      	adds	r6, r0, #0
  341f50:	9805      	ldr	r0, [sp, #20]
  341f52:	f73d e91c 	blx	27f18c <_stack+0x1ff18c>
  341f56:	1c01      	adds	r1, r0, #0
  341f58:	1c30      	adds	r0, r6, #0
  341f5a:	f73d e840 	blx	27efdc <_stack+0x1fefdc>
  341f5e:	492f      	ldr	r1, [pc, #188]	(34201c <_ZN4Moto12UpdatePhysicEf+0x3fc>)
  341f60:	f73d e914 	blx	27f18c <_stack+0x1ff18c>
  341f64:	1c01      	adds	r1, r0, #0
  341f66:	1c38      	adds	r0, r7, #0
  341f68:	f73d e910 	blx	27f18c <_stack+0x1ff18c>
  341f6c:	9904      	ldr	r1, [sp, #16]
  341f6e:	1c06      	adds	r6, r0, #0
  341f70:	f73d e90c 	blx	27f18c <_stack+0x1ff18c>
  341f74:	9905      	ldr	r1, [sp, #20]
  341f76:	9006      	str	r0, [sp, #24]
  341f78:	1c30      	adds	r0, r6, #0
  341f7a:	f73d e908 	blx	27f18c <_stack+0x1ff18c>
  341f7e:	9007      	str	r0, [sp, #28]
  341f80:	2c00      	cmp	r4, #0
  341f82:	d101      	bne.n	341f88 <_ZN4Moto12UpdatePhysicEf+0x368>
  341f84:	f000 fd67 	bl	342a56 <_ZN4Moto12UpdatePhysicEf+0xe36>
  341f88:	1c20      	adds	r0, r4, #0
  341f8a:	f7ca fa71 	bl	30c470 <_ZNK9Character15isCurrentPlayerEv>
  341f8e:	2800      	cmp	r0, #0
  341f90:	d001      	beq.n	341f96 <_ZN4Moto12UpdatePhysicEf+0x376>
  341f92:	f000 fd79 	bl	342a88 <_ZN4Moto12UpdatePhysicEf+0xe68>
  341f96:	4e22      	ldr	r6, [pc, #136]	(342020 <_ZN4Moto12UpdatePhysicEf+0x400>)
  341f98:	960a      	str	r6, [sp, #40]
  341f9a:	4b22      	ldr	r3, [pc, #136]	(342024 <_ZN4Moto12UpdatePhysicEf+0x404>)
  341f9c:	5ceb      	ldrb	r3, [r5, r3]
  341f9e:	2b00      	cmp	r3, #0
  341fa0:	d101      	bne.n	341fa6 <_ZN4Moto12UpdatePhysicEf+0x386>
  341fa2:	f000 fca4 	bl	3428ee <_ZN4Moto12UpdatePhysicEf+0xcce>
  341fa6:	23f5      	movs	r3, #245
  341fa8:	009b      	lsls	r3, r3, #2
  341faa:	21fc      	movs	r1, #252
  341fac:	58e8      	ldr	r0, [r5, r3]
  341fae:	0589      	lsls	r1, r1, #22
  341fb0:	f73c ec42 	blx	27e838 <_stack+0x1fe838>
  341fb4:	2800      	cmp	r0, #0
  341fb6:	d101      	bne.n	341fbc <_ZN4Moto12UpdatePhysicEf+0x39c>
  341fb8:	f000 fc99 	bl	3428ee <_ZN4Moto12UpdatePhysicEf+0xcce>
  341fbc:	2394      	movs	r3, #148
  341fbe:	009b      	lsls	r3, r3, #2
  341fc0:	58ec      	ldr	r4, [r5, r3]
  341fc2:	2388      	movs	r3, #136
  341fc4:	58ee      	ldr	r6, [r5, r3]
  341fc6:	4913      	ldr	r1, [pc, #76]	(342014 <_ZN4Moto12UpdatePhysicEf+0x3f4>)
  341fc8:	3648      	adds	r6, #72
  341fca:	68f0      	ldr	r0, [r6, #12]
  341fcc:	f73d e872 	blx	27f0b4 <_stack+0x1ff0b4>
  341fd0:	4910      	ldr	r1, [pc, #64]	(342014 <_ZN4Moto12UpdatePhysicEf+0x3f4>)
  341fd2:	1c07      	adds	r7, r0, #0
  341fd4:	6930      	ldr	r0, [r6, #16]
  341fd6:	f73d e86e 	blx	27f0b4 <_stack+0x1ff0b4>
  341fda:	6ca3      	ldr	r3, [r4, #72]
  341fdc:	6ae1      	ldr	r1, [r4, #44]
  341fde:	1c06      	adds	r6, r0, #0
  341fe0:	1c38      	adds	r0, r7, #0
  341fe2:	4698      	mov	r8, r3
  341fe4:	f73c ec5e 	blx	27e8a4 <_stack+0x1fe8a4>
  341fe8:	1c07      	adds	r7, r0, #0
  341fea:	1c30      	adds	r0, r6, #0
  341fec:	2680      	movs	r6, #128
  341fee:	6b21      	ldr	r1, [r4, #48]
  341ff0:	0636      	lsls	r6, r6, #24
  341ff2:	f73c ec58 	blx	27e8a4 <_stack+0x1fe8a4>
  341ff6:	1c31      	adds	r1, r6, #0
  341ff8:	4441      	add	r1, r8
  341ffa:	f73d e8c8 	blx	27f18c <_stack+0x1ff18c>
  341ffe:	1c39      	adds	r1, r7, #0
  342000:	e012      	b.n	342028 <_ZN4Moto12UpdatePhysicEf+0x408>
  342002:	46c0      	nop			(mov r8, r8)
  342004:	00331f52 	.word	0x00331f52
  342008:	0000041c 	.word	0x0000041c
  34200c:	c47a0000 	.word	0xc47a0000
  342010:	000012ac 	.word	0x000012ac
  342014:	42c80000 	.word	0x42c80000
  342018:	bd4ccccd 	.word	0xbd4ccccd
  34201c:	bdcccccd 	.word	0xbdcccccd
  342020:	00002844 	.word	0x00002844
  342024:	000001a9 	.word	0x000001a9
  342028:	1c06      	adds	r6, r0, #0
  34202a:	4640      	mov	r0, r8
  34202c:	f73d e8ae 	blx	27f18c <_stack+0x1ff18c>
  342030:	6c21      	ldr	r1, [r4, #64]
  342032:	1c07      	adds	r7, r0, #0
  342034:	1c30      	adds	r0, r6, #0
  342036:	f73c efd2 	blx	27efdc <_stack+0x1fefdc>
  34203a:	9004      	str	r0, [sp, #16]
  34203c:	6c61      	ldr	r1, [r4, #68]
  34203e:	1c38      	adds	r0, r7, #0
  342040:	f73c efcc 	blx	27efdc <_stack+0x1fefdc>
  342044:	9005      	str	r0, [sp, #20]
  342046:	9804      	ldr	r0, [sp, #16]
  342048:	1c01      	adds	r1, r0, #0
  34204a:	f73d e8a0 	blx	27f18c <_stack+0x1ff18c>
  34204e:	1c04      	adds	r4, r0, #0
  342050:	9805      	ldr	r0, [sp, #20]
  342052:	1c01      	adds	r1, r0, #0
  342054:	f73d e89a 	blx	27f18c <_stack+0x1ff18c>
  342058:	1c01      	adds	r1, r0, #0
  34205a:	1c20      	adds	r0, r4, #0
  34205c:	f73c efbe 	blx	27efdc <_stack+0x1fefdc>
  342060:	f73c eb2a 	blx	27e6b8 <_stack+0x1fe6b8>
  342064:	2100      	movs	r1, #0
  342066:	1c04      	adds	r4, r0, #0
  342068:	f73c ea8a 	blx	27e580 <_stack+0x1fe580>
  34206c:	2800      	cmp	r0, #0
  34206e:	d10f      	bne.n	342090 <_ZN4Moto12UpdatePhysicEf+0x470>
  342070:	23ac      	movs	r3, #172
  342072:	58e8      	ldr	r0, [r5, r3]
  342074:	1c21      	adds	r1, r4, #0
  342076:	f73d e81e 	blx	27f0b4 <_stack+0x1ff0b4>
  34207a:	1c04      	adds	r4, r0, #0
  34207c:	1c21      	adds	r1, r4, #0
  34207e:	9804      	ldr	r0, [sp, #16]
  342080:	f73d e884 	blx	27f18c <_stack+0x1ff18c>
  342084:	1c21      	adds	r1, r4, #0
  342086:	9004      	str	r0, [sp, #16]
  342088:	9805      	ldr	r0, [sp, #20]
  34208a:	f73d e880 	blx	27f18c <_stack+0x1ff18c>
  34208e:	9005      	str	r0, [sp, #20]
  342090:	2394      	movs	r3, #148
  342092:	009b      	lsls	r3, r3, #2
  342094:	58eb      	ldr	r3, [r5, r3]
  342096:	ac3a      	add	r4, sp, #232
  342098:	6958      	ldr	r0, [r3, #20]
  34209a:	900d      	str	r0, [sp, #52]
  34209c:	699b      	ldr	r3, [r3, #24]
  34209e:	930e      	str	r3, [sp, #56]
  3420a0:	23d6      	movs	r3, #214
  3420a2:	005b      	lsls	r3, r3, #1
  3420a4:	58eb      	ldr	r3, [r5, r3]
  3420a6:	930c      	str	r3, [sp, #48]
  3420a8:	69ab      	ldr	r3, [r5, #24]
  3420aa:	6b1f      	ldr	r7, [r3, #48]
  3420ac:	1c3e      	adds	r6, r7, #0
  3420ae:	37a1      	adds	r7, #161
  3420b0:	36d0      	adds	r6, #208
  3420b2:	37ff      	adds	r7, #255
  3420b4:	6af9      	ldr	r1, [r7, #44]
  3420b6:	6af0      	ldr	r0, [r6, #44]
  3420b8:	f73c ef90 	blx	27efdc <_stack+0x1fefdc>
  3420bc:	21fc      	movs	r1, #252
  3420be:	0589      	lsls	r1, r1, #22
  3420c0:	f73d e864 	blx	27f18c <_stack+0x1ff18c>
  3420c4:	6b39      	ldr	r1, [r7, #48]
  3420c6:	4680      	mov	r8, r0
  3420c8:	6b30      	ldr	r0, [r6, #48]
  3420ca:	f73c ef88 	blx	27efdc <_stack+0x1fefdc>
  3420ce:	21fc      	movs	r1, #252
  3420d0:	0589      	lsls	r1, r1, #22
  3420d2:	f73d e85c 	blx	27f18c <_stack+0x1ff18c>
  3420d6:	6ab9      	ldr	r1, [r7, #40]
  3420d8:	4682      	mov	sl, r0
  3420da:	6ab0      	ldr	r0, [r6, #40]
  3420dc:	f73c ef7e 	blx	27efdc <_stack+0x1fefdc>
  3420e0:	21fc      	movs	r1, #252
  3420e2:	0589      	lsls	r1, r1, #22
  3420e4:	f73d e852 	blx	27f18c <_stack+0x1ff18c>
  3420e8:	4652      	mov	r2, sl
  3420ea:	4641      	mov	r1, r8
  3420ec:	60a2      	str	r2, [r4, #8]
  3420ee:	6061      	str	r1, [r4, #4]
  3420f0:	903a      	str	r0, [sp, #232]
  3420f2:	1c20      	adds	r0, r4, #0
  3420f4:	f74d fec0 	bl	28fe78 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  3420f8:	2398      	movs	r3, #152
  3420fa:	58e8      	ldr	r0, [r5, r3]
  3420fc:	f73c eb90 	blx	27e820 <_stack+0x1fe820>
  342100:	49d4      	ldr	r1, [pc, #848]	(342454 <_ZN4Moto12UpdatePhysicEf+0x834>)
  342102:	f73d e844 	blx	27f18c <_stack+0x1ff18c>
  342106:	9b3a      	ldr	r3, [sp, #232]
  342108:	1c07      	adds	r7, r0, #0
  34210a:	68a0      	ldr	r0, [r4, #8]
  34210c:	2100      	movs	r1, #0
  34210e:	4698      	mov	r8, r3
  342110:	4683      	mov	fp, r0
  342112:	1c18      	adds	r0, r3, #0
  342114:	f73d e83a 	blx	27f18c <_stack+0x1ff18c>
  342118:	6866      	ldr	r6, [r4, #4]
  34211a:	2100      	movs	r1, #0
  34211c:	46b2      	mov	sl, r6
  34211e:	1c06      	adds	r6, r0, #0
  342120:	4650      	mov	r0, sl
  342122:	f73d e834 	blx	27f18c <_stack+0x1ff18c>
  342126:	1c01      	adds	r1, r0, #0
  342128:	1c30      	adds	r0, r6, #0
  34212a:	f73c ef58 	blx	27efdc <_stack+0x1fefdc>
  34212e:	4659      	mov	r1, fp
  342130:	1c06      	adds	r6, r0, #0
  342132:	1c38      	adds	r0, r7, #0
  342134:	f73d e82a 	blx	27f18c <_stack+0x1ff18c>
  342138:	1c01      	adds	r1, r0, #0
  34213a:	1c30      	adds	r0, r6, #0
  34213c:	f73c ef4e 	blx	27efdc <_stack+0x1fefdc>
  342140:	1c06      	adds	r6, r0, #0
  342142:	1c31      	adds	r1, r6, #0
  342144:	4640      	mov	r0, r8
  342146:	f73d e822 	blx	27f18c <_stack+0x1ff18c>
  34214a:	1c31      	adds	r1, r6, #0
  34214c:	903a      	str	r0, [sp, #232]
  34214e:	4650      	mov	r0, sl
  342150:	f73d e81c 	blx	27f18c <_stack+0x1ff18c>
  342154:	1c31      	adds	r1, r6, #0
  342156:	6060      	str	r0, [r4, #4]
  342158:	4658      	mov	r0, fp
  34215a:	f73d e818 	blx	27f18c <_stack+0x1ff18c>
  34215e:	60a0      	str	r0, [r4, #8]
  342160:	4cbd      	ldr	r4, [pc, #756]	(342458 <_ZN4Moto12UpdatePhysicEf+0x838>)
  342162:	2601      	movs	r6, #1
  342164:	5d2b      	ldrb	r3, [r5, r4]
  342166:	4033      	ands	r3, r6
  342168:	d106      	bne.n	342178 <_ZN4Moto12UpdatePhysicEf+0x558>
  34216a:	22c0      	movs	r2, #192
  34216c:	0052      	lsls	r2, r2, #1
  34216e:	58aa      	ldr	r2, [r5, r2]
  342170:	0691      	lsls	r1, r2, #26
  342172:	d401      	bmi.n	342178 <_ZN4Moto12UpdatePhysicEf+0x558>
  342174:	f001 f864 	bl	343240 <_ZN4Moto12UpdatePhysicEf+0x1620>
  342178:	2b00      	cmp	r3, #0
  34217a:	d067      	beq.n	34224c <_ZN4Moto12UpdatePhysicEf+0x62c>
  34217c:	2384      	movs	r3, #132
  34217e:	58eb      	ldr	r3, [r5, r3]
  342180:	2700      	movs	r7, #0
  342182:	4698      	mov	r8, r3
  342184:	2b00      	cmp	r3, #0
  342186:	dd15      	ble.n	3421b4 <_ZN4Moto12UpdatePhysicEf+0x594>
  342188:	2388      	movs	r3, #136
  34218a:	58ec      	ldr	r4, [r5, r3]
  34218c:	1c2b      	adds	r3, r5, #0
  34218e:	2600      	movs	r6, #0
  342190:	4645      	mov	r5, r8
  342192:	3424      	adds	r4, #36
  342194:	4698      	mov	r8, r3
  342196:	7c23      	ldrb	r3, [r4, #16]
  342198:	2b00      	cmp	r3, #0
  34219a:	d105      	bne.n	3421a8 <_ZN4Moto12UpdatePhysicEf+0x588>
  34219c:	6820      	ldr	r0, [r4, #0]
  34219e:	2100      	movs	r1, #0
  3421a0:	f73c ed1e 	blx	27ebe0 <_stack+0x1febe0>
  3421a4:	2800      	cmp	r0, #0
  3421a6:	d000      	beq.n	3421aa <_ZN4Moto12UpdatePhysicEf+0x58a>
  3421a8:	3701      	adds	r7, #1
  3421aa:	3601      	adds	r6, #1
  3421ac:	3448      	adds	r4, #72
  3421ae:	42ae      	cmp	r6, r5
  3421b0:	d1f1      	bne.n	342196 <_ZN4Moto12UpdatePhysicEf+0x576>
  3421b2:	4645      	mov	r5, r8
  3421b4:	1c38      	adds	r0, r7, #0
  3421b6:	f73c edec 	blx	27ed90 <_stack+0x1fed90>
  3421ba:	21fa      	movs	r1, #250
  3421bc:	0589      	lsls	r1, r1, #22
  3421be:	f73c efe6 	blx	27f18c <_stack+0x1ff18c>
  3421c2:	1c01      	adds	r1, r0, #0
  3421c4:	4648      	mov	r0, r9
  3421c6:	f73c efe2 	blx	27f18c <_stack+0x1ff18c>
  3421ca:	49a4      	ldr	r1, [pc, #656]	(34245c <_ZN4Moto12UpdatePhysicEf+0x83c>)
  3421cc:	f73c efde 	blx	27f18c <_stack+0x1ff18c>
  3421d0:	21fe      	movs	r1, #254
  3421d2:	0589      	lsls	r1, r1, #22
  3421d4:	f73c ef02 	blx	27efdc <_stack+0x1fefdc>
  3421d8:	21fe      	movs	r1, #254
  3421da:	0589      	lsls	r1, r1, #22
  3421dc:	1c07      	adds	r7, r0, #0
  3421de:	f73c ed00 	blx	27ebe0 <_stack+0x1febe0>
  3421e2:	2800      	cmp	r0, #0
  3421e4:	d001      	beq.n	3421ea <_ZN4Moto12UpdatePhysicEf+0x5ca>
  3421e6:	f000 fd6d 	bl	342cc4 <_ZN4Moto12UpdatePhysicEf+0x10a4>
  3421ea:	27fe      	movs	r7, #254
  3421ec:	05bf      	lsls	r7, r7, #22
  3421ee:	46b8      	mov	r8, r7
  3421f0:	2694      	movs	r6, #148
  3421f2:	00b6      	lsls	r6, r6, #2
  3421f4:	59ac      	ldr	r4, [r5, r6]
  3421f6:	1c39      	adds	r1, r7, #0
  3421f8:	6c22      	ldr	r2, [r4, #64]
  3421fa:	6c60      	ldr	r0, [r4, #68]
  3421fc:	4692      	mov	sl, r2
  3421fe:	f73c efc6 	blx	27f18c <_stack+0x1ff18c>
  342202:	1c39      	adds	r1, r7, #0
  342204:	6460      	str	r0, [r4, #68]
  342206:	4650      	mov	r0, sl
  342208:	f73c efc0 	blx	27f18c <_stack+0x1ff18c>
  34220c:	6420      	str	r0, [r4, #64]
  34220e:	59ac      	ldr	r4, [r5, r6]
  342210:	4641      	mov	r1, r8
  342212:	6ca0      	ldr	r0, [r4, #72]
  342214:	f73c efba 	blx	27f18c <_stack+0x1ff18c>
  342218:	64a0      	str	r0, [r4, #72]
  34221a:	59ac      	ldr	r4, [r5, r6]
  34221c:	6c21      	ldr	r1, [r4, #64]
  34221e:	6c66      	ldr	r6, [r4, #68]
  342220:	1c08      	adds	r0, r1, #0
  342222:	f73c efb4 	blx	27f18c <_stack+0x1ff18c>
  342226:	1c31      	adds	r1, r6, #0
  342228:	1c07      	adds	r7, r0, #0
  34222a:	1c30      	adds	r0, r6, #0
  34222c:	f73c efae 	blx	27f18c <_stack+0x1ff18c>
  342230:	1c01      	adds	r1, r0, #0
  342232:	1c38      	adds	r0, r7, #0
  342234:	f73c eed2 	blx	27efdc <_stack+0x1fefdc>
  342238:	6ca1      	ldr	r1, [r4, #72]
  34223a:	f73c eed0 	blx	27efdc <_stack+0x1fefdc>
  34223e:	4988      	ldr	r1, [pc, #544]	(342460 <_ZN4Moto12UpdatePhysicEf+0x840>)
  342240:	f73c ecce 	blx	27ebe0 <_stack+0x1febe0>
  342244:	2800      	cmp	r0, #0
  342246:	d001      	beq.n	34224c <_ZN4Moto12UpdatePhysicEf+0x62c>
  342248:	f000 fff0 	bl	34322c <_ZN4Moto12UpdatePhysicEf+0x160c>
  34224c:	69ab      	ldr	r3, [r5, #24]
  34224e:	4985      	ldr	r1, [pc, #532]	(342464 <_ZN4Moto12UpdatePhysicEf+0x844>)
  342250:	9e08      	ldr	r6, [sp, #32]
  342252:	6b1a      	ldr	r2, [r3, #48]
  342254:	5874      	ldr	r4, [r6, r1]
  342256:	1c10      	adds	r0, r2, #0
  342258:	30d0      	adds	r0, #208
  34225a:	8803      	ldrh	r3, [r0, #0]
  34225c:	6821      	ldr	r1, [r4, #0]
  34225e:	428b      	cmp	r3, r1
  342260:	d101      	bne.n	342266 <_ZN4Moto12UpdatePhysicEf+0x646>
  342262:	f000 fd0e 	bl	342c82 <_ZN4Moto12UpdatePhysicEf+0x1062>
  342266:	1c0b      	adds	r3, r1, #0
  342268:	32a1      	adds	r2, #161
  34226a:	32ff      	adds	r2, #255
  34226c:	8811      	ldrh	r1, [r2, #0]
  34226e:	4299      	cmp	r1, r3
  342270:	d101      	bne.n	342276 <_ZN4Moto12UpdatePhysicEf+0x656>
  342272:	f000 fced 	bl	342c50 <_ZN4Moto12UpdatePhysicEf+0x1030>
  342276:	4b78      	ldr	r3, [pc, #480]	(342458 <_ZN4Moto12UpdatePhysicEf+0x838>)
  342278:	5ceb      	ldrb	r3, [r5, r3]
  34227a:	07de      	lsls	r6, r3, #31
  34227c:	d500      	bpl.n	342280 <_ZN4Moto12UpdatePhysicEf+0x660>
  34227e:	e0a8      	b.n	3423d2 <_ZN4Moto12UpdatePhysicEf+0x7b2>
  342280:	23a0      	movs	r3, #160
  342282:	009b      	lsls	r3, r3, #2
  342284:	58eb      	ldr	r3, [r5, r3]
  342286:	2b00      	cmp	r3, #0
  342288:	d050      	beq.n	34232c <_ZN4Moto12UpdatePhysicEf+0x70c>
  34228a:	4b77      	ldr	r3, [pc, #476]	(342468 <_ZN4Moto12UpdatePhysicEf+0x848>)
  34228c:	2100      	movs	r1, #0
  34228e:	58ec      	ldr	r4, [r5, r3]
  342290:	1c20      	adds	r0, r4, #0
  342292:	f73c ead2 	blx	27e838 <_stack+0x1fe838>
  342296:	2800      	cmp	r0, #0
  342298:	d048      	beq.n	34232c <_ZN4Moto12UpdatePhysicEf+0x70c>
  34229a:	23bc      	movs	r3, #188
  34229c:	005b      	lsls	r3, r3, #1
  34229e:	58ee      	ldr	r6, [r5, r3]
  3422a0:	2389      	movs	r3, #137
  3422a2:	00db      	lsls	r3, r3, #3
  3422a4:	21fe      	movs	r1, #254
  3422a6:	58e8      	ldr	r0, [r5, r3]
  3422a8:	0589      	lsls	r1, r1, #22
  3422aa:	f73c ee98 	blx	27efdc <_stack+0x1fefdc>
  3422ae:	1c21      	adds	r1, r4, #0
  3422b0:	f73c eaf8 	blx	27e8a4 <_stack+0x1fe8a4>
  3422b4:	2100      	movs	r1, #0
  3422b6:	1c04      	adds	r4, r0, #0
  3422b8:	f73c ec92 	blx	27ebe0 <_stack+0x1febe0>
  3422bc:	2800      	cmp	r0, #0
  3422be:	d101      	bne.n	3422c4 <_ZN4Moto12UpdatePhysicEf+0x6a4>
  3422c0:	f000 fd87 	bl	342dd2 <_ZN4Moto12UpdatePhysicEf+0x11b2>
  3422c4:	2400      	movs	r4, #0
  3422c6:	1c21      	adds	r1, r4, #0
  3422c8:	1c30      	adds	r0, r6, #0
  3422ca:	f73c ef60 	blx	27f18c <_stack+0x1ff18c>
  3422ce:	23bc      	movs	r3, #188
  3422d0:	005b      	lsls	r3, r3, #1
  3422d2:	1c04      	adds	r4, r0, #0
  3422d4:	50e8      	str	r0, [r5, r3]
  3422d6:	e02c      	b.n	342332 <_ZN4Moto12UpdatePhysicEf+0x712>
  3422d8:	238a      	movs	r3, #138
  3422da:	00db      	lsls	r3, r3, #3
  3422dc:	5ceb      	ldrb	r3, [r5, r3]
  3422de:	2b00      	cmp	r3, #0
  3422e0:	d000      	beq.n	3422e4 <_ZN4Moto12UpdatePhysicEf+0x6c4>
  3422e2:	e537      	b.n	341d54 <_ZN4Moto12UpdatePhysicEf+0x134>
  3422e4:	1c20      	adds	r0, r4, #0
  3422e6:	302c      	adds	r0, #44
  3422e8:	2117      	movs	r1, #23
  3422ea:	f7f3 f995 	bl	335618 <_ZNK17CharacterAnimator22isCurrentMainAnimationEi>
  3422ee:	2800      	cmp	r0, #0
  3422f0:	d100      	bne.n	3422f4 <_ZN4Moto12UpdatePhysicEf+0x6d4>
  3422f2:	e538      	b.n	341d66 <_ZN4Moto12UpdatePhysicEf+0x146>
  3422f4:	6e6b      	ldr	r3, [r5, #100]
  3422f6:	2b00      	cmp	r3, #0
  3422f8:	d001      	beq.n	3422fe <_ZN4Moto12UpdatePhysicEf+0x6de>
  3422fa:	f000 fd47 	bl	342d8c <_ZN4Moto12UpdatePhysicEf+0x116c>
  3422fe:	24a0      	movs	r4, #160
  342300:	00a4      	lsls	r4, r4, #2
  342302:	5928      	ldr	r0, [r5, r4]
  342304:	4b59      	ldr	r3, [pc, #356]	(34246c <_ZN4Moto12UpdatePhysicEf+0x84c>)
  342306:	58c3      	ldr	r3, [r0, r3]
  342308:	2b00      	cmp	r3, #0
  34230a:	d000      	beq.n	34230e <_ZN4Moto12UpdatePhysicEf+0x6ee>
  34230c:	e52e      	b.n	341d6c <_ZN4Moto12UpdatePhysicEf+0x14c>
  34230e:	6801      	ldr	r1, [r0, #0]
  342310:	2606      	movs	r6, #6
  342312:	9600      	str	r6, [sp, #0]
  342314:	22c4      	movs	r2, #196
  342316:	267d      	movs	r6, #125
  342318:	0052      	lsls	r2, r2, #1
  34231a:	9601      	str	r6, [sp, #4]
  34231c:	9302      	str	r3, [sp, #8]
  34231e:	588e      	ldr	r6, [r1, r2]
  342320:	22fe      	movs	r2, #254
  342322:	219f      	movs	r1, #159
  342324:	0592      	lsls	r2, r2, #22
  342326:	47b0      	blx	r6
  342328:	5928      	ldr	r0, [r5, r4]
  34232a:	e51f      	b.n	341d6c <_ZN4Moto12UpdatePhysicEf+0x14c>
  34232c:	23bc      	movs	r3, #188
  34232e:	005b      	lsls	r3, r3, #1
  342330:	58ec      	ldr	r4, [r5, r3]
  342332:	2384      	movs	r3, #132
  342334:	00db      	lsls	r3, r3, #3
  342336:	50ec      	str	r4, [r5, r3]
  342338:	23a0      	movs	r3, #160
  34233a:	58e8      	ldr	r0, [r5, r3]
  34233c:	494c      	ldr	r1, [pc, #304]	(342470 <_ZN4Moto12UpdatePhysicEf+0x850>)
  34233e:	f73c ef26 	blx	27f18c <_stack+0x1ff18c>
  342342:	1c21      	adds	r1, r4, #0
  342344:	f73c ef22 	blx	27f18c <_stack+0x1ff18c>
  342348:	23ba      	movs	r3, #186
  34234a:	005b      	lsls	r3, r3, #1
  34234c:	5ceb      	ldrb	r3, [r5, r3]
  34234e:	2b00      	cmp	r3, #0
  342350:	d001      	beq.n	342356 <_ZN4Moto12UpdatePhysicEf+0x736>
  342352:	f000 fcb3 	bl	342cbc <_ZN4Moto12UpdatePhysicEf+0x109c>
  342356:	4947      	ldr	r1, [pc, #284]	(342474 <_ZN4Moto12UpdatePhysicEf+0x854>)
  342358:	f73c ef18 	blx	27f18c <_stack+0x1ff18c>
  34235c:	23a0      	movs	r3, #160
  34235e:	009b      	lsls	r3, r3, #2
  342360:	1c04      	adds	r4, r0, #0
  342362:	58e8      	ldr	r0, [r5, r3]
  342364:	2800      	cmp	r0, #0
  342366:	d02e      	beq.n	3423c6 <_ZN4Moto12UpdatePhysicEf+0x7a6>
  342368:	f7ca f882 	bl	30c470 <_ZNK9Character15isCurrentPlayerEv>
  34236c:	2800      	cmp	r0, #0
  34236e:	d02a      	beq.n	3423c6 <_ZN4Moto12UpdatePhysicEf+0x7a6>
  342370:	23bc      	movs	r3, #188
  342372:	005b      	lsls	r3, r3, #1
  342374:	58ee      	ldr	r6, [r5, r3]
  342376:	2100      	movs	r1, #0
  342378:	1c30      	adds	r0, r6, #0
  34237a:	f73c e902 	blx	27e580 <_stack+0x1fe580>
  34237e:	2800      	cmp	r0, #0
  342380:	d101      	bne.n	342386 <_ZN4Moto12UpdatePhysicEf+0x766>
  342382:	f000 ff66 	bl	343252 <_ZN4Moto12UpdatePhysicEf+0x1632>
  342386:	2000      	movs	r0, #0
  342388:	2384      	movs	r3, #132
  34238a:	00db      	lsls	r3, r3, #3
  34238c:	50e8      	str	r0, [r5, r3]
  34238e:	22f5      	movs	r2, #245
  342390:	23a8      	movs	r3, #168
  342392:	0092      	lsls	r2, r2, #2
  342394:	009b      	lsls	r3, r3, #2
  342396:	58a8      	ldr	r0, [r5, r2]
  342398:	58e9      	ldr	r1, [r5, r3]
  34239a:	f73c ee8c 	blx	27f0b4 <_stack+0x1ff0b4>
  34239e:	2384      	movs	r3, #132
  3423a0:	005b      	lsls	r3, r3, #1
  3423a2:	58e9      	ldr	r1, [r5, r3]
  3423a4:	f73c eef2 	blx	27f18c <_stack+0x1ff18c>
  3423a8:	1c01      	adds	r1, r0, #0
  3423aa:	20fe      	movs	r0, #254
  3423ac:	0580      	lsls	r0, r0, #22
  3423ae:	f73c ea7a 	blx	27e8a4 <_stack+0x1fe8a4>
  3423b2:	2386      	movs	r3, #134
  3423b4:	005b      	lsls	r3, r3, #1
  3423b6:	58e9      	ldr	r1, [r5, r3]
  3423b8:	f73c eee8 	blx	27f18c <_stack+0x1ff18c>
  3423bc:	1c01      	adds	r1, r0, #0
  3423be:	1c20      	adds	r0, r4, #0
  3423c0:	f73c eee4 	blx	27f18c <_stack+0x1ff18c>
  3423c4:	1c04      	adds	r4, r0, #0
  3423c6:	2780      	movs	r7, #128
  3423c8:	239a      	movs	r3, #154
  3423ca:	063f      	lsls	r7, r7, #24
  3423cc:	009b      	lsls	r3, r3, #2
  3423ce:	19e4      	adds	r4, r4, r7
  3423d0:	50ec      	str	r4, [r5, r3]
  3423d2:	682b      	ldr	r3, [r5, #0]
  3423d4:	ac28      	add	r4, sp, #160
  3423d6:	1c20      	adds	r0, r4, #0
  3423d8:	1c29      	adds	r1, r5, #0
  3423da:	6ddb      	ldr	r3, [r3, #92]
  3423dc:	69ae      	ldr	r6, [r5, #24]
  3423de:	4798      	blx	r3
  3423e0:	682a      	ldr	r2, [r5, #0]
  3423e2:	239c      	movs	r3, #156
  3423e4:	1c28      	adds	r0, r5, #0
  3423e6:	58d3      	ldr	r3, [r2, r3]
  3423e8:	4798      	blx	r3
  3423ea:	1c03      	adds	r3, r0, #0
  3423ec:	6899      	ldr	r1, [r3, #8]
  3423ee:	6940      	ldr	r0, [r0, #20]
  3423f0:	f73c ea58 	blx	27e8a4 <_stack+0x1fe8a4>
  3423f4:	2300      	movs	r3, #0
  3423f6:	1c02      	adds	r2, r0, #0
  3423f8:	1c21      	adds	r1, r4, #0
  3423fa:	1c30      	adds	r0, r6, #0
  3423fc:	9300      	str	r3, [sp, #0]
  3423fe:	f76c fb19 	bl	2aea34 <_ZN16PhysicAttributes9GetHeightERKN6glitch4core8vector3dIfEEfib>
  342402:	239b      	movs	r3, #155
  342404:	009b      	lsls	r3, r3, #2
  342406:	50e8      	str	r0, [r5, r3]
  342408:	990a      	ldr	r1, [sp, #40]
  34240a:	9808      	ldr	r0, [sp, #32]
  34240c:	23a0      	movs	r3, #160
  34240e:	009b      	lsls	r3, r3, #2
  342410:	58ec      	ldr	r4, [r5, r3]
  342412:	5843      	ldr	r3, [r0, r1]
  342414:	681a      	ldr	r2, [r3, #0]
  342416:	1d13      	adds	r3, r2, #4
  342418:	1e51      	subs	r1, r2, #1
  34241a:	418a      	sbcs	r2, r1
  34241c:	4252      	negs	r2, r2
  34241e:	4013      	ands	r3, r2
  342420:	429c      	cmp	r4, r3
  342422:	d101      	bne.n	342428 <_ZN4Moto12UpdatePhysicEf+0x808>
  342424:	f000 fdad 	bl	342f82 <_ZN4Moto12UpdatePhysicEf+0x1362>
  342428:	2384      	movs	r3, #132
  34242a:	58eb      	ldr	r3, [r5, r3]
  34242c:	2b00      	cmp	r3, #0
  34242e:	dc00      	bgt.n	342432 <_ZN4Moto12UpdatePhysicEf+0x812>
  342430:	e15a      	b.n	3426e8 <_ZN4Moto12UpdatePhysicEf+0xac8>
  342432:	4911      	ldr	r1, [pc, #68]	(342478 <_ZN4Moto12UpdatePhysicEf+0x858>)
  342434:	4648      	mov	r0, r9
  342436:	f73c eeaa 	blx	27f18c <_stack+0x1ff18c>
  34243a:	2100      	movs	r1, #0
  34243c:	f73c edce 	blx	27efdc <_stack+0x1fefdc>
  342440:	9006      	str	r0, [sp, #24]
  342442:	2085      	movs	r0, #133
  342444:	23d0      	movs	r3, #208
  342446:	2600      	movs	r6, #0
  342448:	00c0      	lsls	r0, r0, #3
  34244a:	469a      	mov	sl, r3
  34244c:	2701      	movs	r7, #1
  34244e:	46b3      	mov	fp, r6
  342450:	9005      	str	r0, [sp, #20]
  342452:	e075      	b.n	342540 <_ZN4Moto12UpdatePhysicEf+0x920>
  342454:	411ccccd 	.word	0x411ccccd
  342458:	00000225 	.word	0x00000225
  34245c:	bfc00000 	.word	0xbfc00000
  342460:	3a83126f 	.word	0x3a83126f
  342464:	000034bc 	.word	0x000034bc
  342468:	0000042c 	.word	0x0000042c
  34246c:	0000064c 	.word	0x0000064c
  342470:	3c8efa35 	.word	0x3c8efa35
  342474:	bf800000 	.word	0xbf800000
  342478:	c4f52a8f 	.word	0xc4f52a8f
  34247c:	4646      	mov	r6, r8
  34247e:	2201      	movs	r2, #1
  342480:	2334      	movs	r3, #52
  342482:	6166      	str	r6, [r4, #20]
  342484:	54e2      	strb	r2, [r4, r3]
  342486:	6c20      	ldr	r0, [r4, #64]
  342488:	23e8      	movs	r3, #232
  34248a:	49ad      	ldr	r1, [pc, #692]	(342740 <_ZN4Moto12UpdatePhysicEf+0xb20>)
  34248c:	4680      	mov	r8, r0
  34248e:	58e8      	ldr	r0, [r5, r3]
  342490:	f73c ee7c 	blx	27f18c <_stack+0x1ff18c>
  342494:	2180      	movs	r1, #128
  342496:	0609      	lsls	r1, r1, #24
  342498:	1840      	adds	r0, r0, r1
  34249a:	6be1      	ldr	r1, [r4, #60]
  34249c:	f73c ee76 	blx	27f18c <_stack+0x1ff18c>
  3424a0:	6ba1      	ldr	r1, [r4, #56]
  3424a2:	f73c ee08 	blx	27f0b4 <_stack+0x1ff0b4>
  3424a6:	23ec      	movs	r3, #236
  3424a8:	58e9      	ldr	r1, [r5, r3]
  3424aa:	1c06      	adds	r6, r0, #0
  3424ac:	4640      	mov	r0, r8
  3424ae:	f73c ee6e 	blx	27f18c <_stack+0x1ff18c>
  3424b2:	1c01      	adds	r1, r0, #0
  3424b4:	1c30      	adds	r0, r6, #0
  3424b6:	f73c e9f6 	blx	27e8a4 <_stack+0x1fe8a4>
  3424ba:	49a2      	ldr	r1, [pc, #648]	(342744 <_ZN4Moto12UpdatePhysicEf+0xb24>)
  3424bc:	f73c e9f2 	blx	27e8a4 <_stack+0x1fe8a4>
  3424c0:	1c01      	adds	r1, r0, #0
  3424c2:	4648      	mov	r0, r9
  3424c4:	f73c ee62 	blx	27f18c <_stack+0x1ff18c>
  3424c8:	1c01      	adds	r1, r0, #0
  3424ca:	4640      	mov	r0, r8
  3424cc:	f73c ed86 	blx	27efdc <_stack+0x1fefdc>
  3424d0:	1c01      	adds	r1, r0, #0
  3424d2:	6420      	str	r0, [r4, #64]
  3424d4:	4648      	mov	r0, r9
  3424d6:	f73c ee5a 	blx	27f18c <_stack+0x1ff18c>
  3424da:	6be1      	ldr	r1, [r4, #60]
  3424dc:	f73c ed7e 	blx	27efdc <_stack+0x1fefdc>
  3424e0:	6ae1      	ldr	r1, [r4, #44]
  3424e2:	1c06      	adds	r6, r0, #0
  3424e4:	63e0      	str	r0, [r4, #60]
  3424e6:	6aa0      	ldr	r0, [r4, #40]
  3424e8:	f73c e9dc 	blx	27e8a4 <_stack+0x1fe8a4>
  3424ec:	1c01      	adds	r1, r0, #0
  3424ee:	1c30      	adds	r0, r6, #0
  3424f0:	f73c e9d8 	blx	27e8a4 <_stack+0x1fe8a4>
  3424f4:	23f4      	movs	r3, #244
  3424f6:	63e0      	str	r0, [r4, #60]
  3424f8:	58eb      	ldr	r3, [r5, r3]
  3424fa:	2280      	movs	r2, #128
  3424fc:	0612      	lsls	r2, r2, #24
  3424fe:	18d2      	adds	r2, r2, r3
  342500:	1c11      	adds	r1, r2, #0
  342502:	1c06      	adds	r6, r0, #0
  342504:	4690      	mov	r8, r2
  342506:	f73c eb6c 	blx	27ebe0 <_stack+0x1febe0>
  34250a:	2800      	cmp	r0, #0
  34250c:	d000      	beq.n	342510 <_ZN4Moto12UpdatePhysicEf+0x8f0>
  34250e:	4646      	mov	r6, r8
  342510:	23f0      	movs	r3, #240
  342512:	58eb      	ldr	r3, [r5, r3]
  342514:	1c30      	adds	r0, r6, #0
  342516:	1c19      	adds	r1, r3, #0
  342518:	4698      	mov	r8, r3
  34251a:	f73c eb62 	blx	27ebe0 <_stack+0x1febe0>
  34251e:	2800      	cmp	r0, #0
  342520:	d100      	bne.n	342524 <_ZN4Moto12UpdatePhysicEf+0x904>
  342522:	4646      	mov	r6, r8
  342524:	6aa3      	ldr	r3, [r4, #40]
  342526:	63e6      	str	r6, [r4, #60]
  342528:	26d0      	movs	r6, #208
  34252a:	62e3      	str	r3, [r4, #44]
  34252c:	2348      	movs	r3, #72
  34252e:	449b      	add	fp, r3
  342530:	2384      	movs	r3, #132
  342532:	58eb      	ldr	r3, [r5, r3]
  342534:	9804      	ldr	r0, [sp, #16]
  342536:	3701      	adds	r7, #1
  342538:	44b2      	add	sl, r6
  34253a:	4283      	cmp	r3, r0
  34253c:	dc00      	bgt.n	342540 <_ZN4Moto12UpdatePhysicEf+0x920>
  34253e:	e0d3      	b.n	3426e8 <_ZN4Moto12UpdatePhysicEf+0xac8>
  342540:	2188      	movs	r1, #136
  342542:	586c      	ldr	r4, [r5, r1]
  342544:	9806      	ldr	r0, [sp, #24]
  342546:	445c      	add	r4, fp
  342548:	6b21      	ldr	r1, [r4, #48]
  34254a:	f73c ed48 	blx	27efdc <_stack+0x1fefdc>
  34254e:	1c06      	adds	r6, r0, #0
  342550:	6320      	str	r0, [r4, #48]
  342552:	2f02      	cmp	r7, #2
  342554:	d100      	bne.n	342558 <_ZN4Moto12UpdatePhysicEf+0x938>
  342556:	e0b8      	b.n	3426ca <_ZN4Moto12UpdatePhysicEf+0xaaa>
  342558:	9a05      	ldr	r2, [sp, #20]
  34255a:	4648      	mov	r0, r9
  34255c:	58a9      	ldr	r1, [r5, r2]
  34255e:	f73c ee16 	blx	27f18c <_stack+0x1ff18c>
  342562:	1c01      	adds	r1, r0, #0
  342564:	1c30      	adds	r0, r6, #0
  342566:	f73c ed3a 	blx	27efdc <_stack+0x1fefdc>
  34256a:	6320      	str	r0, [r4, #48]
  34256c:	2334      	movs	r3, #52
  34256e:	5ce3      	ldrb	r3, [r4, r3]
  342570:	2b00      	cmp	r3, #0
  342572:	d100      	bne.n	342576 <_ZN4Moto12UpdatePhysicEf+0x956>
  342574:	e094      	b.n	3426a0 <_ZN4Moto12UpdatePhysicEf+0xa80>
  342576:	69ae      	ldr	r6, [r5, #24]
  342578:	9704      	str	r7, [sp, #16]
  34257a:	6b33      	ldr	r3, [r6, #48]
  34257c:	4453      	add	r3, sl
  34257e:	885a      	ldrh	r2, [r3, #2]
  342580:	4b71      	ldr	r3, [pc, #452]	(342748 <_ZN4Moto12UpdatePhysicEf+0xb28>)
  342582:	429a      	cmp	r2, r3
  342584:	d100      	bne.n	342588 <_ZN4Moto12UpdatePhysicEf+0x968>
  342586:	e08d      	b.n	3426a4 <_ZN4Moto12UpdatePhysicEf+0xa84>
  342588:	682a      	ldr	r2, [r5, #0]
  34258a:	239c      	movs	r3, #156
  34258c:	1c28      	adds	r0, r5, #0
  34258e:	58d3      	ldr	r3, [r2, r3]
  342590:	4798      	blx	r3
  342592:	1c03      	adds	r3, r0, #0
  342594:	200c      	movs	r0, #12
  342596:	1900      	adds	r0, r0, r4
  342598:	6899      	ldr	r1, [r3, #8]
  34259a:	4680      	mov	r8, r0
  34259c:	6958      	ldr	r0, [r3, #20]
  34259e:	f73c e982 	blx	27e8a4 <_stack+0x1fe8a4>
  3425a2:	2300      	movs	r3, #0
  3425a4:	1c02      	adds	r2, r0, #0
  3425a6:	9300      	str	r3, [sp, #0]
  3425a8:	1c30      	adds	r0, r6, #0
  3425aa:	4641      	mov	r1, r8
  3425ac:	1c3b      	adds	r3, r7, #0
  3425ae:	f76c fa41 	bl	2aea34 <_ZN16PhysicAttributes9GetHeightERKN6glitch4core8vector3dIfEEfib>
  3425b2:	6961      	ldr	r1, [r4, #20]
  3425b4:	6260      	str	r0, [r4, #36]
  3425b6:	f73c e976 	blx	27e8a4 <_stack+0x1fe8a4>
  3425ba:	69ab      	ldr	r3, [r5, #24]
  3425bc:	6b1b      	ldr	r3, [r3, #48]
  3425be:	4453      	add	r3, sl
  3425c0:	6b19      	ldr	r1, [r3, #48]
  3425c2:	f73c ede4 	blx	27f18c <_stack+0x1ff18c>
  3425c6:	23f4      	movs	r3, #244
  3425c8:	62a0      	str	r0, [r4, #40]
  3425ca:	58eb      	ldr	r3, [r5, r3]
  3425cc:	2180      	movs	r1, #128
  3425ce:	0609      	lsls	r1, r1, #24
  3425d0:	18c9      	adds	r1, r1, r3
  3425d2:	1c06      	adds	r6, r0, #0
  3425d4:	4688      	mov	r8, r1
  3425d6:	f73c eb04 	blx	27ebe0 <_stack+0x1febe0>
  3425da:	2800      	cmp	r0, #0
  3425dc:	d000      	beq.n	3425e0 <_ZN4Moto12UpdatePhysicEf+0x9c0>
  3425de:	4646      	mov	r6, r8
  3425e0:	23f0      	movs	r3, #240
  3425e2:	58eb      	ldr	r3, [r5, r3]
  3425e4:	1c30      	adds	r0, r6, #0
  3425e6:	1c19      	adds	r1, r3, #0
  3425e8:	4698      	mov	r8, r3
  3425ea:	f73c eafa 	blx	27ebe0 <_stack+0x1febe0>
  3425ee:	2800      	cmp	r0, #0
  3425f0:	d100      	bne.n	3425f4 <_ZN4Moto12UpdatePhysicEf+0x9d4>
  3425f2:	4646      	mov	r6, r8
  3425f4:	62a6      	str	r6, [r4, #40]
  3425f6:	6b21      	ldr	r1, [r4, #48]
  3425f8:	4648      	mov	r0, r9
  3425fa:	f73c edc8 	blx	27f18c <_stack+0x1ff18c>
  3425fe:	6961      	ldr	r1, [r4, #20]
  342600:	f73c ecec 	blx	27efdc <_stack+0x1fefdc>
  342604:	2334      	movs	r3, #52
  342606:	6160      	str	r0, [r4, #20]
  342608:	5ce3      	ldrb	r3, [r4, r3]
  34260a:	1c06      	adds	r6, r0, #0
  34260c:	2b00      	cmp	r3, #0
  34260e:	d035      	beq.n	34267c <_ZN4Moto12UpdatePhysicEf+0xa5c>
  342610:	6b20      	ldr	r0, [r4, #48]
  342612:	2100      	movs	r1, #0
  342614:	f73c eae4 	blx	27ebe0 <_stack+0x1febe0>
  342618:	2800      	cmp	r0, #0
  34261a:	d02f      	beq.n	34267c <_ZN4Moto12UpdatePhysicEf+0xa5c>
  34261c:	69ab      	ldr	r3, [r5, #24]
  34261e:	2180      	movs	r1, #128
  342620:	0609      	lsls	r1, r1, #24
  342622:	6b1b      	ldr	r3, [r3, #48]
  342624:	4698      	mov	r8, r3
  342626:	44d0      	add	r8, sl
  342628:	4643      	mov	r3, r8
  34262a:	6a98      	ldr	r0, [r3, #40]
  34262c:	239a      	movs	r3, #154
  34262e:	005b      	lsls	r3, r3, #1
  342630:	1840      	adds	r0, r0, r1
  342632:	58e9      	ldr	r1, [r5, r3]
  342634:	f73c edaa 	blx	27f18c <_stack+0x1ff18c>
  342638:	4642      	mov	r2, r8
  34263a:	9007      	str	r0, [sp, #28]
  34263c:	6ad0      	ldr	r0, [r2, #44]
  34263e:	2380      	movs	r3, #128
  342640:	061b      	lsls	r3, r3, #24
  342642:	18c0      	adds	r0, r0, r3
  342644:	239c      	movs	r3, #156
  342646:	005b      	lsls	r3, r3, #1
  342648:	58e9      	ldr	r1, [r5, r3]
  34264a:	f73c eda0 	blx	27f18c <_stack+0x1ff18c>
  34264e:	1c01      	adds	r1, r0, #0
  342650:	9807      	ldr	r0, [sp, #28]
  342652:	f73c ecc4 	blx	27efdc <_stack+0x1fefdc>
  342656:	4641      	mov	r1, r8
  342658:	9007      	str	r0, [sp, #28]
  34265a:	6b08      	ldr	r0, [r1, #48]
  34265c:	2280      	movs	r2, #128
  34265e:	239e      	movs	r3, #158
  342660:	0612      	lsls	r2, r2, #24
  342662:	005b      	lsls	r3, r3, #1
  342664:	58e9      	ldr	r1, [r5, r3]
  342666:	1880      	adds	r0, r0, r2
  342668:	f73c ed90 	blx	27f18c <_stack+0x1ff18c>
  34266c:	1c01      	adds	r1, r0, #0
  34266e:	9807      	ldr	r0, [sp, #28]
  342670:	f73c ecb4 	blx	27efdc <_stack+0x1fefdc>
  342674:	4935      	ldr	r1, [pc, #212]	(34274c <_ZN4Moto12UpdatePhysicEf+0xb2c>)
  342676:	f73c ed8a 	blx	27f18c <_stack+0x1ff18c>
  34267a:	6320      	str	r0, [r4, #48]
  34267c:	6a63      	ldr	r3, [r4, #36]
  34267e:	21fe      	movs	r1, #254
  342680:	0589      	lsls	r1, r1, #22
  342682:	1c18      	adds	r0, r3, #0
  342684:	4698      	mov	r8, r3
  342686:	f73c ecaa 	blx	27efdc <_stack+0x1fefdc>
  34268a:	1c01      	adds	r1, r0, #0
  34268c:	1c30      	adds	r0, r6, #0
  34268e:	f73c eb9e 	blx	27edcc <_stack+0x1fedcc>
  342692:	2800      	cmp	r0, #0
  342694:	d000      	beq.n	342698 <_ZN4Moto12UpdatePhysicEf+0xa78>
  342696:	e6f1      	b.n	34247c <_ZN4Moto12UpdatePhysicEf+0x85c>
  342698:	2200      	movs	r2, #0
  34269a:	2334      	movs	r3, #52
  34269c:	54e2      	strb	r2, [r4, r3]
  34269e:	e6f2      	b.n	342486 <_ZN4Moto12UpdatePhysicEf+0x866>
  3426a0:	69ae      	ldr	r6, [r5, #24]
  3426a2:	9704      	str	r7, [sp, #16]
  3426a4:	682a      	ldr	r2, [r5, #0]
  3426a6:	239c      	movs	r3, #156
  3426a8:	1c28      	adds	r0, r5, #0
  3426aa:	58d3      	ldr	r3, [r2, r3]
  3426ac:	4798      	blx	r3
  3426ae:	1c03      	adds	r3, r0, #0
  3426b0:	6899      	ldr	r1, [r3, #8]
  3426b2:	6940      	ldr	r0, [r0, #20]
  3426b4:	f73c e8f6 	blx	27e8a4 <_stack+0x1fe8a4>
  3426b8:	1c23      	adds	r3, r4, #0
  3426ba:	1c02      	adds	r2, r0, #0
  3426bc:	330c      	adds	r3, #12
  3426be:	1c30      	adds	r0, r6, #0
  3426c0:	2100      	movs	r1, #0
  3426c2:	9700      	str	r7, [sp, #0]
  3426c4:	f76c fb24 	bl	2aed10 <_ZN16PhysicAttributes13GetHeightFromEifRKN6glitch4core8vector3dIfEEi>
  3426c8:	e773      	b.n	3425b2 <_ZN4Moto12UpdatePhysicEf+0x992>
  3426ca:	9a05      	ldr	r2, [sp, #20]
  3426cc:	4648      	mov	r0, r9
  3426ce:	58a9      	ldr	r1, [r5, r2]
  3426d0:	f73c ed5c 	blx	27f18c <_stack+0x1ff18c>
  3426d4:	4b1e      	ldr	r3, [pc, #120]	(342750 <_ZN4Moto12UpdatePhysicEf+0xb30>)
  3426d6:	58e9      	ldr	r1, [r5, r3]
  3426d8:	f73c ed58 	blx	27f18c <_stack+0x1ff18c>
  3426dc:	1c01      	adds	r1, r0, #0
  3426de:	1c30      	adds	r0, r6, #0
  3426e0:	f73c e8e0 	blx	27e8a4 <_stack+0x1fe8a4>
  3426e4:	6320      	str	r0, [r4, #48]
  3426e6:	e741      	b.n	34256c <_ZN4Moto12UpdatePhysicEf+0x94c>
  3426e8:	1c28      	adds	r0, r5, #0
  3426ea:	f003 ff15 	bl	346518 <_ZNK7Vehicle10isAirborneEv>
  3426ee:	2800      	cmp	r0, #0
  3426f0:	d100      	bne.n	3426f4 <_ZN4Moto12UpdatePhysicEf+0xad4>
  3426f2:	e0e3      	b.n	3428bc <_ZN4Moto12UpdatePhysicEf+0xc9c>
  3426f4:	4b17      	ldr	r3, [pc, #92]	(342754 <_ZN4Moto12UpdatePhysicEf+0xb34>)
  3426f6:	2201      	movs	r2, #1
  3426f8:	54ea      	strb	r2, [r5, r3]
  3426fa:	1c28      	adds	r0, r5, #0
  3426fc:	4649      	mov	r1, r9
  3426fe:	f00c fd73 	bl	34f1e8 <_ZN7Vehicle12HandleLightsEf>
  342702:	23c0      	movs	r3, #192
  342704:	005b      	lsls	r3, r3, #1
  342706:	58eb      	ldr	r3, [r5, r3]
  342708:	079f      	lsls	r7, r3, #30
  34270a:	d500      	bpl.n	34270e <_ZN4Moto12UpdatePhysicEf+0xaee>
  34270c:	e090      	b.n	342830 <_ZN4Moto12UpdatePhysicEf+0xc10>
  34270e:	2399      	movs	r3, #153
  342710:	009b      	lsls	r3, r3, #2
  342712:	58e8      	ldr	r0, [r5, r3]
  342714:	2100      	movs	r1, #0
  342716:	f73c eb5a 	blx	27edcc <_stack+0x1fedcc>
  34271a:	2800      	cmp	r0, #0
  34271c:	d100      	bne.n	342720 <_ZN4Moto12UpdatePhysicEf+0xb00>
  34271e:	e087      	b.n	342830 <_ZN4Moto12UpdatePhysicEf+0xc10>
  342720:	2388      	movs	r3, #136
  342722:	58eb      	ldr	r3, [r5, r3]
  342724:	2284      	movs	r2, #132
  342726:	58aa      	ldr	r2, [r5, r2]
  342728:	2a00      	cmp	r2, #0
  34272a:	dd23      	ble.n	342774 <_ZN4Moto12UpdatePhysicEf+0xb54>
  34272c:	2601      	movs	r6, #1
  34272e:	2044      	movs	r0, #68
  342730:	46b0      	mov	r8, r6
  342732:	2100      	movs	r1, #0
  342734:	2200      	movs	r2, #0
  342736:	4684      	mov	ip, r0
  342738:	2488      	movs	r4, #136
  34273a:	2684      	movs	r6, #132
  34273c:	e00d      	b.n	34275a <_ZN4Moto12UpdatePhysicEf+0xb3a>
  34273e:	46c0      	nop			(mov r8, r8)
  342740:	447a0000 	.word	0x447a0000
  342744:	411ccccd 	.word	0x411ccccd
  342748:	00005ffd 	.word	0x00005ffd
  34274c:	42c80000 	.word	0x42c80000
  342750:	0000044c 	.word	0x0000044c
  342754:	0000021d 	.word	0x0000021d
  342758:	592b      	ldr	r3, [r5, r4]
  34275a:	1858      	adds	r0, r3, r1
  34275c:	6c40      	ldr	r0, [r0, #68]
  34275e:	2800      	cmp	r0, #0
  342760:	d003      	beq.n	34276a <_ZN4Moto12UpdatePhysicEf+0xb4a>
  342762:	4643      	mov	r3, r8
  342764:	4667      	mov	r7, ip
  342766:	55c3      	strb	r3, [r0, r7]
  342768:	592b      	ldr	r3, [r5, r4]
  34276a:	59a8      	ldr	r0, [r5, r6]
  34276c:	3201      	adds	r2, #1
  34276e:	3148      	adds	r1, #72
  342770:	4290      	cmp	r0, r2
  342772:	dcf1      	bgt.n	342758 <_ZN4Moto12UpdatePhysicEf+0xb38>
  342774:	227c      	movs	r2, #124
  342776:	5c9a      	ldrb	r2, [r3, r2]
  342778:	2a00      	cmp	r2, #0
  34277a:	d003      	beq.n	342784 <_ZN4Moto12UpdatePhysicEf+0xb64>
  34277c:	2234      	movs	r2, #52
  34277e:	5c9b      	ldrb	r3, [r3, r2]
  342780:	2b00      	cmp	r3, #0
  342782:	d060      	beq.n	342846 <_ZN4Moto12UpdatePhysicEf+0xc26>
  342784:	9808      	ldr	r0, [sp, #32]
  342786:	4cb6      	ldr	r4, [pc, #728]	(342a60 <_ZN4Moto12UpdatePhysicEf+0xe40>)
  342788:	4eb6      	ldr	r6, [pc, #728]	(342a64 <_ZN4Moto12UpdatePhysicEf+0xe44>)
  34278a:	5903      	ldr	r3, [r0, r4]
  34278c:	59a8      	ldr	r0, [r5, r6]
  34278e:	681f      	ldr	r7, [r3, #0]
  342790:	f73c e900 	blx	27e994 <_stack+0x1fe994>
  342794:	1c01      	adds	r1, r0, #0
  342796:	1c38      	adds	r0, r7, #0
  342798:	f78a fd84 	bl	2cd2a4 <_ZN18AchievementManager13recordWheelieEi>
  34279c:	2300      	movs	r3, #0
  34279e:	51ab      	str	r3, [r5, r6]
  3427a0:	2388      	movs	r3, #136
  3427a2:	58eb      	ldr	r3, [r5, r3]
  3427a4:	227c      	movs	r2, #124
  3427a6:	5c9a      	ldrb	r2, [r3, r2]
  3427a8:	2a00      	cmp	r2, #0
  3427aa:	d104      	bne.n	3427b6 <_ZN4Moto12UpdatePhysicEf+0xb96>
  3427ac:	2234      	movs	r2, #52
  3427ae:	5c9b      	ldrb	r3, [r3, r2]
  3427b0:	2b00      	cmp	r3, #0
  3427b2:	d000      	beq.n	3427b6 <_ZN4Moto12UpdatePhysicEf+0xb96>
  3427b4:	e293      	b.n	342cde <_ZN4Moto12UpdatePhysicEf+0x10be>
  3427b6:	9e08      	ldr	r6, [sp, #32]
  3427b8:	5933      	ldr	r3, [r6, r4]
  3427ba:	2487      	movs	r4, #135
  3427bc:	00e4      	lsls	r4, r4, #3
  3427be:	5928      	ldr	r0, [r5, r4]
  3427c0:	681e      	ldr	r6, [r3, #0]
  3427c2:	f73c e8e8 	blx	27e994 <_stack+0x1fe994>
  3427c6:	1c01      	adds	r1, r0, #0
  3427c8:	1c30      	adds	r0, r6, #0
  3427ca:	f78a fd65 	bl	2cd298 <_ZN18AchievementManager13recordStoppieEi>
  3427ce:	2300      	movs	r3, #0
  3427d0:	512b      	str	r3, [r5, r4]
  3427d2:	23c6      	movs	r3, #198
  3427d4:	005b      	lsls	r3, r3, #1
  3427d6:	58e8      	ldr	r0, [r5, r3]
  3427d8:	2100      	movs	r1, #0
  3427da:	f73b eed2 	blx	27e580 <_stack+0x1fe580>
  3427de:	2800      	cmp	r0, #0
  3427e0:	d01b      	beq.n	34281a <_ZN4Moto12UpdatePhysicEf+0xbfa>
  3427e2:	23c8      	movs	r3, #200
  3427e4:	005b      	lsls	r3, r3, #1
  3427e6:	58e8      	ldr	r0, [r5, r3]
  3427e8:	2100      	movs	r1, #0
  3427ea:	f73b eeca 	blx	27e580 <_stack+0x1fe580>
  3427ee:	2800      	cmp	r0, #0
  3427f0:	d013      	beq.n	34281a <_ZN4Moto12UpdatePhysicEf+0xbfa>
  3427f2:	23bc      	movs	r3, #188
  3427f4:	005b      	lsls	r3, r3, #1
  3427f6:	58e8      	ldr	r0, [r5, r3]
  3427f8:	2100      	movs	r1, #0
  3427fa:	f73b eec2 	blx	27e580 <_stack+0x1fe580>
  3427fe:	2800      	cmp	r0, #0
  342800:	d00b      	beq.n	34281a <_ZN4Moto12UpdatePhysicEf+0xbfa>
  342802:	2394      	movs	r3, #148
  342804:	009b      	lsls	r3, r3, #2
  342806:	58ec      	ldr	r4, [r5, r3]
  342808:	464f      	mov	r7, r9
  34280a:	1c28      	adds	r0, r5, #0
  34280c:	6ca1      	ldr	r1, [r4, #72]
  34280e:	2200      	movs	r2, #0
  342810:	4b95      	ldr	r3, [pc, #596]	(342a68 <_ZN4Moto12UpdatePhysicEf+0xe48>)
  342812:	9700      	str	r7, [sp, #0]
  342814:	f004 f8c4 	bl	3469a0 <_ZNK7Vehicle19_accelerateVelocityEffff>
  342818:	64a0      	str	r0, [r4, #72]
  34281a:	23d4      	movs	r3, #212
  34281c:	005b      	lsls	r3, r3, #1
  34281e:	2200      	movs	r2, #0
  342820:	b04f      	add	sp, #316
  342822:	54ea      	strb	r2, [r5, r3]
  342824:	bc3c      	pop	{r2, r3, r4, r5}
  342826:	4690      	mov	r8, r2
  342828:	4699      	mov	r9, r3
  34282a:	46a2      	mov	sl, r4
  34282c:	46ab      	mov	fp, r5
  34282e:	bdf0      	pop	{r4, r5, r6, r7, pc}
  342830:	2388      	movs	r3, #136
  342832:	58eb      	ldr	r3, [r5, r3]
  342834:	227c      	movs	r2, #124
  342836:	5c9a      	ldrb	r2, [r3, r2]
  342838:	2a00      	cmp	r2, #0
  34283a:	d100      	bne.n	34283e <_ZN4Moto12UpdatePhysicEf+0xc1e>
  34283c:	e772      	b.n	342724 <_ZN4Moto12UpdatePhysicEf+0xb04>
  34283e:	2234      	movs	r2, #52
  342840:	5c9b      	ldrb	r3, [r3, r2]
  342842:	2b00      	cmp	r3, #0
  342844:	d19e      	bne.n	342784 <_ZN4Moto12UpdatePhysicEf+0xb64>
  342846:	4f87      	ldr	r7, [pc, #540]	(342a64 <_ZN4Moto12UpdatePhysicEf+0xe44>)
  342848:	239a      	movs	r3, #154
  34284a:	005b      	lsls	r3, r3, #1
  34284c:	58e9      	ldr	r1, [r5, r3]
  34284e:	239c      	movs	r3, #156
  342850:	59ee      	ldr	r6, [r5, r7]
  342852:	005b      	lsls	r3, r3, #1
  342854:	58ec      	ldr	r4, [r5, r3]
  342856:	239e      	movs	r3, #158
  342858:	005b      	lsls	r3, r3, #1
  34285a:	1c08      	adds	r0, r1, #0
  34285c:	46b2      	mov	sl, r6
  34285e:	58ee      	ldr	r6, [r5, r3]
  342860:	f73c ec94 	blx	27f18c <_stack+0x1ff18c>
  342864:	1c21      	adds	r1, r4, #0
  342866:	4680      	mov	r8, r0
  342868:	1c20      	adds	r0, r4, #0
  34286a:	f73c ec90 	blx	27f18c <_stack+0x1ff18c>
  34286e:	1c01      	adds	r1, r0, #0
  342870:	4640      	mov	r0, r8
  342872:	f73c ebb4 	blx	27efdc <_stack+0x1fefdc>
  342876:	1c31      	adds	r1, r6, #0
  342878:	1c04      	adds	r4, r0, #0
  34287a:	1c30      	adds	r0, r6, #0
  34287c:	f73c ec86 	blx	27f18c <_stack+0x1ff18c>
  342880:	1c01      	adds	r1, r0, #0
  342882:	1c20      	adds	r0, r4, #0
  342884:	f73c ebaa 	blx	27efdc <_stack+0x1fefdc>
  342888:	f73c ea28 	blx	27ecdc <_stack+0x1fecdc>
  34288c:	f73b ef50 	blx	27e730 <_stack+0x1fe730>
  342890:	f73c e988 	blx	27eba4 <_stack+0x1feba4>
  342894:	1c01      	adds	r1, r0, #0
  342896:	4648      	mov	r0, r9
  342898:	f73c ec78 	blx	27f18c <_stack+0x1ff18c>
  34289c:	1c01      	adds	r1, r0, #0
  34289e:	4650      	mov	r0, sl
  3428a0:	f73c eb9c 	blx	27efdc <_stack+0x1fefdc>
  3428a4:	51e8      	str	r0, [r5, r7]
  3428a6:	4c6e      	ldr	r4, [pc, #440]	(342a60 <_ZN4Moto12UpdatePhysicEf+0xe40>)
  3428a8:	9f08      	ldr	r7, [sp, #32]
  3428aa:	593b      	ldr	r3, [r7, r4]
  3428ac:	681e      	ldr	r6, [r3, #0]
  3428ae:	f73c e872 	blx	27e994 <_stack+0x1fe994>
  3428b2:	1c01      	adds	r1, r0, #0
  3428b4:	1c30      	adds	r0, r6, #0
  3428b6:	f78a fcf5 	bl	2cd2a4 <_ZN18AchievementManager13recordWheelieEi>
  3428ba:	e771      	b.n	3427a0 <_ZN4Moto12UpdatePhysicEf+0xb80>
  3428bc:	4b6b      	ldr	r3, [pc, #428]	(342a6c <_ZN4Moto12UpdatePhysicEf+0xe4c>)
  3428be:	5cea      	ldrb	r2, [r5, r3]
  3428c0:	2a00      	cmp	r2, #0
  3428c2:	d100      	bne.n	3428c6 <_ZN4Moto12UpdatePhysicEf+0xca6>
  3428c4:	e719      	b.n	3426fa <_ZN4Moto12UpdatePhysicEf+0xada>
  3428c6:	54e8      	strb	r0, [r5, r3]
  3428c8:	9908      	ldr	r1, [sp, #32]
  3428ca:	9e0a      	ldr	r6, [sp, #40]
  3428cc:	23a0      	movs	r3, #160
  3428ce:	009b      	lsls	r3, r3, #2
  3428d0:	58ea      	ldr	r2, [r5, r3]
  3428d2:	598b      	ldr	r3, [r1, r6]
  3428d4:	6818      	ldr	r0, [r3, #0]
  3428d6:	1c01      	adds	r1, r0, #0
  3428d8:	1e4c      	subs	r4, r1, #1
  3428da:	41a1      	sbcs	r1, r4
  3428dc:	1d03      	adds	r3, r0, #4
  3428de:	4249      	negs	r1, r1
  3428e0:	400b      	ands	r3, r1
  3428e2:	4293      	cmp	r3, r2
  3428e4:	d000      	beq.n	3428e8 <_ZN4Moto12UpdatePhysicEf+0xcc8>
  3428e6:	e708      	b.n	3426fa <_ZN4Moto12UpdatePhysicEf+0xada>
  3428e8:	f7e5 fc22 	bl	328130 <_ZN6Player12jumpFinishedEv>
  3428ec:	e705      	b.n	3426fa <_ZN4Moto12UpdatePhysicEf+0xada>
  3428ee:	2700      	movs	r7, #0
  3428f0:	9704      	str	r7, [sp, #16]
  3428f2:	9705      	str	r7, [sp, #20]
  3428f4:	f7ff fbcc 	bl	342090 <_ZN4Moto12UpdatePhysicEf+0x470>
  3428f8:	23c6      	movs	r3, #198
  3428fa:	005b      	lsls	r3, r3, #1
  3428fc:	58e8      	ldr	r0, [r5, r3]
  3428fe:	2100      	movs	r1, #0
  342900:	f73b ee3e 	blx	27e580 <_stack+0x1fe580>
  342904:	2800      	cmp	r0, #0
  342906:	d001      	beq.n	34290c <_ZN4Moto12UpdatePhysicEf+0xcec>
  342908:	f7ff fa4e 	bl	341da8 <_ZN4Moto12UpdatePhysicEf+0x188>
  34290c:	238a      	movs	r3, #138
  34290e:	00db      	lsls	r3, r3, #3
  342910:	5ceb      	ldrb	r3, [r5, r3]
  342912:	2b00      	cmp	r3, #0
  342914:	d101      	bne.n	34291a <_ZN4Moto12UpdatePhysicEf+0xcfa>
  342916:	f7ff fa4b 	bl	341db0 <_ZN4Moto12UpdatePhysicEf+0x190>
  34291a:	2488      	movs	r4, #136
  34291c:	592a      	ldr	r2, [r5, r4]
  34291e:	237c      	movs	r3, #124
  342920:	5cd3      	ldrb	r3, [r2, r3]
  342922:	2b00      	cmp	r3, #0
  342924:	d101      	bne.n	34292a <_ZN4Moto12UpdatePhysicEf+0xd0a>
  342926:	f7ff fa43 	bl	341db0 <_ZN4Moto12UpdatePhysicEf+0x190>
  34292a:	2694      	movs	r6, #148
  34292c:	00b6      	lsls	r6, r6, #2
  34292e:	59ab      	ldr	r3, [r5, r6]
  342930:	2108      	movs	r1, #8
  342932:	278c      	movs	r7, #140
  342934:	881a      	ldrh	r2, [r3, #0]
  342936:	00ff      	lsls	r7, r7, #3
  342938:	438a      	bics	r2, r1
  34293a:	801a      	strh	r2, [r3, #0]
  34293c:	218c      	movs	r1, #140
  34293e:	2200      	movs	r2, #0
  342940:	505a      	str	r2, [r3, r1]
  342942:	59eb      	ldr	r3, [r5, r7]
  342944:	2b00      	cmp	r3, #0
  342946:	d001      	beq.n	34294c <_ZN4Moto12UpdatePhysicEf+0xd2c>
  342948:	f7ff fa42 	bl	341dd0 <_ZN4Moto12UpdatePhysicEf+0x1b0>
  34294c:	a815      	add	r0, sp, #84
  34294e:	6142      	str	r2, [r0, #20]
  342950:	6182      	str	r2, [r0, #24]
  342952:	61c2      	str	r2, [r0, #28]
  342954:	6202      	str	r2, [r0, #32]
  342956:	6242      	str	r2, [r0, #36]
  342958:	62c2      	str	r2, [r0, #44]
  34295a:	6302      	str	r2, [r0, #48]
  34295c:	63c2      	str	r2, [r0, #60]
  34295e:	6382      	str	r2, [r0, #56]
  342960:	2228      	movs	r2, #40
  342962:	5483      	strb	r3, [r0, r2]
  342964:	2101      	movs	r1, #1
  342966:	2234      	movs	r2, #52
  342968:	5483      	strb	r3, [r0, r2]
  34296a:	6043      	str	r3, [r0, #4]
  34296c:	6083      	str	r3, [r0, #8]
  34296e:	60c3      	str	r3, [r0, #12]
  342970:	7403      	strb	r3, [r0, #16]
  342972:	9115      	str	r1, [sp, #84]
  342974:	592b      	ldr	r3, [r5, r4]
  342976:	4680      	mov	r8, r0
  342978:	a840      	add	r0, sp, #256
  34297a:	6819      	ldr	r1, [r3, #0]
  34297c:	f0a6 fe10 	bl	3e95a0 <_ZNK6glitch5scene10ISceneNode19getAbsolutePositionEv>
  342980:	9840      	ldr	r0, [sp, #256]
  342982:	493b      	ldr	r1, [pc, #236]	(342a70 <_ZN4Moto12UpdatePhysicEf+0xe50>)
  342984:	f73c eb96 	blx	27f0b4 <_stack+0x1ff0b4>
  342988:	592b      	ldr	r3, [r5, r4]
  34298a:	a93d      	add	r1, sp, #244
  34298c:	468a      	mov	sl, r1
  34298e:	4683      	mov	fp, r0
  342990:	6819      	ldr	r1, [r3, #0]
  342992:	4650      	mov	r0, sl
  342994:	f0a6 fe04 	bl	3e95a0 <_ZNK6glitch5scene10ISceneNode19getAbsolutePositionEv>
  342998:	4652      	mov	r2, sl
  34299a:	6850      	ldr	r0, [r2, #4]
  34299c:	4934      	ldr	r1, [pc, #208]	(342a70 <_ZN4Moto12UpdatePhysicEf+0xe50>)
  34299e:	f73c eb8a 	blx	27f0b4 <_stack+0x1ff0b4>
  3429a2:	ab25      	add	r3, sp, #148
  3429a4:	4659      	mov	r1, fp
  3429a6:	6058      	str	r0, [r3, #4]
  3429a8:	9125      	str	r1, [sp, #148]
  3429aa:	59a9      	ldr	r1, [r5, r6]
  3429ac:	4a31      	ldr	r2, [pc, #196]	(342a74 <_ZN4Moto12UpdatePhysicEf+0xe54>)
  3429ae:	9e08      	ldr	r6, [sp, #32]
  3429b0:	4640      	mov	r0, r8
  3429b2:	58b2      	ldr	r2, [r6, r2]
  3429b4:	6812      	ldr	r2, [r2, #0]
  3429b6:	f227 ff4b 	bl	56a850 <_ZN18b2RevoluteJointDef10InitializeEP6b2BodyS1_RK6b2Vec2>
  3429ba:	4b2f      	ldr	r3, [pc, #188]	(342a78 <_ZN4Moto12UpdatePhysicEf+0xe58>)
  3429bc:	4641      	mov	r1, r8
  3429be:	58f3      	ldr	r3, [r6, r3]
  3429c0:	6818      	ldr	r0, [r3, #0]
  3429c2:	f22a f873 	bl	56caac <_ZN7b2World11CreateJointEPK10b2JointDef>
  3429c6:	51e8      	str	r0, [r5, r7]
  3429c8:	f7ff fa02 	bl	341dd0 <_ZN4Moto12UpdatePhysicEf+0x1b0>
  3429cc:	2398      	movs	r3, #152
  3429ce:	58e8      	ldr	r0, [r5, r3]
  3429d0:	f73b ef26 	blx	27e820 <_stack+0x1fe820>
  3429d4:	990d      	ldr	r1, [sp, #52]
  3429d6:	1c07      	adds	r7, r0, #0
  3429d8:	980a      	ldr	r0, [sp, #40]
  3429da:	f73c ebd8 	blx	27f18c <_stack+0x1ff18c>
  3429de:	9909      	ldr	r1, [sp, #36]
  3429e0:	1c06      	adds	r6, r0, #0
  3429e2:	980b      	ldr	r0, [sp, #44]
  3429e4:	f73c ebd2 	blx	27f18c <_stack+0x1ff18c>
  3429e8:	1c01      	adds	r1, r0, #0
  3429ea:	1c30      	adds	r0, r6, #0
  3429ec:	f73c eaf6 	blx	27efdc <_stack+0x1fefdc>
  3429f0:	4922      	ldr	r1, [pc, #136]	(342a7c <_ZN4Moto12UpdatePhysicEf+0xe5c>)
  3429f2:	f73c ebcc 	blx	27f18c <_stack+0x1ff18c>
  3429f6:	1c39      	adds	r1, r7, #0
  3429f8:	f73c ebc8 	blx	27f18c <_stack+0x1ff18c>
  3429fc:	990a      	ldr	r1, [sp, #40]
  3429fe:	1c06      	adds	r6, r0, #0
  342a00:	f73c ebc4 	blx	27f18c <_stack+0x1ff18c>
  342a04:	990b      	ldr	r1, [sp, #44]
  342a06:	9009      	str	r0, [sp, #36]
  342a08:	1c30      	adds	r0, r6, #0
  342a0a:	f73c ebc0 	blx	27f18c <_stack+0x1ff18c>
  342a0e:	4651      	mov	r1, sl
  342a10:	900b      	str	r0, [sp, #44]
  342a12:	9804      	ldr	r0, [sp, #16]
  342a14:	f73c ebba 	blx	27f18c <_stack+0x1ff18c>
  342a18:	4641      	mov	r1, r8
  342a1a:	1c06      	adds	r6, r0, #0
  342a1c:	9805      	ldr	r0, [sp, #20]
  342a1e:	f73c ebb6 	blx	27f18c <_stack+0x1ff18c>
  342a22:	1c01      	adds	r1, r0, #0
  342a24:	1c30      	adds	r0, r6, #0
  342a26:	f73c eada 	blx	27efdc <_stack+0x1fefdc>
  342a2a:	4915      	ldr	r1, [pc, #84]	(342a80 <_ZN4Moto12UpdatePhysicEf+0xe60>)
  342a2c:	f73c ebae 	blx	27f18c <_stack+0x1ff18c>
  342a30:	1c01      	adds	r1, r0, #0
  342a32:	1c38      	adds	r0, r7, #0
  342a34:	f73c ebaa 	blx	27f18c <_stack+0x1ff18c>
  342a38:	9904      	ldr	r1, [sp, #16]
  342a3a:	1c06      	adds	r6, r0, #0
  342a3c:	f73c eba6 	blx	27f18c <_stack+0x1ff18c>
  342a40:	9905      	ldr	r1, [sp, #20]
  342a42:	9006      	str	r0, [sp, #24]
  342a44:	1c30      	adds	r0, r6, #0
  342a46:	f73c eba2 	blx	27f18c <_stack+0x1ff18c>
  342a4a:	9007      	str	r0, [sp, #28]
  342a4c:	592c      	ldr	r4, [r5, r4]
  342a4e:	2c00      	cmp	r4, #0
  342a50:	d001      	beq.n	342a56 <_ZN4Moto12UpdatePhysicEf+0xe36>
  342a52:	f7ff fa99 	bl	341f88 <_ZN4Moto12UpdatePhysicEf+0x368>
  342a56:	4b0b      	ldr	r3, [pc, #44]	(342a84 <_ZN4Moto12UpdatePhysicEf+0xe64>)
  342a58:	930a      	str	r3, [sp, #40]
  342a5a:	f7ff fa9e 	bl	341f9a <_ZN4Moto12UpdatePhysicEf+0x37a>
  342a5e:	46c0      	nop			(mov r8, r8)
  342a60:	00000950 	.word	0x00000950
  342a64:	00000434 	.word	0x00000434
  342a68:	3e4ccccd 	.word	0x3e4ccccd
  342a6c:	0000021d 	.word	0x0000021d
  342a70:	42c80000 	.word	0x42c80000
  342a74:	00001c10 	.word	0x00001c10
  342a78:	000012ac 	.word	0x000012ac
  342a7c:	bdcccccd 	.word	0xbdcccccd
  342a80:	be19999a 	.word	0xbe19999a
  342a84:	00002844 	.word	0x00002844
  342a88:	239c      	movs	r3, #156
  342a8a:	58ef      	ldr	r7, [r5, r3]
  342a8c:	2398      	movs	r3, #152
  342a8e:	58e8      	ldr	r0, [r5, r3]
  342a90:	f73b eec6 	blx	27e820 <_stack+0x1fe820>
  342a94:	49d5      	ldr	r1, [pc, #852]	(342dec <_ZN4Moto12UpdatePhysicEf+0x11cc>)
  342a96:	4682      	mov	sl, r0
  342a98:	1c38      	adds	r0, r7, #0
  342a9a:	f73c eb78 	blx	27f18c <_stack+0x1ff18c>
  342a9e:	4651      	mov	r1, sl
  342aa0:	9004      	str	r0, [sp, #16]
  342aa2:	48d3      	ldr	r0, [pc, #844]	(342df0 <_ZN4Moto12UpdatePhysicEf+0x11d0>)
  342aa4:	f73c eb06 	blx	27f0b4 <_stack+0x1ff0b4>
  342aa8:	1c04      	adds	r4, r0, #0
  342aaa:	9806      	ldr	r0, [sp, #24]
  342aac:	1c01      	adds	r1, r0, #0
  342aae:	f73c eb6e 	blx	27f18c <_stack+0x1ff18c>
  342ab2:	1c06      	adds	r6, r0, #0
  342ab4:	9807      	ldr	r0, [sp, #28]
  342ab6:	1c01      	adds	r1, r0, #0
  342ab8:	f73c eb68 	blx	27f18c <_stack+0x1ff18c>
  342abc:	1c01      	adds	r1, r0, #0
  342abe:	1c30      	adds	r0, r6, #0
  342ac0:	f73c ea8c 	blx	27efdc <_stack+0x1fefdc>
  342ac4:	1c01      	adds	r1, r0, #0
  342ac6:	1c20      	adds	r0, r4, #0
  342ac8:	f73c eb60 	blx	27f18c <_stack+0x1ff18c>
  342acc:	1c01      	adds	r1, r0, #0
  342ace:	1c20      	adds	r0, r4, #0
  342ad0:	f73c eb5c 	blx	27f18c <_stack+0x1ff18c>
  342ad4:	2499      	movs	r4, #153
  342ad6:	00a4      	lsls	r4, r4, #2
  342ad8:	4680      	mov	r8, r0
  342ada:	5928      	ldr	r0, [r5, r4]
  342adc:	2100      	movs	r1, #0
  342ade:	4683      	mov	fp, r0
  342ae0:	f73b eeaa 	blx	27e838 <_stack+0x1fe838>
  342ae4:	2800      	cmp	r0, #0
  342ae6:	d100      	bne.n	342aea <_ZN4Moto12UpdatePhysicEf+0xeca>
  342ae8:	e135      	b.n	342d56 <_ZN4Moto12UpdatePhysicEf+0x1136>
  342aea:	21fc      	movs	r1, #252
  342aec:	0589      	lsls	r1, r1, #22
  342aee:	4648      	mov	r0, r9
  342af0:	f73c eb4c 	blx	27f18c <_stack+0x1ff18c>
  342af4:	1c01      	adds	r1, r0, #0
  342af6:	4658      	mov	r0, fp
  342af8:	f73c ea70 	blx	27efdc <_stack+0x1fefdc>
  342afc:	21fe      	movs	r1, #254
  342afe:	5128      	str	r0, [r5, r4]
  342b00:	0589      	lsls	r1, r1, #22
  342b02:	1c06      	adds	r6, r0, #0
  342b04:	f73b ee98 	blx	27e838 <_stack+0x1fe838>
  342b08:	2800      	cmp	r0, #0
  342b0a:	d003      	beq.n	342b14 <_ZN4Moto12UpdatePhysicEf+0xef4>
  342b0c:	21fe      	movs	r1, #254
  342b0e:	0589      	lsls	r1, r1, #22
  342b10:	5129      	str	r1, [r5, r4]
  342b12:	1c0e      	adds	r6, r1, #0
  342b14:	1c38      	adds	r0, r7, #0
  342b16:	49b7      	ldr	r1, [pc, #732]	(342df4 <_ZN4Moto12UpdatePhysicEf+0x11d4>)
  342b18:	f73c eb38 	blx	27f18c <_stack+0x1ff18c>
  342b1c:	4651      	mov	r1, sl
  342b1e:	f73c eb36 	blx	27f18c <_stack+0x1ff18c>
  342b22:	49b3      	ldr	r1, [pc, #716]	(342df0 <_ZN4Moto12UpdatePhysicEf+0x11d0>)
  342b24:	f73c eac6 	blx	27f0b4 <_stack+0x1ff0b4>
  342b28:	1c07      	adds	r7, r0, #0
  342b2a:	20fe      	movs	r0, #254
  342b2c:	1c31      	adds	r1, r6, #0
  342b2e:	0580      	lsls	r0, r0, #22
  342b30:	f73b eeb8 	blx	27e8a4 <_stack+0x1fe8a4>
  342b34:	1c31      	adds	r1, r6, #0
  342b36:	4682      	mov	sl, r0
  342b38:	1c38      	adds	r0, r7, #0
  342b3a:	f73c eb28 	blx	27f18c <_stack+0x1ff18c>
  342b3e:	1c01      	adds	r1, r0, #0
  342b40:	4650      	mov	r0, sl
  342b42:	f73c ea4c 	blx	27efdc <_stack+0x1fefdc>
  342b46:	1c04      	adds	r4, r0, #0
  342b48:	1c21      	adds	r1, r4, #0
  342b4a:	9809      	ldr	r0, [sp, #36]
  342b4c:	f73c eb1e 	blx	27f18c <_stack+0x1ff18c>
  342b50:	1c21      	adds	r1, r4, #0
  342b52:	9009      	str	r0, [sp, #36]
  342b54:	980b      	ldr	r0, [sp, #44]
  342b56:	f73c eb1a 	blx	27f18c <_stack+0x1ff18c>
  342b5a:	49a7      	ldr	r1, [pc, #668]	(342df8 <_ZN4Moto12UpdatePhysicEf+0x11d8>)
  342b5c:	900b      	str	r0, [sp, #44]
  342b5e:	1c38      	adds	r0, r7, #0
  342b60:	f73c eb14 	blx	27f18c <_stack+0x1ff18c>
  342b64:	1c31      	adds	r1, r6, #0
  342b66:	f73c eb12 	blx	27f18c <_stack+0x1ff18c>
  342b6a:	1c01      	adds	r1, r0, #0
  342b6c:	4650      	mov	r0, sl
  342b6e:	f73c ea36 	blx	27efdc <_stack+0x1fefdc>
  342b72:	1c04      	adds	r4, r0, #0
  342b74:	1c21      	adds	r1, r4, #0
  342b76:	9806      	ldr	r0, [sp, #24]
  342b78:	f73c eb08 	blx	27f18c <_stack+0x1ff18c>
  342b7c:	1c21      	adds	r1, r4, #0
  342b7e:	9006      	str	r0, [sp, #24]
  342b80:	9807      	ldr	r0, [sp, #28]
  342b82:	f73c eb04 	blx	27f18c <_stack+0x1ff18c>
  342b86:	4641      	mov	r1, r8
  342b88:	9007      	str	r0, [sp, #28]
  342b8a:	9804      	ldr	r0, [sp, #16]
  342b8c:	f73b ee54 	blx	27e838 <_stack+0x1fe838>
  342b90:	2800      	cmp	r0, #0
  342b92:	d000      	beq.n	342b96 <_ZN4Moto12UpdatePhysicEf+0xf76>
  342b94:	e382      	b.n	34329c <_ZN4Moto12UpdatePhysicEf+0x167c>
  342b96:	4a99      	ldr	r2, [pc, #612]	(342dfc <_ZN4Moto12UpdatePhysicEf+0x11dc>)
  342b98:	920a      	str	r2, [sp, #40]
  342b9a:	2688      	movs	r6, #136
  342b9c:	59ab      	ldr	r3, [r5, r6]
  342b9e:	6858      	ldr	r0, [r3, #4]
  342ba0:	f0a6 fca8 	bl	3e94f4 <_ZNK6glitch5scene10ISceneNode12getAnimatorsEv>
  342ba4:	6803      	ldr	r3, [r0, #0]
  342ba6:	6898      	ldr	r0, [r3, #8]
  342ba8:	6803      	ldr	r3, [r0, #0]
  342baa:	6c5b      	ldr	r3, [r3, #68]
  342bac:	4798      	blx	r3
  342bae:	1e04      	subs	r4, r0, #0
  342bb0:	d100      	bne.n	342bb4 <_ZN4Moto12UpdatePhysicEf+0xf94>
  342bb2:	e1ce      	b.n	342f52 <_ZN4Moto12UpdatePhysicEf+0x1332>
  342bb4:	238a      	movs	r3, #138
  342bb6:	00db      	lsls	r3, r3, #3
  342bb8:	5ceb      	ldrb	r3, [r5, r3]
  342bba:	2b00      	cmp	r3, #0
  342bbc:	d000      	beq.n	342bc0 <_ZN4Moto12UpdatePhysicEf+0xfa0>
  342bbe:	e1c8      	b.n	342f52 <_ZN4Moto12UpdatePhysicEf+0x1332>
  342bc0:	59ae      	ldr	r6, [r5, r6]
  342bc2:	7a33      	ldrb	r3, [r6, #8]
  342bc4:	2b00      	cmp	r3, #0
  342bc6:	d000      	beq.n	342bca <_ZN4Moto12UpdatePhysicEf+0xfaa>
  342bc8:	e127      	b.n	342e1a <_ZN4Moto12UpdatePhysicEf+0x11fa>
  342bca:	2334      	movs	r3, #52
  342bcc:	5cf3      	ldrb	r3, [r6, r3]
  342bce:	2b00      	cmp	r3, #0
  342bd0:	d100      	bne.n	342bd4 <_ZN4Moto12UpdatePhysicEf+0xfb4>
  342bd2:	e122      	b.n	342e1a <_ZN4Moto12UpdatePhysicEf+0x11fa>
  342bd4:	23f5      	movs	r3, #245
  342bd6:	009b      	lsls	r3, r3, #2
  342bd8:	58e8      	ldr	r0, [r5, r3]
  342bda:	23b4      	movs	r3, #180
  342bdc:	58e9      	ldr	r1, [r5, r3]
  342bde:	f73b eece 	blx	27e97c <_stack+0x1fe97c>
  342be2:	2800      	cmp	r0, #0
  342be4:	d100      	bne.n	342be8 <_ZN4Moto12UpdatePhysicEf+0xfc8>
  342be6:	e118      	b.n	342e1a <_ZN4Moto12UpdatePhysicEf+0x11fa>
  342be8:	2399      	movs	r3, #153
  342bea:	009b      	lsls	r3, r3, #2
  342bec:	58e8      	ldr	r0, [r5, r3]
  342bee:	2100      	movs	r1, #0
  342bf0:	f73b ecc6 	blx	27e580 <_stack+0x1fe580>
  342bf4:	2800      	cmp	r0, #0
  342bf6:	d000      	beq.n	342bfa <_ZN4Moto12UpdatePhysicEf+0xfda>
  342bf8:	e106      	b.n	342e08 <_ZN4Moto12UpdatePhysicEf+0x11e8>
  342bfa:	4658      	mov	r0, fp
  342bfc:	2100      	movs	r1, #0
  342bfe:	f73b ecc0 	blx	27e580 <_stack+0x1fe580>
  342c02:	2800      	cmp	r0, #0
  342c04:	d100      	bne.n	342c08 <_ZN4Moto12UpdatePhysicEf+0xfe8>
  342c06:	e0ff      	b.n	342e08 <_ZN4Moto12UpdatePhysicEf+0x11e8>
  342c08:	6870      	ldr	r0, [r6, #4]
  342c0a:	2101      	movs	r1, #1
  342c0c:	6803      	ldr	r3, [r0, #0]
  342c0e:	6c9b      	ldr	r3, [r3, #72]
  342c10:	4798      	blx	r3
  342c12:	6923      	ldr	r3, [r4, #16]
  342c14:	6960      	ldr	r0, [r4, #20]
  342c16:	6826      	ldr	r6, [r4, #0]
  342c18:	18c0      	adds	r0, r0, r3
  342c1a:	f73c e8ba 	blx	27ed90 <_stack+0x1fed90>
  342c1e:	21fc      	movs	r1, #252
  342c20:	0589      	lsls	r1, r1, #22
  342c22:	f73c eab4 	blx	27f18c <_stack+0x1ff18c>
  342c26:	f73b eeb6 	blx	27e994 <_stack+0x1fe994>
  342c2a:	68f3      	ldr	r3, [r6, #12]
  342c2c:	1c01      	adds	r1, r0, #0
  342c2e:	1c20      	adds	r0, r4, #0
  342c30:	4798      	blx	r3
  342c32:	6823      	ldr	r3, [r4, #0]
  342c34:	21fe      	movs	r1, #254
  342c36:	0589      	lsls	r1, r1, #22
  342c38:	6c9b      	ldr	r3, [r3, #72]
  342c3a:	1c20      	adds	r0, r4, #0
  342c3c:	4798      	blx	r3
  342c3e:	2388      	movs	r3, #136
  342c40:	58ea      	ldr	r2, [r5, r3]
  342c42:	2101      	movs	r1, #1
  342c44:	7211      	strb	r1, [r2, #8]
  342c46:	58ee      	ldr	r6, [r5, r3]
  342c48:	e105      	b.n	342e56 <_ZN4Moto12UpdatePhysicEf+0x1236>
  342c4a:	2400      	movs	r4, #0
  342c4c:	f7ff f958 	bl	341f00 <_ZN4Moto12UpdatePhysicEf+0x2e0>
  342c50:	2388      	movs	r3, #136
  342c52:	58e9      	ldr	r1, [r5, r3]
  342c54:	237c      	movs	r3, #124
  342c56:	5ccb      	ldrb	r3, [r1, r3]
  342c58:	2b00      	cmp	r3, #0
  342c5a:	d101      	bne.n	342c60 <_ZN4Moto12UpdatePhysicEf+0x1040>
  342c5c:	f7ff fb0b 	bl	342276 <_ZN4Moto12UpdatePhysicEf+0x656>
  342c60:	2394      	movs	r3, #148
  342c62:	009b      	lsls	r3, r3, #2
  342c64:	58ec      	ldr	r4, [r5, r3]
  342c66:	6ad0      	ldr	r0, [r2, #44]
  342c68:	6a96      	ldr	r6, [r2, #40]
  342c6a:	6c61      	ldr	r1, [r4, #68]
  342c6c:	f73c e9b6 	blx	27efdc <_stack+0x1fefdc>
  342c70:	6c27      	ldr	r7, [r4, #64]
  342c72:	6460      	str	r0, [r4, #68]
  342c74:	1c31      	adds	r1, r6, #0
  342c76:	1c38      	adds	r0, r7, #0
  342c78:	f73c e9b0 	blx	27efdc <_stack+0x1fefdc>
  342c7c:	6420      	str	r0, [r4, #64]
  342c7e:	f7ff fafa 	bl	342276 <_ZN4Moto12UpdatePhysicEf+0x656>
  342c82:	2188      	movs	r1, #136
  342c84:	586e      	ldr	r6, [r5, r1]
  342c86:	2134      	movs	r1, #52
  342c88:	5c71      	ldrb	r1, [r6, r1]
  342c8a:	2900      	cmp	r1, #0
  342c8c:	d101      	bne.n	342c92 <_ZN4Moto12UpdatePhysicEf+0x1072>
  342c8e:	f7ff faeb 	bl	342268 <_ZN4Moto12UpdatePhysicEf+0x648>
  342c92:	2394      	movs	r3, #148
  342c94:	009b      	lsls	r3, r3, #2
  342c96:	58ee      	ldr	r6, [r5, r3]
  342c98:	6a87      	ldr	r7, [r0, #40]
  342c9a:	6ac0      	ldr	r0, [r0, #44]
  342c9c:	6c32      	ldr	r2, [r6, #64]
  342c9e:	6c71      	ldr	r1, [r6, #68]
  342ca0:	4690      	mov	r8, r2
  342ca2:	f73c e99c 	blx	27efdc <_stack+0x1fefdc>
  342ca6:	4641      	mov	r1, r8
  342ca8:	6470      	str	r0, [r6, #68]
  342caa:	1c38      	adds	r0, r7, #0
  342cac:	f73c e996 	blx	27efdc <_stack+0x1fefdc>
  342cb0:	6430      	str	r0, [r6, #64]
  342cb2:	69aa      	ldr	r2, [r5, #24]
  342cb4:	6823      	ldr	r3, [r4, #0]
  342cb6:	6b12      	ldr	r2, [r2, #48]
  342cb8:	f7ff fad6 	bl	342268 <_ZN4Moto12UpdatePhysicEf+0x648>
  342cbc:	21fe      	movs	r1, #254
  342cbe:	0589      	lsls	r1, r1, #22
  342cc0:	f7ff fb4a 	bl	342358 <_ZN4Moto12UpdatePhysicEf+0x738>
  342cc4:	1c38      	adds	r0, r7, #0
  342cc6:	2100      	movs	r1, #0
  342cc8:	f73b ef8a 	blx	27ebe0 <_stack+0x1febe0>
  342ccc:	46b8      	mov	r8, r7
  342cce:	2800      	cmp	r0, #0
  342cd0:	d101      	bne.n	342cd6 <_ZN4Moto12UpdatePhysicEf+0x10b6>
  342cd2:	f7ff fa8d 	bl	3421f0 <_ZN4Moto12UpdatePhysicEf+0x5d0>
  342cd6:	2700      	movs	r7, #0
  342cd8:	46b8      	mov	r8, r7
  342cda:	f7ff fa89 	bl	3421f0 <_ZN4Moto12UpdatePhysicEf+0x5d0>
  342cde:	2687      	movs	r6, #135
  342ce0:	00f6      	lsls	r6, r6, #3
  342ce2:	59a9      	ldr	r1, [r5, r6]
  342ce4:	239a      	movs	r3, #154
  342ce6:	005b      	lsls	r3, r3, #1
  342ce8:	468b      	mov	fp, r1
  342cea:	58e9      	ldr	r1, [r5, r3]
  342cec:	239c      	movs	r3, #156
  342cee:	005b      	lsls	r3, r3, #1
  342cf0:	58ef      	ldr	r7, [r5, r3]
  342cf2:	239e      	movs	r3, #158
  342cf4:	005b      	lsls	r3, r3, #1
  342cf6:	58eb      	ldr	r3, [r5, r3]
  342cf8:	1c08      	adds	r0, r1, #0
  342cfa:	4698      	mov	r8, r3
  342cfc:	f73c ea46 	blx	27f18c <_stack+0x1ff18c>
  342d00:	1c39      	adds	r1, r7, #0
  342d02:	4682      	mov	sl, r0
  342d04:	1c38      	adds	r0, r7, #0
  342d06:	f73c ea42 	blx	27f18c <_stack+0x1ff18c>
  342d0a:	1c01      	adds	r1, r0, #0
  342d0c:	4650      	mov	r0, sl
  342d0e:	f73c e966 	blx	27efdc <_stack+0x1fefdc>
  342d12:	4641      	mov	r1, r8
  342d14:	1c07      	adds	r7, r0, #0
  342d16:	4640      	mov	r0, r8
  342d18:	f73c ea38 	blx	27f18c <_stack+0x1ff18c>
  342d1c:	1c01      	adds	r1, r0, #0
  342d1e:	1c38      	adds	r0, r7, #0
  342d20:	f73c e95c 	blx	27efdc <_stack+0x1fefdc>
  342d24:	f73b efda 	blx	27ecdc <_stack+0x1fecdc>
  342d28:	f73b ed02 	blx	27e730 <_stack+0x1fe730>
  342d2c:	f73b ef3a 	blx	27eba4 <_stack+0x1feba4>
  342d30:	1c01      	adds	r1, r0, #0
  342d32:	4648      	mov	r0, r9
  342d34:	f73c ea2a 	blx	27f18c <_stack+0x1ff18c>
  342d38:	1c01      	adds	r1, r0, #0
  342d3a:	4658      	mov	r0, fp
  342d3c:	f73c e94e 	blx	27efdc <_stack+0x1fefdc>
  342d40:	51a8      	str	r0, [r5, r6]
  342d42:	9a08      	ldr	r2, [sp, #32]
  342d44:	5913      	ldr	r3, [r2, r4]
  342d46:	681c      	ldr	r4, [r3, #0]
  342d48:	f73b ee24 	blx	27e994 <_stack+0x1fe994>
  342d4c:	1c01      	adds	r1, r0, #0
  342d4e:	1c20      	adds	r0, r4, #0
  342d50:	f78a faa2 	bl	2cd298 <_ZN18AchievementManager13recordStoppieEi>
  342d54:	e53d      	b.n	3427d2 <_ZN4Moto12UpdatePhysicEf+0xbb2>
  342d56:	4640      	mov	r0, r8
  342d58:	9904      	ldr	r1, [sp, #16]
  342d5a:	f73b ed6e 	blx	27e838 <_stack+0x1fe838>
  342d5e:	2800      	cmp	r0, #0
  342d60:	d000      	beq.n	342d64 <_ZN4Moto12UpdatePhysicEf+0x1144>
  342d62:	e2b3      	b.n	3432cc <_ZN4Moto12UpdatePhysicEf+0x16ac>
  342d64:	4926      	ldr	r1, [pc, #152]	(342e00 <_ZN4Moto12UpdatePhysicEf+0x11e0>)
  342d66:	1c38      	adds	r0, r7, #0
  342d68:	f73c ea10 	blx	27f18c <_stack+0x1ff18c>
  342d6c:	1c01      	adds	r1, r0, #0
  342d6e:	4640      	mov	r0, r8
  342d70:	f73b ed62 	blx	27e838 <_stack+0x1fe838>
  342d74:	2800      	cmp	r0, #0
  342d76:	d100      	bne.n	342d7a <_ZN4Moto12UpdatePhysicEf+0x115a>
  342d78:	e2c7      	b.n	34330a <_ZN4Moto12UpdatePhysicEf+0x16ea>
  342d7a:	23c0      	movs	r3, #192
  342d7c:	005b      	lsls	r3, r3, #1
  342d7e:	58eb      	ldr	r3, [r5, r3]
  342d80:	0798      	lsls	r0, r3, #30
  342d82:	d500      	bpl.n	342d86 <_ZN4Moto12UpdatePhysicEf+0x1166>
  342d84:	e2be      	b.n	343304 <_ZN4Moto12UpdatePhysicEf+0x16e4>
  342d86:	491d      	ldr	r1, [pc, #116]	(342dfc <_ZN4Moto12UpdatePhysicEf+0x11dc>)
  342d88:	910a      	str	r1, [sp, #40]
  342d8a:	e706      	b.n	342b9a <_ZN4Moto12UpdatePhysicEf+0xf7a>
  342d8c:	24a0      	movs	r4, #160
  342d8e:	00a4      	lsls	r4, r4, #2
  342d90:	5928      	ldr	r0, [r5, r4]
  342d92:	4b1c      	ldr	r3, [pc, #112]	(342e04 <_ZN4Moto12UpdatePhysicEf+0x11e4>)
  342d94:	58c3      	ldr	r3, [r0, r3]
  342d96:	2b00      	cmp	r3, #0
  342d98:	d001      	beq.n	342d9e <_ZN4Moto12UpdatePhysicEf+0x117e>
  342d9a:	f7fe ffe7 	bl	341d6c <_ZN4Moto12UpdatePhysicEf+0x14c>
  342d9e:	6801      	ldr	r1, [r0, #0]
  342da0:	2606      	movs	r6, #6
  342da2:	9600      	str	r6, [sp, #0]
  342da4:	22c4      	movs	r2, #196
  342da6:	267d      	movs	r6, #125
  342da8:	0052      	lsls	r2, r2, #1
  342daa:	9601      	str	r6, [sp, #4]
  342dac:	9302      	str	r3, [sp, #8]
  342dae:	588e      	ldr	r6, [r1, r2]
  342db0:	22fe      	movs	r2, #254
  342db2:	219c      	movs	r1, #156
  342db4:	0592      	lsls	r2, r2, #22
  342db6:	47b0      	blx	r6
  342db8:	5928      	ldr	r0, [r5, r4]
  342dba:	f7fe ffd7 	bl	341d6c <_ZN4Moto12UpdatePhysicEf+0x14c>
  342dbe:	238a      	movs	r3, #138
  342dc0:	00db      	lsls	r3, r3, #3
  342dc2:	2201      	movs	r2, #1
  342dc4:	54ea      	strb	r2, [r5, r3]
  342dc6:	23a0      	movs	r3, #160
  342dc8:	009b      	lsls	r3, r3, #2
  342dca:	58eb      	ldr	r3, [r5, r3]
  342dcc:	591e      	ldr	r6, [r3, r4]
  342dce:	f7fe ffe3 	bl	341d98 <_ZN4Moto12UpdatePhysicEf+0x178>
  342dd2:	21fe      	movs	r1, #254
  342dd4:	1c20      	adds	r0, r4, #0
  342dd6:	0589      	lsls	r1, r1, #22
  342dd8:	f73b ef02 	blx	27ebe0 <_stack+0x1febe0>
  342ddc:	2800      	cmp	r0, #0
  342dde:	d001      	beq.n	342de4 <_ZN4Moto12UpdatePhysicEf+0x11c4>
  342de0:	f7ff fa71 	bl	3422c6 <_ZN4Moto12UpdatePhysicEf+0x6a6>
  342de4:	24fe      	movs	r4, #254
  342de6:	05a4      	lsls	r4, r4, #22
  342de8:	f7ff fa6d 	bl	3422c6 <_ZN4Moto12UpdatePhysicEf+0x6a6>
  342dec:	482ae600 	.word	0x482ae600
  342df0:	447a0000 	.word	0x447a0000
  342df4:	3e99999a 	.word	0x3e99999a
  342df8:	3e19999a 	.word	0x3e19999a
  342dfc:	00002844 	.word	0x00002844
  342e00:	459c4000 	.word	0x459c4000
  342e04:	0000064c 	.word	0x0000064c
  342e08:	23c0      	movs	r3, #192
  342e0a:	005b      	lsls	r3, r3, #1
  342e0c:	58eb      	ldr	r3, [r5, r3]
  342e0e:	079f      	lsls	r7, r3, #30
  342e10:	d503      	bpl.n	342e1a <_ZN4Moto12UpdatePhysicEf+0x11fa>
  342e12:	6e6b      	ldr	r3, [r5, #100]
  342e14:	2b01      	cmp	r3, #1
  342e16:	d100      	bne.n	342e1a <_ZN4Moto12UpdatePhysicEf+0x11fa>
  342e18:	e6f6      	b.n	342c08 <_ZN4Moto12UpdatePhysicEf+0xfe8>
  342e1a:	2399      	movs	r3, #153
  342e1c:	009b      	lsls	r3, r3, #2
  342e1e:	58e8      	ldr	r0, [r5, r3]
  342e20:	2100      	movs	r1, #0
  342e22:	f73b ebae 	blx	27e580 <_stack+0x1fe580>
  342e26:	2800      	cmp	r0, #0
  342e28:	d100      	bne.n	342e2c <_ZN4Moto12UpdatePhysicEf+0x120c>
  342e2a:	e260      	b.n	3432ee <_ZN4Moto12UpdatePhysicEf+0x16ce>
  342e2c:	23c0      	movs	r3, #192
  342e2e:	005b      	lsls	r3, r3, #1
  342e30:	58eb      	ldr	r3, [r5, r3]
  342e32:	0798      	lsls	r0, r3, #30
  342e34:	d500      	bpl.n	342e38 <_ZN4Moto12UpdatePhysicEf+0x1218>
  342e36:	e256      	b.n	3432e6 <_ZN4Moto12UpdatePhysicEf+0x16c6>
  342e38:	6823      	ldr	r3, [r4, #0]
  342e3a:	6921      	ldr	r1, [r4, #16]
  342e3c:	1c20      	adds	r0, r4, #0
  342e3e:	68db      	ldr	r3, [r3, #12]
  342e40:	4798      	blx	r3
  342e42:	6823      	ldr	r3, [r4, #0]
  342e44:	2100      	movs	r1, #0
  342e46:	1c20      	adds	r0, r4, #0
  342e48:	6c9b      	ldr	r3, [r3, #72]
  342e4a:	4798      	blx	r3
  342e4c:	2388      	movs	r3, #136
  342e4e:	58ea      	ldr	r2, [r5, r3]
  342e50:	2100      	movs	r1, #0
  342e52:	7211      	strb	r1, [r2, #8]
  342e54:	58ee      	ldr	r6, [r5, r3]
  342e56:	6cf0      	ldr	r0, [r6, #76]
  342e58:	f0a6 fb4c 	bl	3e94f4 <_ZNK6glitch5scene10ISceneNode12getAnimatorsEv>
  342e5c:	6803      	ldr	r3, [r0, #0]
  342e5e:	6898      	ldr	r0, [r3, #8]
  342e60:	6803      	ldr	r3, [r0, #0]
  342e62:	6c5b      	ldr	r3, [r3, #68]
  342e64:	4798      	blx	r3
  342e66:	1e04      	subs	r4, r0, #0
  342e68:	d101      	bne.n	342e6e <_ZN4Moto12UpdatePhysicEf+0x124e>
  342e6a:	f7ff f896 	bl	341f9a <_ZN4Moto12UpdatePhysicEf+0x37a>
  342e6e:	2388      	movs	r3, #136
  342e70:	58ee      	ldr	r6, [r5, r3]
  342e72:	3648      	adds	r6, #72
  342e74:	7a33      	ldrb	r3, [r6, #8]
  342e76:	2b00      	cmp	r3, #0
  342e78:	d148      	bne.n	342f0c <_ZN4Moto12UpdatePhysicEf+0x12ec>
  342e7a:	2334      	movs	r3, #52
  342e7c:	5cf3      	ldrb	r3, [r6, r3]
  342e7e:	2b00      	cmp	r3, #0
  342e80:	d044      	beq.n	342f0c <_ZN4Moto12UpdatePhysicEf+0x12ec>
  342e82:	2399      	movs	r3, #153
  342e84:	009b      	lsls	r3, r3, #2
  342e86:	58e8      	ldr	r0, [r5, r3]
  342e88:	2100      	movs	r1, #0
  342e8a:	f73b eb7a 	blx	27e580 <_stack+0x1fe580>
  342e8e:	2800      	cmp	r0, #0
  342e90:	d127      	bne.n	342ee2 <_ZN4Moto12UpdatePhysicEf+0x12c2>
  342e92:	4658      	mov	r0, fp
  342e94:	2100      	movs	r1, #0
  342e96:	f73b eb74 	blx	27e580 <_stack+0x1fe580>
  342e9a:	2800      	cmp	r0, #0
  342e9c:	d021      	beq.n	342ee2 <_ZN4Moto12UpdatePhysicEf+0x12c2>
  342e9e:	6870      	ldr	r0, [r6, #4]
  342ea0:	2101      	movs	r1, #1
  342ea2:	6803      	ldr	r3, [r0, #0]
  342ea4:	6c9b      	ldr	r3, [r3, #72]
  342ea6:	4798      	blx	r3
  342ea8:	6923      	ldr	r3, [r4, #16]
  342eaa:	6960      	ldr	r0, [r4, #20]
  342eac:	6826      	ldr	r6, [r4, #0]
  342eae:	18c0      	adds	r0, r0, r3
  342eb0:	f73b ef6e 	blx	27ed90 <_stack+0x1fed90>
  342eb4:	21fc      	movs	r1, #252
  342eb6:	0589      	lsls	r1, r1, #22
  342eb8:	f73c e968 	blx	27f18c <_stack+0x1ff18c>
  342ebc:	f73b ed6a 	blx	27e994 <_stack+0x1fe994>
  342ec0:	68f3      	ldr	r3, [r6, #12]
  342ec2:	1c01      	adds	r1, r0, #0
  342ec4:	1c20      	adds	r0, r4, #0
  342ec6:	4798      	blx	r3
  342ec8:	6823      	ldr	r3, [r4, #0]
  342eca:	21fe      	movs	r1, #254
  342ecc:	0589      	lsls	r1, r1, #22
  342ece:	6c9b      	ldr	r3, [r3, #72]
  342ed0:	1c20      	adds	r0, r4, #0
  342ed2:	4798      	blx	r3
  342ed4:	2388      	movs	r3, #136
  342ed6:	58ea      	ldr	r2, [r5, r3]
  342ed8:	2101      	movs	r1, #1
  342eda:	2350      	movs	r3, #80
  342edc:	54d1      	strb	r1, [r2, r3]
  342ede:	f7ff f85c 	bl	341f9a <_ZN4Moto12UpdatePhysicEf+0x37a>
  342ee2:	238a      	movs	r3, #138
  342ee4:	00db      	lsls	r3, r3, #3
  342ee6:	5ceb      	ldrb	r3, [r5, r3]
  342ee8:	2b00      	cmp	r3, #0
  342eea:	d1d8      	bne.n	342e9e <_ZN4Moto12UpdatePhysicEf+0x127e>
  342eec:	23c0      	movs	r3, #192
  342eee:	005b      	lsls	r3, r3, #1
  342ef0:	58eb      	ldr	r3, [r5, r3]
  342ef2:	0799      	lsls	r1, r3, #30
  342ef4:	d501      	bpl.n	342efa <_ZN4Moto12UpdatePhysicEf+0x12da>
  342ef6:	f000 fd00 	bl	3438fa <_ZN4Moto12UpdatePhysicEf+0x1cda>
  342efa:	23f5      	movs	r3, #245
  342efc:	009b      	lsls	r3, r3, #2
  342efe:	58e8      	ldr	r0, [r5, r3]
  342f00:	23b4      	movs	r3, #180
  342f02:	58e9      	ldr	r1, [r5, r3]
  342f04:	f73b ed3a 	blx	27e97c <_stack+0x1fe97c>
  342f08:	2800      	cmp	r0, #0
  342f0a:	d1c8      	bne.n	342e9e <_ZN4Moto12UpdatePhysicEf+0x127e>
  342f0c:	2399      	movs	r3, #153
  342f0e:	009b      	lsls	r3, r3, #2
  342f10:	58e8      	ldr	r0, [r5, r3]
  342f12:	2100      	movs	r1, #0
  342f14:	f73b eb34 	blx	27e580 <_stack+0x1fe580>
  342f18:	2800      	cmp	r0, #0
  342f1a:	d01f      	beq.n	342f5c <_ZN4Moto12UpdatePhysicEf+0x133c>
  342f1c:	238a      	movs	r3, #138
  342f1e:	00db      	lsls	r3, r3, #3
  342f20:	5ceb      	ldrb	r3, [r5, r3]
  342f22:	2b00      	cmp	r3, #0
  342f24:	d11a      	bne.n	342f5c <_ZN4Moto12UpdatePhysicEf+0x133c>
  342f26:	23c0      	movs	r3, #192
  342f28:	005b      	lsls	r3, r3, #1
  342f2a:	58eb      	ldr	r3, [r5, r3]
  342f2c:	079a      	lsls	r2, r3, #30
  342f2e:	d412      	bmi.n	342f56 <_ZN4Moto12UpdatePhysicEf+0x1336>
  342f30:	6823      	ldr	r3, [r4, #0]
  342f32:	6921      	ldr	r1, [r4, #16]
  342f34:	1c20      	adds	r0, r4, #0
  342f36:	68db      	ldr	r3, [r3, #12]
  342f38:	4798      	blx	r3
  342f3a:	6823      	ldr	r3, [r4, #0]
  342f3c:	2100      	movs	r1, #0
  342f3e:	1c20      	adds	r0, r4, #0
  342f40:	6c9b      	ldr	r3, [r3, #72]
  342f42:	4798      	blx	r3
  342f44:	2388      	movs	r3, #136
  342f46:	58ea      	ldr	r2, [r5, r3]
  342f48:	2100      	movs	r1, #0
  342f4a:	2350      	movs	r3, #80
  342f4c:	54d1      	strb	r1, [r2, r3]
  342f4e:	f7ff f824 	bl	341f9a <_ZN4Moto12UpdatePhysicEf+0x37a>
  342f52:	59ae      	ldr	r6, [r5, r6]
  342f54:	e77f      	b.n	342e56 <_ZN4Moto12UpdatePhysicEf+0x1236>
  342f56:	6e6b      	ldr	r3, [r5, #100]
  342f58:	2b01      	cmp	r3, #1
  342f5a:	d1e9      	bne.n	342f30 <_ZN4Moto12UpdatePhysicEf+0x1310>
  342f5c:	23f5      	movs	r3, #245
  342f5e:	009b      	lsls	r3, r3, #2
  342f60:	58e8      	ldr	r0, [r5, r3]
  342f62:	23b4      	movs	r3, #180
  342f64:	58e9      	ldr	r1, [r5, r3]
  342f66:	f73b ee3c 	blx	27ebe0 <_stack+0x1febe0>
  342f6a:	2800      	cmp	r0, #0
  342f6c:	d101      	bne.n	342f72 <_ZN4Moto12UpdatePhysicEf+0x1352>
  342f6e:	f7ff f814 	bl	341f9a <_ZN4Moto12UpdatePhysicEf+0x37a>
  342f72:	238a      	movs	r3, #138
  342f74:	00db      	lsls	r3, r3, #3
  342f76:	5ceb      	ldrb	r3, [r5, r3]
  342f78:	2b00      	cmp	r3, #0
  342f7a:	d001      	beq.n	342f80 <_ZN4Moto12UpdatePhysicEf+0x1360>
  342f7c:	f7ff f80d 	bl	341f9a <_ZN4Moto12UpdatePhysicEf+0x37a>
  342f80:	e7d6      	b.n	342f30 <_ZN4Moto12UpdatePhysicEf+0x1310>
  342f82:	238a      	movs	r3, #138
  342f84:	00db      	lsls	r3, r3, #3
  342f86:	5ceb      	ldrb	r3, [r5, r3]
  342f88:	2b00      	cmp	r3, #0
  342f8a:	d001      	beq.n	342f90 <_ZN4Moto12UpdatePhysicEf+0x1370>
  342f8c:	f7ff fa4c 	bl	342428 <_ZN4Moto12UpdatePhysicEf+0x808>
  342f90:	2388      	movs	r3, #136
  342f92:	58ee      	ldr	r6, [r5, r3]
  342f94:	1c37      	adds	r7, r6, #0
  342f96:	3748      	adds	r7, #72
  342f98:	68f9      	ldr	r1, [r7, #12]
  342f9a:	68f0      	ldr	r0, [r6, #12]
  342f9c:	f73b ec82 	blx	27e8a4 <_stack+0x1fe8a4>
  342fa0:	6939      	ldr	r1, [r7, #16]
  342fa2:	4680      	mov	r8, r0
  342fa4:	6930      	ldr	r0, [r6, #16]
  342fa6:	f73b ec7e 	blx	27e8a4 <_stack+0x1fe8a4>
  342faa:	6979      	ldr	r1, [r7, #20]
  342fac:	4682      	mov	sl, r0
  342fae:	6970      	ldr	r0, [r6, #20]
  342fb0:	f73b ec78 	blx	27e8a4 <_stack+0x1fe8a4>
  342fb4:	4641      	mov	r1, r8
  342fb6:	1c06      	adds	r6, r0, #0
  342fb8:	4640      	mov	r0, r8
  342fba:	f73c e8e8 	blx	27f18c <_stack+0x1ff18c>
  342fbe:	4651      	mov	r1, sl
  342fc0:	1c07      	adds	r7, r0, #0
  342fc2:	4650      	mov	r0, sl
  342fc4:	f73c e8e2 	blx	27f18c <_stack+0x1ff18c>
  342fc8:	1c01      	adds	r1, r0, #0
  342fca:	1c38      	adds	r0, r7, #0
  342fcc:	f73c e806 	blx	27efdc <_stack+0x1fefdc>
  342fd0:	1c31      	adds	r1, r6, #0
  342fd2:	1c07      	adds	r7, r0, #0
  342fd4:	1c30      	adds	r0, r6, #0
  342fd6:	f73c e8da 	blx	27f18c <_stack+0x1ff18c>
  342fda:	1c01      	adds	r1, r0, #0
  342fdc:	1c38      	adds	r0, r7, #0
  342fde:	f73b effe 	blx	27efdc <_stack+0x1fefdc>
  342fe2:	1c01      	adds	r1, r0, #0
  342fe4:	1c38      	adds	r0, r7, #0
  342fe6:	f73c e866 	blx	27f0b4 <_stack+0x1ff0b4>
  342fea:	1c01      	adds	r1, r0, #0
  342fec:	20fe      	movs	r0, #254
  342fee:	0580      	lsls	r0, r0, #22
  342ff0:	f73b ec58 	blx	27e8a4 <_stack+0x1fe8a4>
  342ff4:	4bc6      	ldr	r3, [pc, #792]	(343310 <_ZN4Moto12UpdatePhysicEf+0x16f0>)
  342ff6:	2785      	movs	r7, #133
  342ff8:	2200      	movs	r2, #0
  342ffa:	50e8      	str	r0, [r5, r3]
  342ffc:	00ff      	lsls	r7, r7, #3
  342ffe:	238f      	movs	r3, #143
  343000:	51ea      	str	r2, [r5, r7]
  343002:	00db      	lsls	r3, r3, #3
  343004:	58e6      	ldr	r6, [r4, r3]
  343006:	239a      	movs	r3, #154
  343008:	005b      	lsls	r3, r3, #1
  34300a:	964a      	str	r6, [sp, #296]
  34300c:	58e9      	ldr	r1, [r5, r3]
  34300e:	239c      	movs	r3, #156
  343010:	005b      	lsls	r3, r3, #1
  343012:	58ec      	ldr	r4, [r5, r3]
  343014:	239e      	movs	r3, #158
  343016:	005b      	lsls	r3, r3, #1
  343018:	58eb      	ldr	r3, [r5, r3]
  34301a:	1c08      	adds	r0, r1, #0
  34301c:	4690      	mov	r8, r2
  34301e:	469a      	mov	sl, r3
  343020:	f73c e8b4 	blx	27f18c <_stack+0x1ff18c>
  343024:	1c21      	adds	r1, r4, #0
  343026:	4683      	mov	fp, r0
  343028:	1c20      	adds	r0, r4, #0
  34302a:	f73c e8b0 	blx	27f18c <_stack+0x1ff18c>
  34302e:	1c01      	adds	r1, r0, #0
  343030:	4658      	mov	r0, fp
  343032:	f73b efd4 	blx	27efdc <_stack+0x1fefdc>
  343036:	4651      	mov	r1, sl
  343038:	1c04      	adds	r4, r0, #0
  34303a:	4650      	mov	r0, sl
  34303c:	f73c e8a6 	blx	27f18c <_stack+0x1ff18c>
  343040:	1c01      	adds	r1, r0, #0
  343042:	1c20      	adds	r0, r4, #0
  343044:	f73b efca 	blx	27efdc <_stack+0x1fefdc>
  343048:	49b2      	ldr	r1, [pc, #712]	(343314 <_ZN4Moto12UpdatePhysicEf+0x16f4>)
  34304a:	f73b ebf6 	blx	27e838 <_stack+0x1fe838>
  34304e:	2800      	cmp	r0, #0
  343050:	d000      	beq.n	343054 <_ZN4Moto12UpdatePhysicEf+0x1434>
  343052:	e0b7      	b.n	3431c4 <_ZN4Moto12UpdatePhysicEf+0x15a4>
  343054:	682b      	ldr	r3, [r5, #0]
  343056:	ac25      	add	r4, sp, #148
  343058:	1c29      	adds	r1, r5, #0
  34305a:	6e9b      	ldr	r3, [r3, #104]
  34305c:	1c20      	adds	r0, r4, #0
  34305e:	2700      	movs	r7, #0
  343060:	4798      	blx	r3
  343062:	60a7      	str	r7, [r4, #8]
  343064:	1c20      	adds	r0, r4, #0
  343066:	f74c ff07 	bl	28fe78 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  34306a:	9e08      	ldr	r6, [sp, #32]
  34306c:	4baa      	ldr	r3, [pc, #680]	(343318 <_ZN4Moto12UpdatePhysicEf+0x16f8>)
  34306e:	58f3      	ldr	r3, [r6, r3]
  343070:	6818      	ldr	r0, [r3, #0]
  343072:	f73b ebd6 	blx	27e820 <_stack+0x1fe820>
  343076:	1c01      	adds	r1, r0, #0
  343078:	20fe      	movs	r0, #254
  34307a:	0580      	lsls	r0, r0, #22
  34307c:	f73c e81a 	blx	27f0b4 <_stack+0x1ff0b4>
  343080:	229a      	movs	r2, #154
  343082:	2394      	movs	r3, #148
  343084:	0052      	lsls	r2, r2, #1
  343086:	005b      	lsls	r3, r3, #1
  343088:	58e9      	ldr	r1, [r5, r3]
  34308a:	1c06      	adds	r6, r0, #0
  34308c:	58a8      	ldr	r0, [r5, r2]
  34308e:	f73b ec0a 	blx	27e8a4 <_stack+0x1fe8a4>
  343092:	49a2      	ldr	r1, [pc, #648]	(34331c <_ZN4Moto12UpdatePhysicEf+0x16fc>)
  343094:	f73c e87a 	blx	27f18c <_stack+0x1ff18c>
  343098:	1c31      	adds	r1, r6, #0
  34309a:	f73c e878 	blx	27f18c <_stack+0x1ff18c>
  34309e:	9925      	ldr	r1, [sp, #148]
  3430a0:	f73c e874 	blx	27f18c <_stack+0x1ff18c>
  3430a4:	229c      	movs	r2, #156
  3430a6:	2396      	movs	r3, #150
  3430a8:	0052      	lsls	r2, r2, #1
  3430aa:	005b      	lsls	r3, r3, #1
  3430ac:	58e9      	ldr	r1, [r5, r3]
  3430ae:	4680      	mov	r8, r0
  3430b0:	58a8      	ldr	r0, [r5, r2]
  3430b2:	f73b ebf8 	blx	27e8a4 <_stack+0x1fe8a4>
  3430b6:	4999      	ldr	r1, [pc, #612]	(34331c <_ZN4Moto12UpdatePhysicEf+0x16fc>)
  3430b8:	f73c e868 	blx	27f18c <_stack+0x1ff18c>
  3430bc:	1c31      	adds	r1, r6, #0
  3430be:	f73c e866 	blx	27f18c <_stack+0x1ff18c>
  3430c2:	6861      	ldr	r1, [r4, #4]
  3430c4:	f73c e862 	blx	27f18c <_stack+0x1ff18c>
  3430c8:	1c01      	adds	r1, r0, #0
  3430ca:	4640      	mov	r0, r8
  3430cc:	f73b ef86 	blx	27efdc <_stack+0x1fefdc>
  3430d0:	229e      	movs	r2, #158
  3430d2:	2398      	movs	r3, #152
  3430d4:	0052      	lsls	r2, r2, #1
  3430d6:	005b      	lsls	r3, r3, #1
  3430d8:	58e9      	ldr	r1, [r5, r3]
  3430da:	4680      	mov	r8, r0
  3430dc:	58a8      	ldr	r0, [r5, r2]
  3430de:	f73b ebe2 	blx	27e8a4 <_stack+0x1fe8a4>
  3430e2:	498e      	ldr	r1, [pc, #568]	(34331c <_ZN4Moto12UpdatePhysicEf+0x16fc>)
  3430e4:	f73c e852 	blx	27f18c <_stack+0x1ff18c>
  3430e8:	1c31      	adds	r1, r6, #0
  3430ea:	f73c e850 	blx	27f18c <_stack+0x1ff18c>
  3430ee:	68a1      	ldr	r1, [r4, #8]
  3430f0:	f73c e84c 	blx	27f18c <_stack+0x1ff18c>
  3430f4:	1c01      	adds	r1, r0, #0
  3430f6:	4640      	mov	r0, r8
  3430f8:	f73b ef70 	blx	27efdc <_stack+0x1fefdc>
  3430fc:	2685      	movs	r6, #133
  3430fe:	4985      	ldr	r1, [pc, #532]	(343314 <_ZN4Moto12UpdatePhysicEf+0x16f4>)
  343100:	4680      	mov	r8, r0
  343102:	00f6      	lsls	r6, r6, #3
  343104:	f73c e842 	blx	27f18c <_stack+0x1ff18c>
  343108:	4985      	ldr	r1, [pc, #532]	(343320 <_ZN4Moto12UpdatePhysicEf+0x1700>)
  34310a:	f73c e840 	blx	27f18c <_stack+0x1ff18c>
  34310e:	59a9      	ldr	r1, [r5, r6]
  343110:	f73b ef64 	blx	27efdc <_stack+0x1fefdc>
  343114:	1c39      	adds	r1, r7, #0
  343116:	4682      	mov	sl, r0
  343118:	51a8      	str	r0, [r5, r6]
  34311a:	4640      	mov	r0, r8
  34311c:	f73b ed60 	blx	27ebe0 <_stack+0x1febe0>
  343120:	2800      	cmp	r0, #0
  343122:	d05e      	beq.n	3431e2 <_ZN4Moto12UpdatePhysicEf+0x15c2>
  343124:	9e4a      	ldr	r6, [sp, #296]
  343126:	2080      	movs	r0, #128
  343128:	0600      	lsls	r0, r0, #24
  34312a:	21fe      	movs	r1, #254
  34312c:	0589      	lsls	r1, r1, #22
  34312e:	1836      	adds	r6, r6, r0
  343130:	9147      	str	r1, [sp, #284]
  343132:	468b      	mov	fp, r1
  343134:	1c30      	adds	r0, r6, #0
  343136:	1c39      	adds	r1, r7, #0
  343138:	9649      	str	r6, [sp, #292]
  34313a:	9748      	str	r7, [sp, #288]
  34313c:	f73b ed50 	blx	27ebe0 <_stack+0x1febe0>
  343140:	ab48      	add	r3, sp, #288
  343142:	2800      	cmp	r0, #0
  343144:	d107      	bne.n	343156 <_ZN4Moto12UpdatePhysicEf+0x1536>
  343146:	1c30      	adds	r0, r6, #0
  343148:	4659      	mov	r1, fp
  34314a:	f73b ed4a 	blx	27ebe0 <_stack+0x1febe0>
  34314e:	ab49      	add	r3, sp, #292
  343150:	2800      	cmp	r0, #0
  343152:	d100      	bne.n	343156 <_ZN4Moto12UpdatePhysicEf+0x1536>
  343154:	ab47      	add	r3, sp, #284
  343156:	6819      	ldr	r1, [r3, #0]
  343158:	4640      	mov	r0, r8
  34315a:	f73c e818 	blx	27f18c <_stack+0x1ff18c>
  34315e:	4971      	ldr	r1, [pc, #452]	(343324 <_ZN4Moto12UpdatePhysicEf+0x1704>)
  343160:	f73c e814 	blx	27f18c <_stack+0x1ff18c>
  343164:	4651      	mov	r1, sl
  343166:	f73b ef3a 	blx	27efdc <_stack+0x1fefdc>
  34316a:	2685      	movs	r6, #133
  34316c:	00f6      	lsls	r6, r6, #3
  34316e:	239a      	movs	r3, #154
  343170:	51a8      	str	r0, [r5, r6]
  343172:	005b      	lsls	r3, r3, #1
  343174:	9925      	ldr	r1, [sp, #148]
  343176:	1c07      	adds	r7, r0, #0
  343178:	58e8      	ldr	r0, [r5, r3]
  34317a:	f73c e808 	blx	27f18c <_stack+0x1ff18c>
  34317e:	239c      	movs	r3, #156
  343180:	005b      	lsls	r3, r3, #1
  343182:	4680      	mov	r8, r0
  343184:	6861      	ldr	r1, [r4, #4]
  343186:	58e8      	ldr	r0, [r5, r3]
  343188:	f73c e800 	blx	27f18c <_stack+0x1ff18c>
  34318c:	1c01      	adds	r1, r0, #0
  34318e:	4640      	mov	r0, r8
  343190:	f73b ef24 	blx	27efdc <_stack+0x1fefdc>
  343194:	239e      	movs	r3, #158
  343196:	005b      	lsls	r3, r3, #1
  343198:	68a1      	ldr	r1, [r4, #8]
  34319a:	4680      	mov	r8, r0
  34319c:	58e8      	ldr	r0, [r5, r3]
  34319e:	f73b eff6 	blx	27f18c <_stack+0x1ff18c>
  3431a2:	1c01      	adds	r1, r0, #0
  3431a4:	4640      	mov	r0, r8
  3431a6:	f73b ef1a 	blx	27efdc <_stack+0x1fefdc>
  3431aa:	994a      	ldr	r1, [sp, #296]
  3431ac:	f73b efee 	blx	27f18c <_stack+0x1ff18c>
  3431b0:	495d      	ldr	r1, [pc, #372]	(343328 <_ZN4Moto12UpdatePhysicEf+0x1708>)
  3431b2:	f73b efec 	blx	27f18c <_stack+0x1ff18c>
  3431b6:	1c01      	adds	r1, r0, #0
  3431b8:	1c38      	adds	r0, r7, #0
  3431ba:	f73b ef10 	blx	27efdc <_stack+0x1fefdc>
  3431be:	51a8      	str	r0, [r5, r6]
  3431c0:	f7ff f932 	bl	342428 <_ZN4Moto12UpdatePhysicEf+0x808>
  3431c4:	4c59      	ldr	r4, [pc, #356]	(34332c <_ZN4Moto12UpdatePhysicEf+0x170c>)
  3431c6:	1c30      	adds	r0, r6, #0
  3431c8:	5929      	ldr	r1, [r5, r4]
  3431ca:	f73b eb6c 	blx	27e8a4 <_stack+0x1fe8a4>
  3431ce:	4958      	ldr	r1, [pc, #352]	(343330 <_ZN4Moto12UpdatePhysicEf+0x1710>)
  3431d0:	512e      	str	r6, [r5, r4]
  3431d2:	f73b efdc 	blx	27f18c <_stack+0x1ff18c>
  3431d6:	1c01      	adds	r1, r0, #0
  3431d8:	4640      	mov	r0, r8
  3431da:	f73b ef00 	blx	27efdc <_stack+0x1fefdc>
  3431de:	51e8      	str	r0, [r5, r7]
  3431e0:	e738      	b.n	343054 <_ZN4Moto12UpdatePhysicEf+0x1434>
  3431e2:	9e4a      	ldr	r6, [sp, #296]
  3431e4:	22fe      	movs	r2, #254
  3431e6:	0592      	lsls	r2, r2, #22
  3431e8:	1c30      	adds	r0, r6, #0
  3431ea:	1c39      	adds	r1, r7, #0
  3431ec:	9746      	str	r7, [sp, #280]
  3431ee:	4693      	mov	fp, r2
  3431f0:	9245      	str	r2, [sp, #276]
  3431f2:	f73b ecf6 	blx	27ebe0 <_stack+0x1febe0>
  3431f6:	ab46      	add	r3, sp, #280
  3431f8:	2800      	cmp	r0, #0
  3431fa:	d1ac      	bne.n	343156 <_ZN4Moto12UpdatePhysicEf+0x1536>
  3431fc:	1c30      	adds	r0, r6, #0
  3431fe:	4659      	mov	r1, fp
  343200:	f73b ecee 	blx	27ebe0 <_stack+0x1febe0>
  343204:	ab4a      	add	r3, sp, #296
  343206:	2800      	cmp	r0, #0
  343208:	d1a5      	bne.n	343156 <_ZN4Moto12UpdatePhysicEf+0x1536>
  34320a:	ab45      	add	r3, sp, #276
  34320c:	e7a3      	b.n	343156 <_ZN4Moto12UpdatePhysicEf+0x1536>
  34320e:	22c6      	movs	r2, #198
  343210:	2300      	movs	r3, #0
  343212:	0052      	lsls	r2, r2, #1
  343214:	50ab      	str	r3, [r5, r2]
  343216:	22bc      	movs	r2, #188
  343218:	0052      	lsls	r2, r2, #1
  34321a:	50ab      	str	r3, [r5, r2]
  34321c:	22c8      	movs	r2, #200
  34321e:	0052      	lsls	r2, r2, #1
  343220:	50ab      	str	r3, [r5, r2]
  343222:	22be      	movs	r2, #190
  343224:	0052      	lsls	r2, r2, #1
  343226:	50ab      	str	r3, [r5, r2]
  343228:	f7ff fb70 	bl	34290c <_ZN4Moto12UpdatePhysicEf+0xcec>
  34322c:	682a      	ldr	r2, [r5, #0]
  34322e:	23a4      	movs	r3, #164
  343230:	1c28      	adds	r0, r5, #0
  343232:	58d3      	ldr	r3, [r2, r3]
  343234:	4798      	blx	r3
  343236:	4b3f      	ldr	r3, [pc, #252]	(343334 <_ZN4Moto12UpdatePhysicEf+0x1714>)
  343238:	2200      	movs	r2, #0
  34323a:	54ea      	strb	r2, [r5, r3]
  34323c:	f7ff f806 	bl	34224c <_ZN4Moto12UpdatePhysicEf+0x62c>
  343240:	1c28      	adds	r0, r5, #0
  343242:	f003 f99b 	bl	34657c <_ZNK7Vehicle13hasAWheelDownEv>
  343246:	2800      	cmp	r0, #0
  343248:	d178      	bne.n	34333c <_ZN4Moto12UpdatePhysicEf+0x171c>
  34324a:	5d2b      	ldrb	r3, [r5, r4]
  34324c:	4033      	ands	r3, r6
  34324e:	f7fe ff93 	bl	342178 <_ZN4Moto12UpdatePhysicEf+0x558>
  343252:	21fe      	movs	r1, #254
  343254:	1c30      	adds	r0, r6, #0
  343256:	0589      	lsls	r1, r1, #22
  343258:	f73b e992 	blx	27e580 <_stack+0x1fe580>
  34325c:	2800      	cmp	r0, #0
  34325e:	d100      	bne.n	343262 <_ZN4Moto12UpdatePhysicEf+0x1642>
  343260:	e1aa      	b.n	3435b8 <_ZN4Moto12UpdatePhysicEf+0x1998>
  343262:	20fe      	movs	r0, #254
  343264:	0580      	lsls	r0, r0, #22
  343266:	f7ff f88f 	bl	342388 <_ZN4Moto12UpdatePhysicEf+0x768>
  34326a:	27a0      	movs	r7, #160
  34326c:	00bf      	lsls	r7, r7, #2
  34326e:	59ee      	ldr	r6, [r5, r7]
  343270:	23c4      	movs	r3, #196
  343272:	005b      	lsls	r3, r3, #1
  343274:	6832      	ldr	r2, [r6, #0]
  343276:	1c28      	adds	r0, r5, #0
  343278:	58d3      	ldr	r3, [r2, r3]
  34327a:	4698      	mov	r8, r3
  34327c:	f7fe f972 	bl	341564 <_ZNK4Moto19getBurnoutAnimationEv>
  343280:	2306      	movs	r3, #6
  343282:	9300      	str	r3, [sp, #0]
  343284:	22fe      	movs	r2, #254
  343286:	237d      	movs	r3, #125
  343288:	1c01      	adds	r1, r0, #0
  34328a:	9301      	str	r3, [sp, #4]
  34328c:	9402      	str	r4, [sp, #8]
  34328e:	1c30      	adds	r0, r6, #0
  343290:	0592      	lsls	r2, r2, #22
  343292:	2300      	movs	r3, #0
  343294:	47c0      	blx	r8
  343296:	59e8      	ldr	r0, [r5, r7]
  343298:	f7fe fd68 	bl	341d6c <_ZN4Moto12UpdatePhysicEf+0x14c>
  34329c:	2399      	movs	r3, #153
  34329e:	009b      	lsls	r3, r3, #2
  3432a0:	2200      	movs	r2, #0
  3432a2:	50ea      	str	r2, [r5, r3]
  3432a4:	23a0      	movs	r3, #160
  3432a6:	009b      	lsls	r3, r3, #2
  3432a8:	58ea      	ldr	r2, [r5, r3]
  3432aa:	9e08      	ldr	r6, [sp, #32]
  3432ac:	4b22      	ldr	r3, [pc, #136]	(343338 <_ZN4Moto12UpdatePhysicEf+0x1718>)
  3432ae:	930a      	str	r3, [sp, #40]
  3432b0:	58f3      	ldr	r3, [r6, r3]
  3432b2:	6818      	ldr	r0, [r3, #0]
  3432b4:	1c01      	adds	r1, r0, #0
  3432b6:	1e4c      	subs	r4, r1, #1
  3432b8:	41a1      	sbcs	r1, r4
  3432ba:	1d03      	adds	r3, r0, #4
  3432bc:	4249      	negs	r1, r1
  3432be:	400b      	ands	r3, r1
  3432c0:	4293      	cmp	r3, r2
  3432c2:	d000      	beq.n	3432c6 <_ZN4Moto12UpdatePhysicEf+0x16a6>
  3432c4:	e469      	b.n	342b9a <_ZN4Moto12UpdatePhysicEf+0xf7a>
  3432c6:	f7e4 ff4d 	bl	328164 <_ZN6Player13driftFinishedEv>
  3432ca:	e466      	b.n	342b9a <_ZN4Moto12UpdatePhysicEf+0xf7a>
  3432cc:	23c0      	movs	r3, #192
  3432ce:	005b      	lsls	r3, r3, #1
  3432d0:	58eb      	ldr	r3, [r5, r3]
  3432d2:	079a      	lsls	r2, r3, #30
  3432d4:	d416      	bmi.n	343304 <_ZN4Moto12UpdatePhysicEf+0x16e4>
  3432d6:	22fa      	movs	r2, #250
  3432d8:	0592      	lsls	r2, r2, #22
  3432da:	2399      	movs	r3, #153
  3432dc:	009b      	lsls	r3, r3, #2
  3432de:	50ea      	str	r2, [r5, r3]
  3432e0:	4b15      	ldr	r3, [pc, #84]	(343338 <_ZN4Moto12UpdatePhysicEf+0x1718>)
  3432e2:	930a      	str	r3, [sp, #40]
  3432e4:	e459      	b.n	342b9a <_ZN4Moto12UpdatePhysicEf+0xf7a>
  3432e6:	6e6b      	ldr	r3, [r5, #100]
  3432e8:	2b01      	cmp	r3, #1
  3432ea:	d000      	beq.n	3432ee <_ZN4Moto12UpdatePhysicEf+0x16ce>
  3432ec:	e5a4      	b.n	342e38 <_ZN4Moto12UpdatePhysicEf+0x1218>
  3432ee:	23f5      	movs	r3, #245
  3432f0:	009b      	lsls	r3, r3, #2
  3432f2:	58e8      	ldr	r0, [r5, r3]
  3432f4:	23b4      	movs	r3, #180
  3432f6:	58e9      	ldr	r1, [r5, r3]
  3432f8:	f73b ec72 	blx	27ebe0 <_stack+0x1febe0>
  3432fc:	2800      	cmp	r0, #0
  3432fe:	d100      	bne.n	343302 <_ZN4Moto12UpdatePhysicEf+0x16e2>
  343300:	e5a9      	b.n	342e56 <_ZN4Moto12UpdatePhysicEf+0x1236>
  343302:	e599      	b.n	342e38 <_ZN4Moto12UpdatePhysicEf+0x1218>
  343304:	22fe      	movs	r2, #254
  343306:	0592      	lsls	r2, r2, #22
  343308:	e7e7      	b.n	3432da <_ZN4Moto12UpdatePhysicEf+0x16ba>
  34330a:	4f0b      	ldr	r7, [pc, #44]	(343338 <_ZN4Moto12UpdatePhysicEf+0x1718>)
  34330c:	970a      	str	r7, [sp, #40]
  34330e:	e444      	b.n	342b9a <_ZN4Moto12UpdatePhysicEf+0xf7a>
  343310:	0000042c 	.word	0x0000042c
  343314:	3dcccccd 	.word	0x3dcccccd
  343318:	000031f8 	.word	0x000031f8
  34331c:	447a0000 	.word	0x447a0000
  343320:	42f00000 	.word	0x42f00000
  343324:	43340000 	.word	0x43340000
  343328:	425c0000 	.word	0x425c0000
  34332c:	00000444 	.word	0x00000444
  343330:	47435000 	.word	0x47435000
  343334:	00000225 	.word	0x00000225
  343338:	00002844 	.word	0x00002844
  34333c:	23e7      	movs	r3, #231
  34333e:	009b      	lsls	r3, r3, #2
  343340:	58ef      	ldr	r7, [r5, r3]
  343342:	23e6      	movs	r3, #230
  343344:	009b      	lsls	r3, r3, #2
  343346:	58eb      	ldr	r3, [r5, r3]
  343348:	ac37      	add	r4, sp, #220
  34334a:	1c20      	adds	r0, r4, #0
  34334c:	4698      	mov	r8, r3
  34334e:	682b      	ldr	r3, [r5, #0]
  343350:	1c29      	adds	r1, r5, #0
  343352:	6e9b      	ldr	r3, [r3, #104]
  343354:	4798      	blx	r3
  343356:	239a      	movs	r3, #154
  343358:	005b      	lsls	r3, r3, #1
  34335a:	58e8      	ldr	r0, [r5, r3]
  34335c:	9937      	ldr	r1, [sp, #220]
  34335e:	f73b ef16 	blx	27f18c <_stack+0x1ff18c>
  343362:	239c      	movs	r3, #156
  343364:	005b      	lsls	r3, r3, #1
  343366:	1c06      	adds	r6, r0, #0
  343368:	6861      	ldr	r1, [r4, #4]
  34336a:	58e8      	ldr	r0, [r5, r3]
  34336c:	f73b ef0e 	blx	27f18c <_stack+0x1ff18c>
  343370:	1c01      	adds	r1, r0, #0
  343372:	1c30      	adds	r0, r6, #0
  343374:	f73b ee32 	blx	27efdc <_stack+0x1fefdc>
  343378:	239e      	movs	r3, #158
  34337a:	005b      	lsls	r3, r3, #1
  34337c:	1c06      	adds	r6, r0, #0
  34337e:	68a1      	ldr	r1, [r4, #8]
  343380:	58e8      	ldr	r0, [r5, r3]
  343382:	f73b ef04 	blx	27f18c <_stack+0x1ff18c>
  343386:	1c01      	adds	r1, r0, #0
  343388:	1c30      	adds	r0, r6, #0
  34338a:	f73b ee28 	blx	27efdc <_stack+0x1fefdc>
  34338e:	2100      	movs	r1, #0
  343390:	f73b ec26 	blx	27ebe0 <_stack+0x1febe0>
  343394:	2800      	cmp	r0, #0
  343396:	d100      	bne.n	34339a <_ZN4Moto12UpdatePhysicEf+0x177a>
  343398:	e114      	b.n	3435c4 <_ZN4Moto12UpdatePhysicEf+0x19a4>
  34339a:	238b      	movs	r3, #139
  34339c:	00db      	lsls	r3, r3, #3
  34339e:	5ceb      	ldrb	r3, [r5, r3]
  3433a0:	2b00      	cmp	r3, #0
  3433a2:	d000      	beq.n	3433a6 <_ZN4Moto12UpdatePhysicEf+0x1786>
  3433a4:	e10e      	b.n	3435c4 <_ZN4Moto12UpdatePhysicEf+0x19a4>
  3433a6:	4bdc      	ldr	r3, [pc, #880]	(343718 <_ZN4Moto12UpdatePhysicEf+0x1af8>)
  3433a8:	58e8      	ldr	r0, [r5, r3]
  3433aa:	f73b ea3a 	blx	27e820 <_stack+0x1fe820>
  3433ae:	900f      	str	r0, [sp, #60]
  3433b0:	2388      	movs	r3, #136
  3433b2:	58ec      	ldr	r4, [r5, r3]
  3433b4:	49d9      	ldr	r1, [pc, #868]	(34371c <_ZN4Moto12UpdatePhysicEf+0x1afc>)
  3433b6:	1c26      	adds	r6, r4, #0
  3433b8:	3648      	adds	r6, #72
  3433ba:	68f0      	ldr	r0, [r6, #12]
  3433bc:	f73b ee7a 	blx	27f0b4 <_stack+0x1ff0b4>
  3433c0:	9011      	str	r0, [sp, #68]
  3433c2:	6930      	ldr	r0, [r6, #16]
  3433c4:	49d5      	ldr	r1, [pc, #852]	(34371c <_ZN4Moto12UpdatePhysicEf+0x1afc>)
  3433c6:	f73b ee76 	blx	27f0b4 <_stack+0x1ff0b4>
  3433ca:	9010      	str	r0, [sp, #64]
  3433cc:	68e7      	ldr	r7, [r4, #12]
  3433ce:	2300      	movs	r3, #0
  3433d0:	9713      	str	r7, [sp, #76]
  3433d2:	6924      	ldr	r4, [r4, #16]
  3433d4:	9412      	str	r4, [sp, #72]
  3433d6:	2492      	movs	r4, #146
  3433d8:	0064      	lsls	r4, r4, #1
  3433da:	552b      	strb	r3, [r5, r4]
  3433dc:	69ab      	ldr	r3, [r5, #24]
  3433de:	9808      	ldr	r0, [sp, #32]
  3433e0:	6b1b      	ldr	r3, [r3, #48]
  3433e2:	881a      	ldrh	r2, [r3, #0]
  3433e4:	4bce      	ldr	r3, [pc, #824]	(343720 <_ZN4Moto12UpdatePhysicEf+0x1b00>)
  3433e6:	58c3      	ldr	r3, [r0, r3]
  3433e8:	681b      	ldr	r3, [r3, #0]
  3433ea:	429a      	cmp	r2, r3
  3433ec:	d100      	bne.n	3433f0 <_ZN4Moto12UpdatePhysicEf+0x17d0>
  3433ee:	e365      	b.n	343abc <_ZN4Moto12UpdatePhysicEf+0x1e9c>
  3433f0:	238a      	movs	r3, #138
  3433f2:	00db      	lsls	r3, r3, #3
  3433f4:	5ceb      	ldrb	r3, [r5, r3]
  3433f6:	2b00      	cmp	r3, #0
  3433f8:	d100      	bne.n	3433fc <_ZN4Moto12UpdatePhysicEf+0x17dc>
  3433fa:	e1a7      	b.n	34374c <_ZN4Moto12UpdatePhysicEf+0x1b2c>
  3433fc:	2394      	movs	r3, #148
  3433fe:	009b      	lsls	r3, r3, #2
  343400:	58eb      	ldr	r3, [r5, r3]
  343402:	ac25      	add	r4, sp, #148
  343404:	699a      	ldr	r2, [r3, #24]
  343406:	695b      	ldr	r3, [r3, #20]
  343408:	6062      	str	r2, [r4, #4]
  34340a:	9325      	str	r3, [sp, #148]
  34340c:	23ba      	movs	r3, #186
  34340e:	005b      	lsls	r3, r3, #1
  343410:	5ceb      	ldrb	r3, [r5, r3]
  343412:	2b00      	cmp	r3, #0
  343414:	d000      	beq.n	343418 <_ZN4Moto12UpdatePhysicEf+0x17f8>
  343416:	e311      	b.n	343a3c <_ZN4Moto12UpdatePhysicEf+0x1e1c>
  343418:	48c2      	ldr	r0, [pc, #776]	(343724 <_ZN4Moto12UpdatePhysicEf+0x1b04>)
  34341a:	23bc      	movs	r3, #188
  34341c:	005b      	lsls	r3, r3, #1
  34341e:	58e9      	ldr	r1, [r5, r3]
  343420:	f73b eeb4 	blx	27f18c <_stack+0x1ff18c>
  343424:	f73b ec5a 	blx	27ecdc <_stack+0x1fecdc>
  343428:	2600      	movs	r6, #0
  34342a:	1c0b      	adds	r3, r1, #0
  34342c:	a943      	add	r1, sp, #268
  34342e:	1c02      	adds	r2, r0, #0
  343430:	604e      	str	r6, [r1, #4]
  343432:	1c20      	adds	r0, r4, #0
  343434:	9643      	str	r6, [sp, #268]
  343436:	9100      	str	r1, [sp, #0]
  343438:	f778 face 	bl	2bb9d8 <_ZN6glitch4core8vector2dIfE8rotateByEdRKS2_>
  34343c:	6864      	ldr	r4, [r4, #4]
  34343e:	4bba      	ldr	r3, [pc, #744]	(343728 <_ZN4Moto12UpdatePhysicEf+0x1b08>)
  343440:	9f25      	ldr	r7, [sp, #148]
  343442:	9404      	str	r4, [sp, #16]
  343444:	5ceb      	ldrb	r3, [r5, r3]
  343446:	46b0      	mov	r8, r6
  343448:	46bb      	mov	fp, r7
  34344a:	2b00      	cmp	r3, #0
  34344c:	d100      	bne.n	343450 <_ZN4Moto12UpdatePhysicEf+0x1830>
  34344e:	e2f2      	b.n	343a36 <_ZN4Moto12UpdatePhysicEf+0x1e16>
  343450:	23f5      	movs	r3, #245
  343452:	009b      	lsls	r3, r3, #2
  343454:	21fc      	movs	r1, #252
  343456:	58e8      	ldr	r0, [r5, r3]
  343458:	0589      	lsls	r1, r1, #22
  34345a:	f73b e9ee 	blx	27e838 <_stack+0x1fe838>
  34345e:	2800      	cmp	r0, #0
  343460:	d100      	bne.n	343464 <_ZN4Moto12UpdatePhysicEf+0x1844>
  343462:	e2e8      	b.n	343a36 <_ZN4Moto12UpdatePhysicEf+0x1e16>
  343464:	2394      	movs	r3, #148
  343466:	009b      	lsls	r3, r3, #2
  343468:	58ec      	ldr	r4, [r5, r3]
  34346a:	2388      	movs	r3, #136
  34346c:	58ee      	ldr	r6, [r5, r3]
  34346e:	49ab      	ldr	r1, [pc, #684]	(34371c <_ZN4Moto12UpdatePhysicEf+0x1afc>)
  343470:	3648      	adds	r6, #72
  343472:	68f0      	ldr	r0, [r6, #12]
  343474:	f73b ee1e 	blx	27f0b4 <_stack+0x1ff0b4>
  343478:	49a8      	ldr	r1, [pc, #672]	(34371c <_ZN4Moto12UpdatePhysicEf+0x1afc>)
  34347a:	1c07      	adds	r7, r0, #0
  34347c:	6930      	ldr	r0, [r6, #16]
  34347e:	f73b ee1a 	blx	27f0b4 <_stack+0x1ff0b4>
  343482:	1c06      	adds	r6, r0, #0
  343484:	6ca0      	ldr	r0, [r4, #72]
  343486:	6ae1      	ldr	r1, [r4, #44]
  343488:	4682      	mov	sl, r0
  34348a:	1c38      	adds	r0, r7, #0
  34348c:	f73b ea0a 	blx	27e8a4 <_stack+0x1fe8a4>
  343490:	6b21      	ldr	r1, [r4, #48]
  343492:	1c07      	adds	r7, r0, #0
  343494:	1c30      	adds	r0, r6, #0
  343496:	f73b ea06 	blx	27e8a4 <_stack+0x1fe8a4>
  34349a:	2280      	movs	r2, #128
  34349c:	0612      	lsls	r2, r2, #24
  34349e:	1c11      	adds	r1, r2, #0
  3434a0:	4451      	add	r1, sl
  3434a2:	f73b ee74 	blx	27f18c <_stack+0x1ff18c>
  3434a6:	1c39      	adds	r1, r7, #0
  3434a8:	1c06      	adds	r6, r0, #0
  3434aa:	4650      	mov	r0, sl
  3434ac:	f73b ee6e 	blx	27f18c <_stack+0x1ff18c>
  3434b0:	6c21      	ldr	r1, [r4, #64]
  3434b2:	1c07      	adds	r7, r0, #0
  3434b4:	1c30      	adds	r0, r6, #0
  3434b6:	f73b ed92 	blx	27efdc <_stack+0x1fefdc>
  3434ba:	6c61      	ldr	r1, [r4, #68]
  3434bc:	1c06      	adds	r6, r0, #0
  3434be:	1c38      	adds	r0, r7, #0
  3434c0:	f73b ed8c 	blx	27efdc <_stack+0x1fefdc>
  3434c4:	1c31      	adds	r1, r6, #0
  3434c6:	1c07      	adds	r7, r0, #0
  3434c8:	1c30      	adds	r0, r6, #0
  3434ca:	f73b ee60 	blx	27f18c <_stack+0x1ff18c>
  3434ce:	1c39      	adds	r1, r7, #0
  3434d0:	1c04      	adds	r4, r0, #0
  3434d2:	1c38      	adds	r0, r7, #0
  3434d4:	f73b ee5a 	blx	27f18c <_stack+0x1ff18c>
  3434d8:	1c01      	adds	r1, r0, #0
  3434da:	1c20      	adds	r0, r4, #0
  3434dc:	f73b ed7e 	blx	27efdc <_stack+0x1fefdc>
  3434e0:	f73b e8ea 	blx	27e6b8 <_stack+0x1fe6b8>
  3434e4:	4641      	mov	r1, r8
  3434e6:	1c04      	adds	r4, r0, #0
  3434e8:	f73b e84a 	blx	27e580 <_stack+0x1fe580>
  3434ec:	2800      	cmp	r0, #0
  3434ee:	d10e      	bne.n	34350e <_ZN4Moto12UpdatePhysicEf+0x18ee>
  3434f0:	1c21      	adds	r1, r4, #0
  3434f2:	488e      	ldr	r0, [pc, #568]	(34372c <_ZN4Moto12UpdatePhysicEf+0x1b0c>)
  3434f4:	f73b edde 	blx	27f0b4 <_stack+0x1ff0b4>
  3434f8:	1c04      	adds	r4, r0, #0
  3434fa:	1c21      	adds	r1, r4, #0
  3434fc:	1c30      	adds	r0, r6, #0
  3434fe:	f73b ee46 	blx	27f18c <_stack+0x1ff18c>
  343502:	1c21      	adds	r1, r4, #0
  343504:	1c06      	adds	r6, r0, #0
  343506:	1c38      	adds	r0, r7, #0
  343508:	f73b ee40 	blx	27f18c <_stack+0x1ff18c>
  34350c:	1c07      	adds	r7, r0, #0
  34350e:	4988      	ldr	r1, [pc, #544]	(343730 <_ZN4Moto12UpdatePhysicEf+0x1b10>)
  343510:	4648      	mov	r0, r9
  343512:	f73b ee3c 	blx	27f18c <_stack+0x1ff18c>
  343516:	1c04      	adds	r4, r0, #0
  343518:	1c21      	adds	r1, r4, #0
  34351a:	4658      	mov	r0, fp
  34351c:	f73b ee36 	blx	27f18c <_stack+0x1ff18c>
  343520:	1c21      	adds	r1, r4, #0
  343522:	4680      	mov	r8, r0
  343524:	9804      	ldr	r0, [sp, #16]
  343526:	f73b ee32 	blx	27f18c <_stack+0x1ff18c>
  34352a:	2394      	movs	r3, #148
  34352c:	009b      	lsls	r3, r3, #2
  34352e:	1c31      	adds	r1, r6, #0
  343530:	4682      	mov	sl, r0
  343532:	4640      	mov	r0, r8
  343534:	58ec      	ldr	r4, [r5, r3]
  343536:	f73b e9b6 	blx	27e8a4 <_stack+0x1fe8a4>
  34353a:	1c39      	adds	r1, r7, #0
  34353c:	4680      	mov	r8, r0
  34353e:	4650      	mov	r0, sl
  343540:	f73b e9b0 	blx	27e8a4 <_stack+0x1fe8a4>
  343544:	8823      	ldrh	r3, [r4, #0]
  343546:	2208      	movs	r2, #8
  343548:	1c06      	adds	r6, r0, #0
  34354a:	4213      	tst	r3, r2
  34354c:	d004      	beq.n	343558 <_ZN4Moto12UpdatePhysicEf+0x1938>
  34354e:	4393      	bics	r3, r2
  343550:	8023      	strh	r3, [r4, #0]
  343552:	2200      	movs	r2, #0
  343554:	238c      	movs	r3, #140
  343556:	50e2      	str	r2, [r4, r3]
  343558:	6ce0      	ldr	r0, [r4, #76]
  34355a:	4641      	mov	r1, r8
  34355c:	f73b ed3e 	blx	27efdc <_stack+0x1fefdc>
  343560:	1c31      	adds	r1, r6, #0
  343562:	64e0      	str	r0, [r4, #76]
  343564:	6d20      	ldr	r0, [r4, #80]
  343566:	f73b ed3a 	blx	27efdc <_stack+0x1fefdc>
  34356a:	6520      	str	r0, [r4, #80]
  34356c:	9811      	ldr	r0, [sp, #68]
  34356e:	6ae1      	ldr	r1, [r4, #44]
  343570:	f73b e998 	blx	27e8a4 <_stack+0x1fe8a4>
  343574:	1c01      	adds	r1, r0, #0
  343576:	1c30      	adds	r0, r6, #0
  343578:	f73b ee08 	blx	27f18c <_stack+0x1ff18c>
  34357c:	6b21      	ldr	r1, [r4, #48]
  34357e:	1c06      	adds	r6, r0, #0
  343580:	9810      	ldr	r0, [sp, #64]
  343582:	f73b e990 	blx	27e8a4 <_stack+0x1fe8a4>
  343586:	1c01      	adds	r1, r0, #0
  343588:	4640      	mov	r0, r8
  34358a:	f73b ee00 	blx	27f18c <_stack+0x1ff18c>
  34358e:	1c01      	adds	r1, r0, #0
  343590:	1c30      	adds	r0, r6, #0
  343592:	f73b e988 	blx	27e8a4 <_stack+0x1fe8a4>
  343596:	6d67      	ldr	r7, [r4, #84]
  343598:	1c01      	adds	r1, r0, #0
  34359a:	1c38      	adds	r0, r7, #0
  34359c:	f73b ed1e 	blx	27efdc <_stack+0x1fefdc>
  3435a0:	2399      	movs	r3, #153
  3435a2:	22fe      	movs	r2, #254
  3435a4:	009b      	lsls	r3, r3, #2
  3435a6:	0592      	lsls	r2, r2, #22
  3435a8:	6560      	str	r0, [r4, #84]
  3435aa:	50ea      	str	r2, [r5, r3]
  3435ac:	4b61      	ldr	r3, [pc, #388]	(343734 <_ZN4Moto12UpdatePhysicEf+0x1b14>)
  3435ae:	5cea      	ldrb	r2, [r5, r3]
  3435b0:	2301      	movs	r3, #1
  3435b2:	4013      	ands	r3, r2
  3435b4:	f7fe fde0 	bl	342178 <_ZN4Moto12UpdatePhysicEf+0x558>
  3435b8:	1c30      	adds	r0, r6, #0
  3435ba:	495f      	ldr	r1, [pc, #380]	(343738 <_ZN4Moto12UpdatePhysicEf+0x1b18>)
  3435bc:	f73b ecea 	blx	27ef94 <_stack+0x1fef94>
  3435c0:	f7fe fee2 	bl	342388 <_ZN4Moto12UpdatePhysicEf+0x768>
  3435c4:	1c38      	adds	r0, r7, #0
  3435c6:	f73b ebe4 	blx	27ed90 <_stack+0x1fed90>
  3435ca:	1c04      	adds	r4, r0, #0
  3435cc:	4640      	mov	r0, r8
  3435ce:	f73b ebe0 	blx	27ed90 <_stack+0x1fed90>
  3435d2:	1c01      	adds	r1, r0, #0
  3435d4:	1c20      	adds	r0, r4, #0
  3435d6:	f73b ed6e 	blx	27f0b4 <_stack+0x1ff0b4>
  3435da:	4958      	ldr	r1, [pc, #352]	(34373c <_ZN4Moto12UpdatePhysicEf+0x1b1c>)
  3435dc:	1c04      	adds	r4, r0, #0
  3435de:	f73b e92c 	blx	27e838 <_stack+0x1fe838>
  3435e2:	2800      	cmp	r0, #0
  3435e4:	d100      	bne.n	3435e8 <_ZN4Moto12UpdatePhysicEf+0x19c8>
  3435e6:	e22b      	b.n	343a40 <_ZN4Moto12UpdatePhysicEf+0x1e20>
  3435e8:	23a8      	movs	r3, #168
  3435ea:	009b      	lsls	r3, r3, #2
  3435ec:	58eb      	ldr	r3, [r5, r3]
  3435ee:	930f      	str	r3, [sp, #60]
  3435f0:	23c0      	movs	r3, #192
  3435f2:	005b      	lsls	r3, r3, #1
  3435f4:	58eb      	ldr	r3, [r5, r3]
  3435f6:	00da      	lsls	r2, r3, #3
  3435f8:	d400      	bmi.n	3435fc <_ZN4Moto12UpdatePhysicEf+0x19dc>
  3435fa:	e6d9      	b.n	3433b0 <_ZN4Moto12UpdatePhysicEf+0x1790>
  3435fc:	9b08      	ldr	r3, [sp, #32]
  3435fe:	9e0a      	ldr	r6, [sp, #40]
  343600:	599c      	ldr	r4, [r3, r6]
  343602:	6820      	ldr	r0, [r4, #0]
  343604:	6803      	ldr	r3, [r0, #0]
  343606:	6c5b      	ldr	r3, [r3, #68]
  343608:	4798      	blx	r3
  34360a:	2800      	cmp	r0, #0
  34360c:	d100      	bne.n	343610 <_ZN4Moto12UpdatePhysicEf+0x19f0>
  34360e:	e6cf      	b.n	3433b0 <_ZN4Moto12UpdatePhysicEf+0x1790>
  343610:	980f      	ldr	r0, [sp, #60]
  343612:	f73b eb64 	blx	27ecdc <_stack+0x1fecdc>
  343616:	23bc      	movs	r3, #188
  343618:	005b      	lsls	r3, r3, #1
  34361a:	1c06      	adds	r6, r0, #0
  34361c:	58e8      	ldr	r0, [r5, r3]
  34361e:	1c0f      	adds	r7, r1, #0
  343620:	f73b eb5c 	blx	27ecdc <_stack+0x1fecdc>
  343624:	4b39      	ldr	r3, [pc, #228]	(34370c <_ZN4Moto12UpdatePhysicEf+0x1aec>)
  343626:	4a38      	ldr	r2, [pc, #224]	(343708 <_ZN4Moto12UpdatePhysicEf+0x1ae8>)
  343628:	f73b ec42 	blx	27eeb0 <_stack+0x1feeb0>
  34362c:	4a38      	ldr	r2, [pc, #224]	(343710 <_ZN4Moto12UpdatePhysicEf+0x1af0>)
  34362e:	4b39      	ldr	r3, [pc, #228]	(343714 <_ZN4Moto12UpdatePhysicEf+0x1af4>)
  343630:	f73b ec98 	blx	27ef64 <_stack+0x1fef64>
  343634:	1c02      	adds	r2, r0, #0
  343636:	1c0b      	adds	r3, r1, #0
  343638:	1c30      	adds	r0, r6, #0
  34363a:	1c39      	adds	r1, r7, #0
  34363c:	f73b ec38 	blx	27eeb0 <_stack+0x1feeb0>
  343640:	f73b eab0 	blx	27eba4 <_stack+0x1feba4>
  343644:	1c07      	adds	r7, r0, #0
  343646:	6820      	ldr	r0, [r4, #0]
  343648:	ac34      	add	r4, sp, #208
  34364a:	ae31      	add	r6, sp, #196
  34364c:	6803      	ldr	r3, [r0, #0]
  34364e:	6c5b      	ldr	r3, [r3, #68]
  343650:	4798      	blx	r3
  343652:	6803      	ldr	r3, [r0, #0]
  343654:	1c01      	adds	r1, r0, #0
  343656:	1c20      	adds	r0, r4, #0
  343658:	6ddb      	ldr	r3, [r3, #92]
  34365a:	4798      	blx	r3
  34365c:	682b      	ldr	r3, [r5, #0]
  34365e:	1c30      	adds	r0, r6, #0
  343660:	1c29      	adds	r1, r5, #0
  343662:	6ddb      	ldr	r3, [r3, #92]
  343664:	4798      	blx	r3
  343666:	9931      	ldr	r1, [sp, #196]
  343668:	9834      	ldr	r0, [sp, #208]
  34366a:	f73b e91c 	blx	27e8a4 <_stack+0x1fe8a4>
  34366e:	6871      	ldr	r1, [r6, #4]
  343670:	4680      	mov	r8, r0
  343672:	6860      	ldr	r0, [r4, #4]
  343674:	f73b e916 	blx	27e8a4 <_stack+0x1fe8a4>
  343678:	68b1      	ldr	r1, [r6, #8]
  34367a:	4682      	mov	sl, r0
  34367c:	68a0      	ldr	r0, [r4, #8]
  34367e:	f73b e912 	blx	27e8a4 <_stack+0x1fe8a4>
  343682:	682b      	ldr	r3, [r5, #0]
  343684:	ac2e      	add	r4, sp, #184
  343686:	4683      	mov	fp, r0
  343688:	6e9b      	ldr	r3, [r3, #104]
  34368a:	1c20      	adds	r0, r4, #0
  34368c:	1c29      	adds	r1, r5, #0
  34368e:	4798      	blx	r3
  343690:	992e      	ldr	r1, [sp, #184]
  343692:	4640      	mov	r0, r8
  343694:	f73b ed7a 	blx	27f18c <_stack+0x1ff18c>
  343698:	6861      	ldr	r1, [r4, #4]
  34369a:	1c06      	adds	r6, r0, #0
  34369c:	4650      	mov	r0, sl
  34369e:	f73b ed76 	blx	27f18c <_stack+0x1ff18c>
  3436a2:	1c01      	adds	r1, r0, #0
  3436a4:	1c30      	adds	r0, r6, #0
  3436a6:	f73b ec9a 	blx	27efdc <_stack+0x1fefdc>
  3436aa:	68a1      	ldr	r1, [r4, #8]
  3436ac:	1c06      	adds	r6, r0, #0
  3436ae:	4658      	mov	r0, fp
  3436b0:	f73b ed6c 	blx	27f18c <_stack+0x1ff18c>
  3436b4:	1c01      	adds	r1, r0, #0
  3436b6:	1c30      	adds	r0, r6, #0
  3436b8:	f73b ec90 	blx	27efdc <_stack+0x1fefdc>
  3436bc:	4920      	ldr	r1, [pc, #128]	(343740 <_ZN4Moto12UpdatePhysicEf+0x1b20>)
  3436be:	f73b ecfa 	blx	27f0b4 <_stack+0x1ff0b4>
  3436c2:	4920      	ldr	r1, [pc, #128]	(343744 <_ZN4Moto12UpdatePhysicEf+0x1b24>)
  3436c4:	26fe      	movs	r6, #254
  3436c6:	05b6      	lsls	r6, r6, #22
  3436c8:	1c04      	adds	r4, r0, #0
  3436ca:	904d      	str	r0, [sp, #308]
  3436cc:	914c      	str	r1, [sp, #304]
  3436ce:	964b      	str	r6, [sp, #300]
  3436d0:	f73b ea86 	blx	27ebe0 <_stack+0x1febe0>
  3436d4:	ab4c      	add	r3, sp, #304
  3436d6:	2800      	cmp	r0, #0
  3436d8:	d107      	bne.n	3436ea <_ZN4Moto12UpdatePhysicEf+0x1aca>
  3436da:	1c20      	adds	r0, r4, #0
  3436dc:	1c31      	adds	r1, r6, #0
  3436de:	f73b ea80 	blx	27ebe0 <_stack+0x1febe0>
  3436e2:	ab4d      	add	r3, sp, #308
  3436e4:	2800      	cmp	r0, #0
  3436e6:	d100      	bne.n	3436ea <_ZN4Moto12UpdatePhysicEf+0x1aca>
  3436e8:	ab4b      	add	r3, sp, #300
  3436ea:	6819      	ldr	r1, [r3, #0]
  3436ec:	1c38      	adds	r0, r7, #0
  3436ee:	f73b ed4e 	blx	27f18c <_stack+0x1ff18c>
  3436f2:	4915      	ldr	r1, [pc, #84]	(343748 <_ZN4Moto12UpdatePhysicEf+0x1b28>)
  3436f4:	f73b ed4a 	blx	27f18c <_stack+0x1ff18c>
  3436f8:	1c39      	adds	r1, r7, #0
  3436fa:	f73b ec70 	blx	27efdc <_stack+0x1fefdc>
  3436fe:	900f      	str	r0, [sp, #60]
  343700:	e656      	b.n	3433b0 <_ZN4Moto12UpdatePhysicEf+0x1790>
  343702:	46c0      	nop			(mov r8, r8)
  343704:	46c0      	nop			(mov r8, r8)
  343706:	46c0      	nop			(mov r8, r8)
  343708:	66666666 	.word	0x66666666
  34370c:	bfe66666 	.word	0xbfe66666
  343710:	00000000 	.word	0x00000000
  343714:	3ff00000 	.word	0x3ff00000
  343718:	0000045c 	.word	0x0000045c
  34371c:	42c80000 	.word	0x42c80000
  343720:	000033a4 	.word	0x000033a4
  343724:	42b40000 	.word	0x42b40000
  343728:	000001a9 	.word	0x000001a9
  34372c:	447a0000 	.word	0x447a0000
  343730:	459c4000 	.word	0x459c4000
  343734:	00000225 	.word	0x00000225
  343738:	3fcf1bbd 	.word	0x3fcf1bbd
  34373c:	3e99999a 	.word	0x3e99999a
  343740:	458ca000 	.word	0x458ca000
  343744:	bf800000 	.word	0xbf800000
  343748:	3f2b851f 	.word	0x3f2b851f
  34374c:	980c      	ldr	r0, [sp, #48]
  34374e:	2680      	movs	r6, #128
  343750:	0636      	lsls	r6, r6, #24
  343752:	1c01      	adds	r1, r0, #0
  343754:	f73b ec42 	blx	27efdc <_stack+0x1fefdc>
  343758:	9b0d      	ldr	r3, [sp, #52]
  34375a:	1c04      	adds	r4, r0, #0
  34375c:	1999      	adds	r1, r3, r6
  34375e:	f73b ed16 	blx	27f18c <_stack+0x1ff18c>
  343762:	9f0e      	ldr	r7, [sp, #56]
  343764:	4680      	mov	r8, r0
  343766:	1c20      	adds	r0, r4, #0
  343768:	19b9      	adds	r1, r7, r6
  34376a:	f73b ed10 	blx	27f18c <_stack+0x1ff18c>
  34376e:	900c      	str	r0, [sp, #48]
  343770:	69ab      	ldr	r3, [r5, #24]
  343772:	2b00      	cmp	r3, #0
  343774:	d100      	bne.n	343778 <_ZN4Moto12UpdatePhysicEf+0x1b58>
  343776:	e0c7      	b.n	343908 <_ZN4Moto12UpdatePhysicEf+0x1ce8>
  343778:	222c      	movs	r2, #44
  34377a:	5c9a      	ldrb	r2, [r3, r2]
  34377c:	2a00      	cmp	r2, #0
  34377e:	d000      	beq.n	343782 <_ZN4Moto12UpdatePhysicEf+0x1b62>
  343780:	e0c2      	b.n	343908 <_ZN4Moto12UpdatePhysicEf+0x1ce8>
  343782:	2394      	movs	r3, #148
  343784:	009b      	lsls	r3, r3, #2
  343786:	58ec      	ldr	r4, [r5, r3]
  343788:	6c20      	ldr	r0, [r4, #64]
  34378a:	6c67      	ldr	r7, [r4, #68]
  34378c:	1c01      	adds	r1, r0, #0
  34378e:	4682      	mov	sl, r0
  343790:	f73b ecfc 	blx	27f18c <_stack+0x1ff18c>
  343794:	1c39      	adds	r1, r7, #0
  343796:	1c06      	adds	r6, r0, #0
  343798:	1c38      	adds	r0, r7, #0
  34379a:	f73b ecf8 	blx	27f18c <_stack+0x1ff18c>
  34379e:	1c01      	adds	r1, r0, #0
  3437a0:	1c30      	adds	r0, r6, #0
  3437a2:	f73b ec1c 	blx	27efdc <_stack+0x1fefdc>
  3437a6:	23a7      	movs	r3, #167
  3437a8:	009b      	lsls	r3, r3, #2
  3437aa:	58e9      	ldr	r1, [r5, r3]
  3437ac:	4683      	mov	fp, r0
  3437ae:	1c08      	adds	r0, r1, #0
  3437b0:	f73b ecec 	blx	27f18c <_stack+0x1ff18c>
  3437b4:	4659      	mov	r1, fp
  3437b6:	1c06      	adds	r6, r0, #0
  3437b8:	f73b ea12 	blx	27ebe0 <_stack+0x1febe0>
  3437bc:	2800      	cmp	r0, #0
  3437be:	d100      	bne.n	3437c2 <_ZN4Moto12UpdatePhysicEf+0x1ba2>
  3437c0:	e1ed      	b.n	343b9e <_ZN4Moto12UpdatePhysicEf+0x1f7e>
  3437c2:	1c30      	adds	r0, r6, #0
  3437c4:	4659      	mov	r1, fp
  3437c6:	f73b ec76 	blx	27f0b4 <_stack+0x1ff0b4>
  3437ca:	1c39      	adds	r1, r7, #0
  3437cc:	1c06      	adds	r6, r0, #0
  3437ce:	f73b ecde 	blx	27f18c <_stack+0x1ff18c>
  3437d2:	4651      	mov	r1, sl
  3437d4:	6460      	str	r0, [r4, #68]
  3437d6:	1c30      	adds	r0, r6, #0
  3437d8:	f73b ecd8 	blx	27f18c <_stack+0x1ff18c>
  3437dc:	6420      	str	r0, [r4, #64]
  3437de:	2394      	movs	r3, #148
  3437e0:	009b      	lsls	r3, r3, #2
  3437e2:	58ec      	ldr	r4, [r5, r3]
  3437e4:	2208      	movs	r2, #8
  3437e6:	8823      	ldrh	r3, [r4, #0]
  3437e8:	4213      	tst	r3, r2
  3437ea:	d004      	beq.n	3437f6 <_ZN4Moto12UpdatePhysicEf+0x1bd6>
  3437ec:	4393      	bics	r3, r2
  3437ee:	8023      	strh	r3, [r4, #0]
  3437f0:	2200      	movs	r2, #0
  3437f2:	238c      	movs	r3, #140
  3437f4:	50e2      	str	r2, [r4, r3]
  3437f6:	6fa6      	ldr	r6, [r4, #120]
  3437f8:	9806      	ldr	r0, [sp, #24]
  3437fa:	1c31      	adds	r1, r6, #0
  3437fc:	f73b ecc6 	blx	27f18c <_stack+0x1ff18c>
  343800:	1c01      	adds	r1, r0, #0
  343802:	6c20      	ldr	r0, [r4, #64]
  343804:	f73b ebea 	blx	27efdc <_stack+0x1fefdc>
  343808:	6420      	str	r0, [r4, #64]
  34380a:	9807      	ldr	r0, [sp, #28]
  34380c:	1c31      	adds	r1, r6, #0
  34380e:	f73b ecbe 	blx	27f18c <_stack+0x1ff18c>
  343812:	1c01      	adds	r1, r0, #0
  343814:	6c60      	ldr	r0, [r4, #68]
  343816:	f73b ebe2 	blx	27efdc <_stack+0x1fefdc>
  34381a:	6ca1      	ldr	r1, [r4, #72]
  34381c:	6460      	str	r0, [r4, #68]
  34381e:	2380      	movs	r3, #128
  343820:	4688      	mov	r8, r1
  343822:	9811      	ldr	r0, [sp, #68]
  343824:	6ae1      	ldr	r1, [r4, #44]
  343826:	58e7      	ldr	r7, [r4, r3]
  343828:	f73b e83c 	blx	27e8a4 <_stack+0x1fe8a4>
  34382c:	1c01      	adds	r1, r0, #0
  34382e:	9807      	ldr	r0, [sp, #28]
  343830:	f73b ecac 	blx	27f18c <_stack+0x1ff18c>
  343834:	6b21      	ldr	r1, [r4, #48]
  343836:	1c06      	adds	r6, r0, #0
  343838:	9810      	ldr	r0, [sp, #64]
  34383a:	f73b e834 	blx	27e8a4 <_stack+0x1fe8a4>
  34383e:	1c01      	adds	r1, r0, #0
  343840:	9806      	ldr	r0, [sp, #24]
  343842:	f73b eca4 	blx	27f18c <_stack+0x1ff18c>
  343846:	1c01      	adds	r1, r0, #0
  343848:	1c30      	adds	r0, r6, #0
  34384a:	f73b e82c 	blx	27e8a4 <_stack+0x1fe8a4>
  34384e:	1c01      	adds	r1, r0, #0
  343850:	1c38      	adds	r0, r7, #0
  343852:	f73b ec9c 	blx	27f18c <_stack+0x1ff18c>
  343856:	1c01      	adds	r1, r0, #0
  343858:	4640      	mov	r0, r8
  34385a:	f73b ebc0 	blx	27efdc <_stack+0x1fefdc>
  34385e:	2394      	movs	r3, #148
  343860:	009b      	lsls	r3, r3, #2
  343862:	64a0      	str	r0, [r4, #72]
  343864:	58ec      	ldr	r4, [r5, r3]
  343866:	2208      	movs	r2, #8
  343868:	8823      	ldrh	r3, [r4, #0]
  34386a:	4213      	tst	r3, r2
  34386c:	d004      	beq.n	343878 <_ZN4Moto12UpdatePhysicEf+0x1c58>
  34386e:	4393      	bics	r3, r2
  343870:	8023      	strh	r3, [r4, #0]
  343872:	2200      	movs	r2, #0
  343874:	238c      	movs	r3, #140
  343876:	50e2      	str	r2, [r4, r3]
  343878:	6fa6      	ldr	r6, [r4, #120]
  34387a:	9809      	ldr	r0, [sp, #36]
  34387c:	1c31      	adds	r1, r6, #0
  34387e:	f73b ec86 	blx	27f18c <_stack+0x1ff18c>
  343882:	1c01      	adds	r1, r0, #0
  343884:	6c20      	ldr	r0, [r4, #64]
  343886:	f73b ebaa 	blx	27efdc <_stack+0x1fefdc>
  34388a:	6420      	str	r0, [r4, #64]
  34388c:	980b      	ldr	r0, [sp, #44]
  34388e:	1c31      	adds	r1, r6, #0
  343890:	f73b ec7c 	blx	27f18c <_stack+0x1ff18c>
  343894:	1c01      	adds	r1, r0, #0
  343896:	6c60      	ldr	r0, [r4, #68]
  343898:	f73b eba0 	blx	27efdc <_stack+0x1fefdc>
  34389c:	6ca2      	ldr	r2, [r4, #72]
  34389e:	6460      	str	r0, [r4, #68]
  3438a0:	2380      	movs	r3, #128
  3438a2:	9813      	ldr	r0, [sp, #76]
  3438a4:	49e9      	ldr	r1, [pc, #932]	(343c4c <_ZN4Moto12UpdatePhysicEf+0x202c>)
  3438a6:	4690      	mov	r8, r2
  3438a8:	58e7      	ldr	r7, [r4, r3]
  3438aa:	f73b ec04 	blx	27f0b4 <_stack+0x1ff0b4>
  3438ae:	6ae1      	ldr	r1, [r4, #44]
  3438b0:	f73a eff8 	blx	27e8a4 <_stack+0x1fe8a4>
  3438b4:	1c01      	adds	r1, r0, #0
  3438b6:	980b      	ldr	r0, [sp, #44]
  3438b8:	f73b ec68 	blx	27f18c <_stack+0x1ff18c>
  3438bc:	49e3      	ldr	r1, [pc, #908]	(343c4c <_ZN4Moto12UpdatePhysicEf+0x202c>)
  3438be:	1c06      	adds	r6, r0, #0
  3438c0:	9812      	ldr	r0, [sp, #72]
  3438c2:	f73b ebf8 	blx	27f0b4 <_stack+0x1ff0b4>
  3438c6:	6b21      	ldr	r1, [r4, #48]
  3438c8:	f73a efec 	blx	27e8a4 <_stack+0x1fe8a4>
  3438cc:	1c01      	adds	r1, r0, #0
  3438ce:	9809      	ldr	r0, [sp, #36]
  3438d0:	f73b ec5c 	blx	27f18c <_stack+0x1ff18c>
  3438d4:	1c01      	adds	r1, r0, #0
  3438d6:	1c30      	adds	r0, r6, #0
  3438d8:	f73a efe4 	blx	27e8a4 <_stack+0x1fe8a4>
  3438dc:	1c01      	adds	r1, r0, #0
  3438de:	1c38      	adds	r0, r7, #0
  3438e0:	f73b ec54 	blx	27f18c <_stack+0x1ff18c>
  3438e4:	1c01      	adds	r1, r0, #0
  3438e6:	4640      	mov	r0, r8
  3438e8:	f73b eb78 	blx	27efdc <_stack+0x1fefdc>
  3438ec:	4bd8      	ldr	r3, [pc, #864]	(343c50 <_ZN4Moto12UpdatePhysicEf+0x2030>)
  3438ee:	64a0      	str	r0, [r4, #72]
  3438f0:	5cea      	ldrb	r2, [r5, r3]
  3438f2:	2301      	movs	r3, #1
  3438f4:	4013      	ands	r3, r2
  3438f6:	f7fe fc3f 	bl	342178 <_ZN4Moto12UpdatePhysicEf+0x558>
  3438fa:	6e6b      	ldr	r3, [r5, #100]
  3438fc:	2b01      	cmp	r3, #1
  3438fe:	d001      	beq.n	343904 <_ZN4Moto12UpdatePhysicEf+0x1ce4>
  343900:	f7ff fafb 	bl	342efa <_ZN4Moto12UpdatePhysicEf+0x12da>
  343904:	f7ff facb 	bl	342e9e <_ZN4Moto12UpdatePhysicEf+0x127e>
  343908:	6b1a      	ldr	r2, [r3, #48]
  34390a:	219c      	movs	r1, #156
  34390c:	2698      	movs	r6, #152
  34390e:	5850      	ldr	r0, [r2, r1]
  343910:	2180      	movs	r1, #128
  343912:	0609      	lsls	r1, r1, #24
  343914:	1840      	adds	r0, r0, r1
  343916:	21a0      	movs	r1, #160
  343918:	5851      	ldr	r1, [r2, r1]
  34391a:	5992      	ldr	r2, [r2, r6]
  34391c:	2680      	movs	r6, #128
  34391e:	0636      	lsls	r6, r6, #24
  343920:	1992      	adds	r2, r2, r6
  343922:	ac25      	add	r4, sp, #148
  343924:	9225      	str	r2, [sp, #148]
  343926:	198a      	adds	r2, r1, r6
  343928:	6060      	str	r0, [r4, #4]
  34392a:	60a2      	str	r2, [r4, #8]
  34392c:	6b1e      	ldr	r6, [r3, #48]
  34392e:	6b30      	ldr	r0, [r6, #48]
  343930:	f73b e956 	blx	27ebe0 <_stack+0x1febe0>
  343934:	2800      	cmp	r0, #0
  343936:	d005      	beq.n	343944 <_ZN4Moto12UpdatePhysicEf+0x1d24>
  343938:	6ab3      	ldr	r3, [r6, #40]
  34393a:	9325      	str	r3, [sp, #148]
  34393c:	6af3      	ldr	r3, [r6, #44]
  34393e:	6063      	str	r3, [r4, #4]
  343940:	6b33      	ldr	r3, [r6, #48]
  343942:	60a3      	str	r3, [r4, #8]
  343944:	2694      	movs	r6, #148
  343946:	00b6      	lsls	r6, r6, #2
  343948:	59ab      	ldr	r3, [r5, r6]
  34394a:	1c20      	adds	r0, r4, #0
  34394c:	6c1f      	ldr	r7, [r3, #64]
  34394e:	9705      	str	r7, [sp, #20]
  343950:	6c5b      	ldr	r3, [r3, #68]
  343952:	2700      	movs	r7, #0
  343954:	60a7      	str	r7, [r4, #8]
  343956:	9304      	str	r3, [sp, #16]
  343958:	f74c fa8e 	bl	28fe78 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  34395c:	6861      	ldr	r1, [r4, #4]
  34395e:	9825      	ldr	r0, [sp, #148]
  343960:	468b      	mov	fp, r1
  343962:	4682      	mov	sl, r0
  343964:	1c39      	adds	r1, r7, #0
  343966:	68a0      	ldr	r0, [r4, #8]
  343968:	f73b ec10 	blx	27f18c <_stack+0x1ff18c>
  34396c:	4651      	mov	r1, sl
  34396e:	1c04      	adds	r4, r0, #0
  343970:	4640      	mov	r0, r8
  343972:	f73b ec0c 	blx	27f18c <_stack+0x1ff18c>
  343976:	4659      	mov	r1, fp
  343978:	9006      	str	r0, [sp, #24]
  34397a:	980c      	ldr	r0, [sp, #48]
  34397c:	f73b ec06 	blx	27f18c <_stack+0x1ff18c>
  343980:	1c01      	adds	r1, r0, #0
  343982:	9806      	ldr	r0, [sp, #24]
  343984:	f73b eb2a 	blx	27efdc <_stack+0x1fefdc>
  343988:	1c21      	adds	r1, r4, #0
  34398a:	f73b eb28 	blx	27efdc <_stack+0x1fefdc>
  34398e:	1c39      	adds	r1, r7, #0
  343990:	f73b e926 	blx	27ebe0 <_stack+0x1febe0>
  343994:	2800      	cmp	r0, #0
  343996:	d165      	bne.n	343a64 <_ZN4Moto12UpdatePhysicEf+0x1e44>
  343998:	4651      	mov	r1, sl
  34399a:	9805      	ldr	r0, [sp, #20]
  34399c:	f73b ebf6 	blx	27f18c <_stack+0x1ff18c>
  3439a0:	4659      	mov	r1, fp
  3439a2:	4682      	mov	sl, r0
  3439a4:	9804      	ldr	r0, [sp, #16]
  3439a6:	f73b ebf2 	blx	27f18c <_stack+0x1ff18c>
  3439aa:	1c01      	adds	r1, r0, #0
  3439ac:	4650      	mov	r0, sl
  3439ae:	f73b eb16 	blx	27efdc <_stack+0x1fefdc>
  3439b2:	1c01      	adds	r1, r0, #0
  3439b4:	1c20      	adds	r0, r4, #0
  3439b6:	f73b eb12 	blx	27efdc <_stack+0x1fefdc>
  3439ba:	1c39      	adds	r1, r7, #0
  3439bc:	f73b e910 	blx	27ebe0 <_stack+0x1febe0>
  3439c0:	2800      	cmp	r0, #0
  3439c2:	d14f      	bne.n	343a64 <_ZN4Moto12UpdatePhysicEf+0x1e44>
  3439c4:	59ac      	ldr	r4, [r5, r6]
  3439c6:	2208      	movs	r2, #8
  3439c8:	8823      	ldrh	r3, [r4, #0]
  3439ca:	4213      	tst	r3, r2
  3439cc:	d003      	beq.n	3439d6 <_ZN4Moto12UpdatePhysicEf+0x1db6>
  3439ce:	4393      	bics	r3, r2
  3439d0:	8023      	strh	r3, [r4, #0]
  3439d2:	238c      	movs	r3, #140
  3439d4:	50e7      	str	r7, [r4, r3]
  3439d6:	6ce0      	ldr	r0, [r4, #76]
  3439d8:	4641      	mov	r1, r8
  3439da:	f73b eb00 	blx	27efdc <_stack+0x1fefdc>
  3439de:	64e0      	str	r0, [r4, #76]
  3439e0:	990c      	ldr	r1, [sp, #48]
  3439e2:	6d20      	ldr	r0, [r4, #80]
  3439e4:	f73b eafa 	blx	27efdc <_stack+0x1fefdc>
  3439e8:	6520      	str	r0, [r4, #80]
  3439ea:	9811      	ldr	r0, [sp, #68]
  3439ec:	6ae1      	ldr	r1, [r4, #44]
  3439ee:	f73a ef5a 	blx	27e8a4 <_stack+0x1fe8a4>
  3439f2:	1c01      	adds	r1, r0, #0
  3439f4:	980c      	ldr	r0, [sp, #48]
  3439f6:	f73b ebca 	blx	27f18c <_stack+0x1ff18c>
  3439fa:	6b21      	ldr	r1, [r4, #48]
  3439fc:	1c06      	adds	r6, r0, #0
  3439fe:	9810      	ldr	r0, [sp, #64]
  343a00:	f73a ef50 	blx	27e8a4 <_stack+0x1fe8a4>
  343a04:	1c01      	adds	r1, r0, #0
  343a06:	4640      	mov	r0, r8
  343a08:	f73b ebc0 	blx	27f18c <_stack+0x1ff18c>
  343a0c:	1c01      	adds	r1, r0, #0
  343a0e:	1c30      	adds	r0, r6, #0
  343a10:	f73a ef48 	blx	27e8a4 <_stack+0x1fe8a4>
  343a14:	6d67      	ldr	r7, [r4, #84]
  343a16:	1c01      	adds	r1, r0, #0
  343a18:	1c38      	adds	r0, r7, #0
  343a1a:	f73b eae0 	blx	27efdc <_stack+0x1fefdc>
  343a1e:	6560      	str	r0, [r4, #84]
  343a20:	69aa      	ldr	r2, [r5, #24]
  343a22:	232c      	movs	r3, #44
  343a24:	2100      	movs	r1, #0
  343a26:	54d1      	strb	r1, [r2, r3]
  343a28:	33fa      	adds	r3, #250
  343a2a:	33ff      	adds	r3, #255
  343a2c:	5cea      	ldrb	r2, [r5, r3]
  343a2e:	2301      	movs	r3, #1
  343a30:	4013      	ands	r3, r2
  343a32:	f7fe fba1 	bl	342178 <_ZN4Moto12UpdatePhysicEf+0x558>
  343a36:	2600      	movs	r6, #0
  343a38:	1c37      	adds	r7, r6, #0
  343a3a:	e568      	b.n	34350e <_ZN4Moto12UpdatePhysicEf+0x18ee>
  343a3c:	4885      	ldr	r0, [pc, #532]	(343c54 <_ZN4Moto12UpdatePhysicEf+0x2034>)
  343a3e:	e4ec      	b.n	34341a <_ZN4Moto12UpdatePhysicEf+0x17fa>
  343a40:	1c20      	adds	r0, r4, #0
  343a42:	4985      	ldr	r1, [pc, #532]	(343c58 <_ZN4Moto12UpdatePhysicEf+0x2038>)
  343a44:	f73b e8cc 	blx	27ebe0 <_stack+0x1febe0>
  343a48:	2800      	cmp	r0, #0
  343a4a:	d100      	bne.n	343a4e <_ZN4Moto12UpdatePhysicEf+0x1e2e>
  343a4c:	e0f3      	b.n	343c36 <_ZN4Moto12UpdatePhysicEf+0x2016>
  343a4e:	23a8      	movs	r3, #168
  343a50:	009b      	lsls	r3, r3, #2
  343a52:	58e8      	ldr	r0, [r5, r3]
  343a54:	4980      	ldr	r1, [pc, #512]	(343c58 <_ZN4Moto12UpdatePhysicEf+0x2038>)
  343a56:	f73b eb9a 	blx	27f18c <_stack+0x1ff18c>
  343a5a:	1c01      	adds	r1, r0, #0
  343a5c:	f73b eabe 	blx	27efdc <_stack+0x1fefdc>
  343a60:	900f      	str	r0, [sp, #60]
  343a62:	e5c5      	b.n	3435f0 <_ZN4Moto12UpdatePhysicEf+0x19d0>
  343a64:	2394      	movs	r3, #148
  343a66:	009b      	lsls	r3, r3, #2
  343a68:	58ea      	ldr	r2, [r5, r3]
  343a6a:	2400      	movs	r4, #0
  343a6c:	6454      	str	r4, [r2, #68]
  343a6e:	6414      	str	r4, [r2, #64]
  343a70:	58eb      	ldr	r3, [r5, r3]
  343a72:	649c      	str	r4, [r3, #72]
  343a74:	2384      	movs	r3, #132
  343a76:	58eb      	ldr	r3, [r5, r3]
  343a78:	2b00      	cmp	r3, #0
  343a7a:	dd0b      	ble.n	343a94 <_ZN4Moto12UpdatePhysicEf+0x1e74>
  343a7c:	2200      	movs	r2, #0
  343a7e:	2300      	movs	r3, #0
  343a80:	2688      	movs	r6, #136
  343a82:	2084      	movs	r0, #132
  343a84:	59a9      	ldr	r1, [r5, r6]
  343a86:	3301      	adds	r3, #1
  343a88:	1889      	adds	r1, r1, r2
  343a8a:	630c      	str	r4, [r1, #48]
  343a8c:	5829      	ldr	r1, [r5, r0]
  343a8e:	3248      	adds	r2, #72
  343a90:	4299      	cmp	r1, r3
  343a92:	dcf7      	bgt.n	343a84 <_ZN4Moto12UpdatePhysicEf+0x1e64>
  343a94:	229a      	movs	r2, #154
  343a96:	2300      	movs	r3, #0
  343a98:	0052      	lsls	r2, r2, #1
  343a9a:	50ab      	str	r3, [r5, r2]
  343a9c:	229c      	movs	r2, #156
  343a9e:	0052      	lsls	r2, r2, #1
  343aa0:	50ab      	str	r3, [r5, r2]
  343aa2:	229e      	movs	r2, #158
  343aa4:	0052      	lsls	r2, r2, #1
  343aa6:	50ab      	str	r3, [r5, r2]
  343aa8:	2294      	movs	r2, #148
  343aaa:	0052      	lsls	r2, r2, #1
  343aac:	50ab      	str	r3, [r5, r2]
  343aae:	2296      	movs	r2, #150
  343ab0:	0052      	lsls	r2, r2, #1
  343ab2:	50ab      	str	r3, [r5, r2]
  343ab4:	2298      	movs	r2, #152
  343ab6:	0052      	lsls	r2, r2, #1
  343ab8:	50ab      	str	r3, [r5, r2]
  343aba:	e7b1      	b.n	343a20 <_ZN4Moto12UpdatePhysicEf+0x1e00>
  343abc:	682b      	ldr	r3, [r5, #0]
  343abe:	ae2b      	add	r6, sp, #172
  343ac0:	1c30      	adds	r0, r6, #0
  343ac2:	1c29      	adds	r1, r5, #0
  343ac4:	6ddb      	ldr	r3, [r3, #92]
  343ac6:	4798      	blx	r3
  343ac8:	68b6      	ldr	r6, [r6, #8]
  343aca:	2100      	movs	r1, #0
  343acc:	1c30      	adds	r0, r6, #0
  343ace:	f73b e888 	blx	27ebe0 <_stack+0x1febe0>
  343ad2:	2800      	cmp	r0, #0
  343ad4:	d100      	bne.n	343ad8 <_ZN4Moto12UpdatePhysicEf+0x1eb8>
  343ad6:	e48b      	b.n	3433f0 <_ZN4Moto12UpdatePhysicEf+0x17d0>
  343ad8:	1c30      	adds	r0, r6, #0
  343ada:	4960      	ldr	r1, [pc, #384]	(343c5c <_ZN4Moto12UpdatePhysicEf+0x203c>)
  343adc:	f73b e880 	blx	27ebe0 <_stack+0x1febe0>
  343ae0:	2800      	cmp	r0, #0
  343ae2:	d100      	bne.n	343ae6 <_ZN4Moto12UpdatePhysicEf+0x1ec6>
  343ae4:	e0ac      	b.n	343c40 <_ZN4Moto12UpdatePhysicEf+0x2020>
  343ae6:	2301      	movs	r3, #1
  343ae8:	26fe      	movs	r6, #254
  343aea:	552b      	strb	r3, [r5, r4]
  343aec:	05b6      	lsls	r6, r6, #22
  343aee:	2394      	movs	r3, #148
  343af0:	009b      	lsls	r3, r3, #2
  343af2:	58ec      	ldr	r4, [r5, r3]
  343af4:	9811      	ldr	r0, [sp, #68]
  343af6:	6ae1      	ldr	r1, [r4, #44]
  343af8:	f73a eed4 	blx	27e8a4 <_stack+0x1fe8a4>
  343afc:	6ca7      	ldr	r7, [r4, #72]
  343afe:	6b21      	ldr	r1, [r4, #48]
  343b00:	4680      	mov	r8, r0
  343b02:	9810      	ldr	r0, [sp, #64]
  343b04:	f73a eece 	blx	27e8a4 <_stack+0x1fe8a4>
  343b08:	2380      	movs	r3, #128
  343b0a:	061b      	lsls	r3, r3, #24
  343b0c:	18f9      	adds	r1, r7, r3
  343b0e:	f73b eb3e 	blx	27f18c <_stack+0x1ff18c>
  343b12:	4641      	mov	r1, r8
  343b14:	4682      	mov	sl, r0
  343b16:	1c38      	adds	r0, r7, #0
  343b18:	f73b eb38 	blx	27f18c <_stack+0x1ff18c>
  343b1c:	6c21      	ldr	r1, [r4, #64]
  343b1e:	1c07      	adds	r7, r0, #0
  343b20:	4650      	mov	r0, sl
  343b22:	f73b ea5c 	blx	27efdc <_stack+0x1fefdc>
  343b26:	9004      	str	r0, [sp, #16]
  343b28:	6c61      	ldr	r1, [r4, #68]
  343b2a:	1c38      	adds	r0, r7, #0
  343b2c:	f73b ea56 	blx	27efdc <_stack+0x1fefdc>
  343b30:	9005      	str	r0, [sp, #20]
  343b32:	9804      	ldr	r0, [sp, #16]
  343b34:	1c01      	adds	r1, r0, #0
  343b36:	f73b eb2a 	blx	27f18c <_stack+0x1ff18c>
  343b3a:	1c04      	adds	r4, r0, #0
  343b3c:	9805      	ldr	r0, [sp, #20]
  343b3e:	1c01      	adds	r1, r0, #0
  343b40:	f73b eb24 	blx	27f18c <_stack+0x1ff18c>
  343b44:	1c01      	adds	r1, r0, #0
  343b46:	1c20      	adds	r0, r4, #0
  343b48:	f73b ea48 	blx	27efdc <_stack+0x1fefdc>
  343b4c:	f73a edb4 	blx	27e6b8 <_stack+0x1fe6b8>
  343b50:	2100      	movs	r1, #0
  343b52:	1c04      	adds	r4, r0, #0
  343b54:	f73a ee70 	blx	27e838 <_stack+0x1fe838>
  343b58:	2800      	cmp	r0, #0
  343b5a:	d015      	beq.n	343b88 <_ZN4Moto12UpdatePhysicEf+0x1f68>
  343b5c:	23ac      	movs	r3, #172
  343b5e:	58e9      	ldr	r1, [r5, r3]
  343b60:	1c30      	adds	r0, r6, #0
  343b62:	f73b eb14 	blx	27f18c <_stack+0x1ff18c>
  343b66:	493e      	ldr	r1, [pc, #248]	(343c60 <_ZN4Moto12UpdatePhysicEf+0x2040>)
  343b68:	f73b eb10 	blx	27f18c <_stack+0x1ff18c>
  343b6c:	1c21      	adds	r1, r4, #0
  343b6e:	f73b eaa2 	blx	27f0b4 <_stack+0x1ff0b4>
  343b72:	1c04      	adds	r4, r0, #0
  343b74:	1c21      	adds	r1, r4, #0
  343b76:	9804      	ldr	r0, [sp, #16]
  343b78:	f73b eb08 	blx	27f18c <_stack+0x1ff18c>
  343b7c:	1c21      	adds	r1, r4, #0
  343b7e:	9004      	str	r0, [sp, #16]
  343b80:	9805      	ldr	r0, [sp, #20]
  343b82:	f73b eb04 	blx	27f18c <_stack+0x1ff18c>
  343b86:	9005      	str	r0, [sp, #20]
  343b88:	20fe      	movs	r0, #254
  343b8a:	1c31      	adds	r1, r6, #0
  343b8c:	0580      	lsls	r0, r0, #22
  343b8e:	f73a ee8a 	blx	27e8a4 <_stack+0x1fe8a4>
  343b92:	1c01      	adds	r1, r0, #0
  343b94:	980f      	ldr	r0, [sp, #60]
  343b96:	f73b eafa 	blx	27f18c <_stack+0x1ff18c>
  343b9a:	900f      	str	r0, [sp, #60]
  343b9c:	e428      	b.n	3433f0 <_ZN4Moto12UpdatePhysicEf+0x17d0>
  343b9e:	1c30      	adds	r0, r6, #0
  343ba0:	4659      	mov	r1, fp
  343ba2:	f73a ecee 	blx	27e580 <_stack+0x1fe580>
  343ba6:	2800      	cmp	r0, #0
  343ba8:	d000      	beq.n	343bac <_ZN4Moto12UpdatePhysicEf+0x1f8c>
  343baa:	e618      	b.n	3437de <_ZN4Moto12UpdatePhysicEf+0x1bbe>
  343bac:	23f5      	movs	r3, #245
  343bae:	009b      	lsls	r3, r3, #2
  343bb0:	58e8      	ldr	r0, [r5, r3]
  343bb2:	990f      	ldr	r1, [sp, #60]
  343bb4:	f73b e814 	blx	27ebe0 <_stack+0x1febe0>
  343bb8:	2800      	cmp	r0, #0
  343bba:	d102      	bne.n	343bc2 <_ZN4Moto12UpdatePhysicEf+0x1fa2>
  343bbc:	2100      	movs	r1, #0
  343bbe:	4688      	mov	r8, r1
  343bc0:	910c      	str	r1, [sp, #48]
  343bc2:	9904      	ldr	r1, [sp, #16]
  343bc4:	4640      	mov	r0, r8
  343bc6:	f73a ee6e 	blx	27e8a4 <_stack+0x1fe8a4>
  343bca:	9905      	ldr	r1, [sp, #20]
  343bcc:	1c07      	adds	r7, r0, #0
  343bce:	980c      	ldr	r0, [sp, #48]
  343bd0:	f73a ee68 	blx	27e8a4 <_stack+0x1fe8a4>
  343bd4:	8823      	ldrh	r3, [r4, #0]
  343bd6:	2208      	movs	r2, #8
  343bd8:	1c06      	adds	r6, r0, #0
  343bda:	4213      	tst	r3, r2
  343bdc:	d004      	beq.n	343be8 <_ZN4Moto12UpdatePhysicEf+0x1fc8>
  343bde:	4393      	bics	r3, r2
  343be0:	8023      	strh	r3, [r4, #0]
  343be2:	2200      	movs	r2, #0
  343be4:	238c      	movs	r3, #140
  343be6:	50e2      	str	r2, [r4, r3]
  343be8:	6ce0      	ldr	r0, [r4, #76]
  343bea:	1c39      	adds	r1, r7, #0
  343bec:	f73b e9f6 	blx	27efdc <_stack+0x1fefdc>
  343bf0:	1c31      	adds	r1, r6, #0
  343bf2:	64e0      	str	r0, [r4, #76]
  343bf4:	6d20      	ldr	r0, [r4, #80]
  343bf6:	f73b e9f2 	blx	27efdc <_stack+0x1fefdc>
  343bfa:	6520      	str	r0, [r4, #80]
  343bfc:	6d60      	ldr	r0, [r4, #84]
  343bfe:	6ae1      	ldr	r1, [r4, #44]
  343c00:	4680      	mov	r8, r0
  343c02:	9811      	ldr	r0, [sp, #68]
  343c04:	f73a ee4e 	blx	27e8a4 <_stack+0x1fe8a4>
  343c08:	1c01      	adds	r1, r0, #0
  343c0a:	1c30      	adds	r0, r6, #0
  343c0c:	f73b eabe 	blx	27f18c <_stack+0x1ff18c>
  343c10:	6b21      	ldr	r1, [r4, #48]
  343c12:	1c06      	adds	r6, r0, #0
  343c14:	9810      	ldr	r0, [sp, #64]
  343c16:	f73a ee46 	blx	27e8a4 <_stack+0x1fe8a4>
  343c1a:	1c01      	adds	r1, r0, #0
  343c1c:	1c38      	adds	r0, r7, #0
  343c1e:	f73b eab6 	blx	27f18c <_stack+0x1ff18c>
  343c22:	1c01      	adds	r1, r0, #0
  343c24:	1c30      	adds	r0, r6, #0
  343c26:	f73a ee3e 	blx	27e8a4 <_stack+0x1fe8a4>
  343c2a:	1c01      	adds	r1, r0, #0
  343c2c:	4640      	mov	r0, r8
  343c2e:	f73b e9d6 	blx	27efdc <_stack+0x1fefdc>
  343c32:	6560      	str	r0, [r4, #84]
  343c34:	e5d3      	b.n	3437de <_ZN4Moto12UpdatePhysicEf+0x1bbe>
  343c36:	23a8      	movs	r3, #168
  343c38:	009b      	lsls	r3, r3, #2
  343c3a:	1c20      	adds	r0, r4, #0
  343c3c:	58e9      	ldr	r1, [r5, r3]
  343c3e:	e70a      	b.n	343a56 <_ZN4Moto12UpdatePhysicEf+0x1e36>
  343c40:	1c30      	adds	r0, r6, #0
  343c42:	4906      	ldr	r1, [pc, #24]	(343c5c <_ZN4Moto12UpdatePhysicEf+0x203c>)
  343c44:	f73b ea36 	blx	27f0b4 <_stack+0x1ff0b4>
  343c48:	1c06      	adds	r6, r0, #0
  343c4a:	e750      	b.n	343aee <_ZN4Moto12UpdatePhysicEf+0x1ece>
  343c4c:	42c80000 	.word	0x42c80000
  343c50:	00000225 	.word	0x00000225
  343c54:	c2b40000 	.word	0xc2b40000
  343c58:	3e19999a 	.word	0x3e19999a
  343c5c:	c3160000 	.word	0xc3160000
  343c60:	40a00000 	.word	0x40a00000
