/* _ZN4Boat12UpdatePhysicEf
 * Boat::UpdatePhysic(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 72354
 * Address: 0x00337f41  Size: 0x1888
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Boat
 * Source file candidate: Boat.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 72354
 * Status: analysis listing
 */

00337f40 <_ZN4Boat12UpdatePhysicEf>:
  337f40:	b5f0      	push	{r4, r5, r6, r7, lr}
  337f42:	465f      	mov	r7, fp
  337f44:	4656      	mov	r6, sl
  337f46:	464d      	mov	r5, r9
  337f48:	4644      	mov	r4, r8
  337f4a:	b4f0      	push	{r4, r5, r6, r7}
  337f4c:	4aed      	ldr	r2, [pc, #948]	(338304 <_ZN4Boat12UpdatePhysicEf+0x3c4>)
  337f4e:	2388      	movs	r3, #136
  337f50:	b0a9      	sub	sp, #164
  337f52:	00db      	lsls	r3, r3, #3
  337f54:	447a      	add	r2, pc
  337f56:	9207      	str	r2, [sp, #28]
  337f58:	9105      	str	r1, [sp, #20]
  337f5a:	50c1      	str	r1, [r0, r3]
  337f5c:	2388      	movs	r3, #136
  337f5e:	58c5      	ldr	r5, [r0, r3]
  337f60:	1c04      	adds	r4, r0, #0
  337f62:	2100      	movs	r1, #0
  337f64:	6aeb      	ldr	r3, [r5, #44]
  337f66:	2600      	movs	r6, #0
  337f68:	1c18      	adds	r0, r3, #0
  337f6a:	469a      	mov	sl, r3
  337f6c:	f746 ee38 	blx	27ebe0 <_stack+0x1febe0>
  337f70:	2800      	cmp	r0, #0
  337f72:	d000      	beq.n	337f76 <_ZN4Boat12UpdatePhysicEf+0x36>
  337f74:	2601      	movs	r6, #1
  337f76:	0636      	lsls	r6, r6, #24
  337f78:	0e36      	lsrs	r6, r6, #24
  337f7a:	2e00      	cmp	r6, #0
  337f7c:	d000      	beq.n	337f80 <_ZN4Boat12UpdatePhysicEf+0x40>
  337f7e:	e31e      	b.n	3385be <_ZN4Boat12UpdatePhysicEf+0x67e>
  337f80:	6f68      	ldr	r0, [r5, #116]
  337f82:	4680      	mov	r8, r0
  337f84:	4640      	mov	r0, r8
  337f86:	2100      	movs	r1, #0
  337f88:	2700      	movs	r7, #0
  337f8a:	f746 ee2a 	blx	27ebe0 <_stack+0x1febe0>
  337f8e:	2800      	cmp	r0, #0
  337f90:	d000      	beq.n	337f94 <_ZN4Boat12UpdatePhysicEf+0x54>
  337f92:	2701      	movs	r7, #1
  337f94:	063f      	lsls	r7, r7, #24
  337f96:	0e3f      	lsrs	r7, r7, #24
  337f98:	2f00      	cmp	r7, #0
  337f9a:	d016      	beq.n	337fca <_ZN4Boat12UpdatePhysicEf+0x8a>
  337f9c:	1c2b      	adds	r3, r5, #0
  337f9e:	3390      	adds	r3, #144
  337fa0:	6ad8      	ldr	r0, [r3, #44]
  337fa2:	2100      	movs	r1, #0
  337fa4:	f746 ee1c 	blx	27ebe0 <_stack+0x1febe0>
  337fa8:	2800      	cmp	r0, #0
  337faa:	d00e      	beq.n	337fca <_ZN4Boat12UpdatePhysicEf+0x8a>
  337fac:	4650      	mov	r0, sl
  337fae:	2100      	movs	r1, #0
  337fb0:	f746 ec42 	blx	27e838 <_stack+0x1fe838>
  337fb4:	2800      	cmp	r0, #0
  337fb6:	d008      	beq.n	337fca <_ZN4Boat12UpdatePhysicEf+0x8a>
  337fb8:	1c2b      	adds	r3, r5, #0
  337fba:	33d8      	adds	r3, #216
  337fbc:	6ad8      	ldr	r0, [r3, #44]
  337fbe:	2100      	movs	r1, #0
  337fc0:	f746 ec3a 	blx	27e838 <_stack+0x1fe838>
  337fc4:	2800      	cmp	r0, #0
  337fc6:	d000      	beq.n	337fca <_ZN4Boat12UpdatePhysicEf+0x8a>
  337fc8:	e315      	b.n	3385f6 <_ZN4Boat12UpdatePhysicEf+0x6b6>
  337fca:	2e00      	cmp	r6, #0
  337fcc:	d016      	beq.n	337ffc <_ZN4Boat12UpdatePhysicEf+0xbc>
  337fce:	1c2b      	adds	r3, r5, #0
  337fd0:	3390      	adds	r3, #144
  337fd2:	6ad8      	ldr	r0, [r3, #44]
  337fd4:	2100      	movs	r1, #0
  337fd6:	f746 ee04 	blx	27ebe0 <_stack+0x1febe0>
  337fda:	2800      	cmp	r0, #0
  337fdc:	d00e      	beq.n	337ffc <_ZN4Boat12UpdatePhysicEf+0xbc>
  337fde:	1c2b      	adds	r3, r5, #0
  337fe0:	33d8      	adds	r3, #216
  337fe2:	6ad8      	ldr	r0, [r3, #44]
  337fe4:	2100      	movs	r1, #0
  337fe6:	f746 ec28 	blx	27e838 <_stack+0x1fe838>
  337fea:	2800      	cmp	r0, #0
  337fec:	d006      	beq.n	337ffc <_ZN4Boat12UpdatePhysicEf+0xbc>
  337fee:	4640      	mov	r0, r8
  337ff0:	2100      	movs	r1, #0
  337ff2:	f746 ec22 	blx	27e838 <_stack+0x1fe838>
  337ff6:	2800      	cmp	r0, #0
  337ff8:	d000      	beq.n	337ffc <_ZN4Boat12UpdatePhysicEf+0xbc>
  337ffa:	e2fc      	b.n	3385f6 <_ZN4Boat12UpdatePhysicEf+0x6b6>
  337ffc:	2f00      	cmp	r7, #0
  337ffe:	d015      	beq.n	33802c <_ZN4Boat12UpdatePhysicEf+0xec>
  338000:	1c2b      	adds	r3, r5, #0
  338002:	33d8      	adds	r3, #216
  338004:	6ad8      	ldr	r0, [r3, #44]
  338006:	2100      	movs	r1, #0
  338008:	f746 edea 	blx	27ebe0 <_stack+0x1febe0>
  33800c:	2800      	cmp	r0, #0
  33800e:	d00d      	beq.n	33802c <_ZN4Boat12UpdatePhysicEf+0xec>
  338010:	3590      	adds	r5, #144
  338012:	6ae8      	ldr	r0, [r5, #44]
  338014:	2100      	movs	r1, #0
  338016:	f746 ec10 	blx	27e838 <_stack+0x1fe838>
  33801a:	2800      	cmp	r0, #0
  33801c:	d006      	beq.n	33802c <_ZN4Boat12UpdatePhysicEf+0xec>
  33801e:	4650      	mov	r0, sl
  338020:	2100      	movs	r1, #0
  338022:	f746 ec0a 	blx	27e838 <_stack+0x1fe838>
  338026:	2800      	cmp	r0, #0
  338028:	d000      	beq.n	33802c <_ZN4Boat12UpdatePhysicEf+0xec>
  33802a:	e2e4      	b.n	3385f6 <_ZN4Boat12UpdatePhysicEf+0x6b6>
  33802c:	23f5      	movs	r3, #245
  33802e:	009b      	lsls	r3, r3, #2
  338030:	58e0      	ldr	r0, [r4, r3]
  338032:	49b5      	ldr	r1, [pc, #724]	(338308 <_ZN4Boat12UpdatePhysicEf+0x3c8>)
  338034:	f746 ec00 	blx	27e838 <_stack+0x1fe838>
  338038:	2800      	cmp	r0, #0
  33803a:	d100      	bne.n	33803e <_ZN4Boat12UpdatePhysicEf+0xfe>
  33803c:	e2db      	b.n	3385f6 <_ZN4Boat12UpdatePhysicEf+0x6b6>
  33803e:	23ff      	movs	r3, #255
  338040:	009b      	lsls	r3, r3, #2
  338042:	58e5      	ldr	r5, [r4, r3]
  338044:	9805      	ldr	r0, [sp, #20]
  338046:	49b1      	ldr	r1, [pc, #708]	(33830c <_ZN4Boat12UpdatePhysicEf+0x3cc>)
  338048:	f747 e8a0 	blx	27f18c <_stack+0x1ff18c>
  33804c:	1c29      	adds	r1, r5, #0
  33804e:	f746 efc6 	blx	27efdc <_stack+0x1fefdc>
  338052:	25ff      	movs	r5, #255
  338054:	00ad      	lsls	r5, r5, #2
  338056:	2600      	movs	r6, #0
  338058:	5160      	str	r0, [r4, r5]
  33805a:	1c31      	adds	r1, r6, #0
  33805c:	f746 edc0 	blx	27ebe0 <_stack+0x1febe0>
  338060:	2800      	cmp	r0, #0
  338062:	d001      	beq.n	338068 <_ZN4Boat12UpdatePhysicEf+0x128>
  338064:	f000 ff71 	bl	338f4a <_ZN4Boat12UpdatePhysicEf+0x100a>
  338068:	2384      	movs	r3, #132
  33806a:	58e3      	ldr	r3, [r4, r3]
  33806c:	2b00      	cmp	r3, #0
  33806e:	dd64      	ble.n	33813a <_ZN4Boat12UpdatePhysicEf+0x1fa>
  338070:	2688      	movs	r6, #136
  338072:	2700      	movs	r7, #0
  338074:	2084      	movs	r0, #132
  338076:	46b1      	mov	r9, r6
  338078:	46b8      	mov	r8, r7
  33807a:	4683      	mov	fp, r0
  33807c:	1c26      	adds	r6, r4, #0
  33807e:	6930      	ldr	r0, [r6, #16]
  338080:	6803      	ldr	r3, [r0, #0]
  338082:	6b9b      	ldr	r3, [r3, #56]
  338084:	4798      	blx	r3
  338086:	4649      	mov	r1, r9
  338088:	5875      	ldr	r5, [r6, r1]
  33808a:	1c04      	adds	r4, r0, #0
  33808c:	6821      	ldr	r1, [r4, #0]
  33808e:	19ed      	adds	r5, r5, r7
  338090:	69a8      	ldr	r0, [r5, #24]
  338092:	f747 e87c 	blx	27f18c <_stack+0x1ff18c>
  338096:	6921      	ldr	r1, [r4, #16]
  338098:	4682      	mov	sl, r0
  33809a:	69e8      	ldr	r0, [r5, #28]
  33809c:	f747 e876 	blx	27f18c <_stack+0x1ff18c>
  3380a0:	1c01      	adds	r1, r0, #0
  3380a2:	4650      	mov	r0, sl
  3380a4:	f746 ef9a 	blx	27efdc <_stack+0x1fefdc>
  3380a8:	6a21      	ldr	r1, [r4, #32]
  3380aa:	4682      	mov	sl, r0
  3380ac:	6a28      	ldr	r0, [r5, #32]
  3380ae:	f747 e86e 	blx	27f18c <_stack+0x1ff18c>
  3380b2:	1c01      	adds	r1, r0, #0
  3380b4:	4650      	mov	r0, sl
  3380b6:	f746 ef92 	blx	27efdc <_stack+0x1fefdc>
  3380ba:	6b21      	ldr	r1, [r4, #48]
  3380bc:	f746 ef8e 	blx	27efdc <_stack+0x1fefdc>
  3380c0:	60e8      	str	r0, [r5, #12]
  3380c2:	6861      	ldr	r1, [r4, #4]
  3380c4:	69a8      	ldr	r0, [r5, #24]
  3380c6:	f747 e862 	blx	27f18c <_stack+0x1ff18c>
  3380ca:	6961      	ldr	r1, [r4, #20]
  3380cc:	4682      	mov	sl, r0
  3380ce:	69e8      	ldr	r0, [r5, #28]
  3380d0:	f747 e85c 	blx	27f18c <_stack+0x1ff18c>
  3380d4:	1c01      	adds	r1, r0, #0
  3380d6:	4650      	mov	r0, sl
  3380d8:	f746 ef80 	blx	27efdc <_stack+0x1fefdc>
  3380dc:	6a61      	ldr	r1, [r4, #36]
  3380de:	4682      	mov	sl, r0
  3380e0:	6a28      	ldr	r0, [r5, #32]
  3380e2:	f747 e854 	blx	27f18c <_stack+0x1ff18c>
  3380e6:	1c01      	adds	r1, r0, #0
  3380e8:	4650      	mov	r0, sl
  3380ea:	f746 ef78 	blx	27efdc <_stack+0x1fefdc>
  3380ee:	6b61      	ldr	r1, [r4, #52]
  3380f0:	f746 ef74 	blx	27efdc <_stack+0x1fefdc>
  3380f4:	6128      	str	r0, [r5, #16]
  3380f6:	68a1      	ldr	r1, [r4, #8]
  3380f8:	69a8      	ldr	r0, [r5, #24]
  3380fa:	f747 e848 	blx	27f18c <_stack+0x1ff18c>
  3380fe:	69a1      	ldr	r1, [r4, #24]
  338100:	4682      	mov	sl, r0
  338102:	69e8      	ldr	r0, [r5, #28]
  338104:	f747 e842 	blx	27f18c <_stack+0x1ff18c>
  338108:	1c01      	adds	r1, r0, #0
  33810a:	4650      	mov	r0, sl
  33810c:	f746 ef66 	blx	27efdc <_stack+0x1fefdc>
  338110:	6aa1      	ldr	r1, [r4, #40]
  338112:	4682      	mov	sl, r0
  338114:	6a28      	ldr	r0, [r5, #32]
  338116:	f747 e83a 	blx	27f18c <_stack+0x1ff18c>
  33811a:	1c01      	adds	r1, r0, #0
  33811c:	4650      	mov	r0, sl
  33811e:	f746 ef5e 	blx	27efdc <_stack+0x1fefdc>
  338122:	6ba1      	ldr	r1, [r4, #56]
  338124:	f746 ef5a 	blx	27efdc <_stack+0x1fefdc>
  338128:	6168      	str	r0, [r5, #20]
  33812a:	4658      	mov	r0, fp
  33812c:	5833      	ldr	r3, [r6, r0]
  33812e:	2201      	movs	r2, #1
  338130:	4490      	add	r8, r2
  338132:	3748      	adds	r7, #72
  338134:	4543      	cmp	r3, r8
  338136:	dca2      	bgt.n	33807e <_ZN4Boat12UpdatePhysicEf+0x13e>
  338138:	1c34      	adds	r4, r6, #0
  33813a:	23a0      	movs	r3, #160
  33813c:	009b      	lsls	r3, r3, #2
  33813e:	58e3      	ldr	r3, [r4, r3]
  338140:	2b00      	cmp	r3, #0
  338142:	d101      	bne.n	338148 <_ZN4Boat12UpdatePhysicEf+0x208>
  338144:	f001 f929 	bl	33939a <_ZN4Boat12UpdatePhysicEf+0x145a>
  338148:	4b71      	ldr	r3, [pc, #452]	(338310 <_ZN4Boat12UpdatePhysicEf+0x3d0>)
  33814a:	58e3      	ldr	r3, [r4, r3]
  33814c:	2b00      	cmp	r3, #0
  33814e:	d00a      	beq.n	338166 <_ZN4Boat12UpdatePhysicEf+0x226>
  338150:	2389      	movs	r3, #137
  338152:	00db      	lsls	r3, r3, #3
  338154:	58e3      	ldr	r3, [r4, r3]
  338156:	2b03      	cmp	r3, #3
  338158:	d101      	bne.n	33815e <_ZN4Boat12UpdatePhysicEf+0x21e>
  33815a:	f001 f92d 	bl	3393b8 <_ZN4Boat12UpdatePhysicEf+0x1478>
  33815e:	2b01      	cmp	r3, #1
  338160:	d101      	bne.n	338166 <_ZN4Boat12UpdatePhysicEf+0x226>
  338162:	f000 ff2c 	bl	338fbe <_ZN4Boat12UpdatePhysicEf+0x107e>
  338166:	239a      	movs	r3, #154
  338168:	009b      	lsls	r3, r3, #2
  33816a:	58e5      	ldr	r5, [r4, r3]
  33816c:	4969      	ldr	r1, [pc, #420]	(338314 <_ZN4Boat12UpdatePhysicEf+0x3d4>)
  33816e:	1c28      	adds	r0, r5, #0
  338170:	f747 e80c 	blx	27f18c <_stack+0x1ff18c>
  338174:	1c06      	adds	r6, r0, #0
  338176:	f746 ed40 	blx	27ebf8 <_stack+0x1febf8>
  33817a:	4682      	mov	sl, r0
  33817c:	1c30      	adds	r0, r6, #0
  33817e:	f746 eece 	blx	27ef1c <_stack+0x1fef1c>
  338182:	4965      	ldr	r1, [pc, #404]	(338318 <_ZN4Boat12UpdatePhysicEf+0x3d8>)
  338184:	1c06      	adds	r6, r0, #0
  338186:	1c28      	adds	r0, r5, #0
  338188:	f747 e800 	blx	27f18c <_stack+0x1ff18c>
  33818c:	1c05      	adds	r5, r0, #0
  33818e:	f746 ed34 	blx	27ebf8 <_stack+0x1febf8>
  338192:	4680      	mov	r8, r0
  338194:	1c28      	adds	r0, r5, #0
  338196:	f746 eec2 	blx	27ef1c <_stack+0x1fef1c>
  33819a:	2194      	movs	r1, #148
  33819c:	008a      	lsls	r2, r1, #2
  33819e:	58a5      	ldr	r5, [r4, r2]
  3381a0:	1c07      	adds	r7, r0, #0
  3381a2:	4650      	mov	r0, sl
  3381a4:	68e9      	ldr	r1, [r5, #12]
  3381a6:	4693      	mov	fp, r2
  3381a8:	f746 eff0 	blx	27f18c <_stack+0x1ff18c>
  3381ac:	6969      	ldr	r1, [r5, #20]
  3381ae:	4681      	mov	r9, r0
  3381b0:	1c30      	adds	r0, r6, #0
  3381b2:	f746 efec 	blx	27f18c <_stack+0x1ff18c>
  3381b6:	1c01      	adds	r1, r0, #0
  3381b8:	4648      	mov	r0, r9
  3381ba:	f746 ef10 	blx	27efdc <_stack+0x1fefdc>
  3381be:	900a      	str	r0, [sp, #40]
  3381c0:	692b      	ldr	r3, [r5, #16]
  3381c2:	4650      	mov	r0, sl
  3381c4:	1c19      	adds	r1, r3, #0
  3381c6:	4699      	mov	r9, r3
  3381c8:	f746 efe0 	blx	27f18c <_stack+0x1ff18c>
  3381cc:	69a9      	ldr	r1, [r5, #24]
  3381ce:	4682      	mov	sl, r0
  3381d0:	1c30      	adds	r0, r6, #0
  3381d2:	f746 efdc 	blx	27f18c <_stack+0x1ff18c>
  3381d6:	1c01      	adds	r1, r0, #0
  3381d8:	4650      	mov	r0, sl
  3381da:	f746 ef00 	blx	27efdc <_stack+0x1fefdc>
  3381de:	900b      	str	r0, [sp, #44]
  3381e0:	68e9      	ldr	r1, [r5, #12]
  3381e2:	4640      	mov	r0, r8
  3381e4:	f746 efd2 	blx	27f18c <_stack+0x1ff18c>
  3381e8:	6969      	ldr	r1, [r5, #20]
  3381ea:	1c06      	adds	r6, r0, #0
  3381ec:	1c38      	adds	r0, r7, #0
  3381ee:	f746 efce 	blx	27f18c <_stack+0x1ff18c>
  3381f2:	1c01      	adds	r1, r0, #0
  3381f4:	1c30      	adds	r0, r6, #0
  3381f6:	f746 eef2 	blx	27efdc <_stack+0x1fefdc>
  3381fa:	4649      	mov	r1, r9
  3381fc:	9008      	str	r0, [sp, #32]
  3381fe:	4640      	mov	r0, r8
  338200:	f746 efc4 	blx	27f18c <_stack+0x1ff18c>
  338204:	69a9      	ldr	r1, [r5, #24]
  338206:	1c06      	adds	r6, r0, #0
  338208:	1c38      	adds	r0, r7, #0
  33820a:	f746 efc0 	blx	27f18c <_stack+0x1ff18c>
  33820e:	1c01      	adds	r1, r0, #0
  338210:	1c30      	adds	r0, r6, #0
  338212:	f746 eee4 	blx	27efdc <_stack+0x1fefdc>
  338216:	2388      	movs	r3, #136
  338218:	900c      	str	r0, [sp, #48]
  33821a:	58e6      	ldr	r6, [r4, r3]
  33821c:	1c37      	adds	r7, r6, #0
  33821e:	3748      	adds	r7, #72
  338220:	68f9      	ldr	r1, [r7, #12]
  338222:	68f0      	ldr	r0, [r6, #12]
  338224:	f746 eeda 	blx	27efdc <_stack+0x1fefdc>
  338228:	21fc      	movs	r1, #252
  33822a:	0589      	lsls	r1, r1, #22
  33822c:	f746 efae 	blx	27f18c <_stack+0x1ff18c>
  338230:	493a      	ldr	r1, [pc, #232]	(33831c <_ZN4Boat12UpdatePhysicEf+0x3dc>)
  338232:	f746 ef40 	blx	27f0b4 <_stack+0x1ff0b4>
  338236:	6939      	ldr	r1, [r7, #16]
  338238:	4680      	mov	r8, r0
  33823a:	6930      	ldr	r0, [r6, #16]
  33823c:	f746 eece 	blx	27efdc <_stack+0x1fefdc>
  338240:	21fc      	movs	r1, #252
  338242:	0589      	lsls	r1, r1, #22
  338244:	f746 efa2 	blx	27f18c <_stack+0x1ff18c>
  338248:	4934      	ldr	r1, [pc, #208]	(33831c <_ZN4Boat12UpdatePhysicEf+0x3dc>)
  33824a:	f746 ef34 	blx	27f0b4 <_stack+0x1ff0b4>
  33824e:	6ae9      	ldr	r1, [r5, #44]
  338250:	1c07      	adds	r7, r0, #0
  338252:	4640      	mov	r0, r8
  338254:	f746 eb26 	blx	27e8a4 <_stack+0x1fe8a4>
  338258:	6b29      	ldr	r1, [r5, #48]
  33825a:	4682      	mov	sl, r0
  33825c:	1c38      	adds	r0, r7, #0
  33825e:	f746 eb22 	blx	27e8a4 <_stack+0x1fe8a4>
  338262:	6ca9      	ldr	r1, [r5, #72]
  338264:	4688      	mov	r8, r1
  338266:	2180      	movs	r1, #128
  338268:	0609      	lsls	r1, r1, #24
  33826a:	4488      	add	r8, r1
  33826c:	4641      	mov	r1, r8
  33826e:	f746 ef8e 	blx	27f18c <_stack+0x1ff18c>
  338272:	4651      	mov	r1, sl
  338274:	4681      	mov	r9, r0
  338276:	6ca8      	ldr	r0, [r5, #72]
  338278:	f746 ef88 	blx	27f18c <_stack+0x1ff18c>
  33827c:	6c29      	ldr	r1, [r5, #64]
  33827e:	1c07      	adds	r7, r0, #0
  338280:	4648      	mov	r0, r9
  338282:	f746 eeac 	blx	27efdc <_stack+0x1fefdc>
  338286:	900e      	str	r0, [sp, #56]
  338288:	6c6a      	ldr	r2, [r5, #68]
  33828a:	1c38      	adds	r0, r7, #0
  33828c:	1c37      	adds	r7, r6, #0
  33828e:	1c11      	adds	r1, r2, #0
  338290:	4691      	mov	r9, r2
  338292:	f746 eea4 	blx	27efdc <_stack+0x1fefdc>
  338296:	3790      	adds	r7, #144
  338298:	900d      	str	r0, [sp, #52]
  33829a:	36d8      	adds	r6, #216
  33829c:	68f1      	ldr	r1, [r6, #12]
  33829e:	68f8      	ldr	r0, [r7, #12]
  3382a0:	f746 ee9c 	blx	27efdc <_stack+0x1fefdc>
  3382a4:	21fc      	movs	r1, #252
  3382a6:	0589      	lsls	r1, r1, #22
  3382a8:	f746 ef70 	blx	27f18c <_stack+0x1ff18c>
  3382ac:	491b      	ldr	r1, [pc, #108]	(33831c <_ZN4Boat12UpdatePhysicEf+0x3dc>)
  3382ae:	f746 ef02 	blx	27f0b4 <_stack+0x1ff0b4>
  3382b2:	6931      	ldr	r1, [r6, #16]
  3382b4:	4682      	mov	sl, r0
  3382b6:	6938      	ldr	r0, [r7, #16]
  3382b8:	f746 ee90 	blx	27efdc <_stack+0x1fefdc>
  3382bc:	21fc      	movs	r1, #252
  3382be:	0589      	lsls	r1, r1, #22
  3382c0:	f746 ef64 	blx	27f18c <_stack+0x1ff18c>
  3382c4:	4915      	ldr	r1, [pc, #84]	(33831c <_ZN4Boat12UpdatePhysicEf+0x3dc>)
  3382c6:	f746 eef6 	blx	27f0b4 <_stack+0x1ff0b4>
  3382ca:	6ae9      	ldr	r1, [r5, #44]
  3382cc:	1c06      	adds	r6, r0, #0
  3382ce:	4650      	mov	r0, sl
  3382d0:	f746 eae8 	blx	27e8a4 <_stack+0x1fe8a4>
  3382d4:	6b29      	ldr	r1, [r5, #48]
  3382d6:	1c07      	adds	r7, r0, #0
  3382d8:	1c30      	adds	r0, r6, #0
  3382da:	f746 eae4 	blx	27e8a4 <_stack+0x1fe8a4>
  3382de:	1c01      	adds	r1, r0, #0
  3382e0:	4640      	mov	r0, r8
  3382e2:	f746 ef54 	blx	27f18c <_stack+0x1ff18c>
  3382e6:	1c39      	adds	r1, r7, #0
  3382e8:	1c06      	adds	r6, r0, #0
  3382ea:	6ca8      	ldr	r0, [r5, #72]
  3382ec:	f746 ef4e 	blx	27f18c <_stack+0x1ff18c>
  3382f0:	1c31      	adds	r1, r6, #0
  3382f2:	1c07      	adds	r7, r0, #0
  3382f4:	6c28      	ldr	r0, [r5, #64]
  3382f6:	f746 ee72 	blx	27efdc <_stack+0x1fefdc>
  3382fa:	1c39      	adds	r1, r7, #0
  3382fc:	4682      	mov	sl, r0
  3382fe:	4648      	mov	r0, r9
  338300:	e00e      	b.n	338320 <_ZN4Boat12UpdatePhysicEf+0x3e0>
  338302:	46c0      	nop			(mov r8, r8)
  338304:	0033bc30 	.word	0x0033bc30
  338308:	3c23d70a 	.word	0x3c23d70a
  33830c:	c47a0000 	.word	0xc47a0000
  338310:	00000424 	.word	0x00000424
  338314:	3e99999a 	.word	0x3e99999a
  338318:	bf333333 	.word	0xbf333333
  33831c:	42c80000 	.word	0x42c80000
  338320:	f746 ee5c 	blxcs	27efdc <_stack+0x1fefdc>	; unpredictable branch in IT block
  338324:	23a0      	movcc	r3, #160
  338326:	009b      	lsls	r3, r3, #2
  338328:	1c07      	adds	r7, r0, #0
  33832a:	58e0      	ldr	r0, [r4, r3]
  33832c:	2800      	cmp	r0, #0
  33832e:	d100      	bne.n	338332 <_ZN4Boat12UpdatePhysicEf+0x3f2>
  338330:	e178      	b.n	338624 <_ZN4Boat12UpdatePhysicEf+0x6e4>
  338332:	f7d4 f89d 	bl	30c470 <_ZNK9Character15isCurrentPlayerEv>
  338336:	2800      	cmp	r0, #0
  338338:	d000      	beq.n	33833c <_ZN4Boat12UpdatePhysicEf+0x3fc>
  33833a:	e171      	b.n	338620 <_ZN4Boat12UpdatePhysicEf+0x6e0>
  33833c:	2398      	movs	r3, #152
  33833e:	58e0      	ldr	r0, [r4, r3]
  338340:	f746 ea6e 	blx	27e820 <_stack+0x1fe820>
  338344:	990e      	ldr	r1, [sp, #56]
  338346:	1c06      	adds	r6, r0, #0
  338348:	980a      	ldr	r0, [sp, #40]
  33834a:	f746 ef20 	blx	27f18c <_stack+0x1ff18c>
  33834e:	990d      	ldr	r1, [sp, #52]
  338350:	1c05      	adds	r5, r0, #0
  338352:	980b      	ldr	r0, [sp, #44]
  338354:	f746 ef1a 	blx	27f18c <_stack+0x1ff18c>
  338358:	1c01      	adds	r1, r0, #0
  33835a:	1c28      	adds	r0, r5, #0
  33835c:	f746 ee3e 	blx	27efdc <_stack+0x1fefdc>
  338360:	21bf      	movs	r1, #191
  338362:	0609      	lsls	r1, r1, #24
  338364:	f746 ef12 	blx	27f18c <_stack+0x1ff18c>
  338368:	1c31      	adds	r1, r6, #0
  33836a:	f746 ef10 	blx	27f18c <_stack+0x1ff18c>
  33836e:	49a7      	ldr	r1, [pc, #668]	(33860c <_ZN4Boat12UpdatePhysicEf+0x6cc>)
  338370:	f746 ef0c 	blx	27f18c <_stack+0x1ff18c>
  338374:	990a      	ldr	r1, [sp, #40]
  338376:	1c05      	adds	r5, r0, #0
  338378:	f746 ef08 	blx	27f18c <_stack+0x1ff18c>
  33837c:	990b      	ldr	r1, [sp, #44]
  33837e:	900a      	str	r0, [sp, #40]
  338380:	1c28      	adds	r0, r5, #0
  338382:	f746 ef04 	blx	27f18c <_stack+0x1ff18c>
  338386:	4651      	mov	r1, sl
  338388:	900b      	str	r0, [sp, #44]
  33838a:	9808      	ldr	r0, [sp, #32]
  33838c:	f746 eefe 	blx	27f18c <_stack+0x1ff18c>
  338390:	1c39      	adds	r1, r7, #0
  338392:	1c05      	adds	r5, r0, #0
  338394:	980c      	ldr	r0, [sp, #48]
  338396:	f746 eefa 	blx	27f18c <_stack+0x1ff18c>
  33839a:	1c01      	adds	r1, r0, #0
  33839c:	1c28      	adds	r0, r5, #0
  33839e:	f746 ee1e 	blx	27efdc <_stack+0x1fefdc>
  3383a2:	21bf      	movs	r1, #191
  3383a4:	0609      	lsls	r1, r1, #24
  3383a6:	f746 eef2 	blx	27f18c <_stack+0x1ff18c>
  3383aa:	1c01      	adds	r1, r0, #0
  3383ac:	1c30      	adds	r0, r6, #0
  3383ae:	f746 eeee 	blx	27f18c <_stack+0x1ff18c>
  3383b2:	4996      	ldr	r1, [pc, #600]	(33860c <_ZN4Boat12UpdatePhysicEf+0x6cc>)
  3383b4:	f746 eeea 	blx	27f18c <_stack+0x1ff18c>
  3383b8:	9908      	ldr	r1, [sp, #32]
  3383ba:	1c05      	adds	r5, r0, #0
  3383bc:	f746 eee6 	blx	27f18c <_stack+0x1ff18c>
  3383c0:	990c      	ldr	r1, [sp, #48]
  3383c2:	9003      	str	r0, [sp, #12]
  3383c4:	1c28      	adds	r0, r5, #0
  3383c6:	f746 eee2 	blx	27f18c <_stack+0x1ff18c>
  3383ca:	4b91      	ldr	r3, [pc, #580]	(338610 <_ZN4Boat12UpdatePhysicEf+0x6d0>)
  3383cc:	9006      	str	r0, [sp, #24]
  3383ce:	465e      	mov	r6, fp
  3383d0:	5ce3      	ldrb	r3, [r4, r3]
  3383d2:	59a5      	ldr	r5, [r4, r6]
  3383d4:	2b00      	cmp	r3, #0
  3383d6:	d000      	beq.n	3383da <_ZN4Boat12UpdatePhysicEf+0x49a>
  3383d8:	e16f      	b.n	3386ba <_ZN4Boat12UpdatePhysicEf+0x77a>
  3383da:	2300      	movs	r3, #0
  3383dc:	9302      	str	r3, [sp, #8]
  3383de:	9304      	str	r3, [sp, #16]
  3383e0:	696b      	ldr	r3, [r5, #20]
  3383e2:	2680      	movs	r6, #128
  3383e4:	0636      	lsls	r6, r6, #24
  3383e6:	18f6      	adds	r6, r6, r3
  3383e8:	69ab      	ldr	r3, [r5, #24]
  3383ea:	2080      	movs	r0, #128
  3383ec:	0600      	lsls	r0, r0, #24
  3383ee:	18c0      	adds	r0, r0, r3
  3383f0:	23d6      	movs	r3, #214
  3383f2:	005b      	lsls	r3, r3, #1
  3383f4:	58e1      	ldr	r1, [r4, r3]
  3383f6:	46b2      	mov	sl, r6
  3383f8:	25b6      	movs	r5, #182
  3383fa:	26b4      	movs	r6, #180
  3383fc:	4652      	mov	r2, sl
  3383fe:	006d      	lsls	r5, r5, #1
  338400:	0076      	lsls	r6, r6, #1
  338402:	51a2      	str	r2, [r4, r6]
  338404:	4680      	mov	r8, r0
  338406:	5160      	str	r0, [r4, r5]
  338408:	1c08      	adds	r0, r1, #0
  33840a:	f746 ede8 	blx	27efdc <_stack+0x1fefdc>
  33840e:	4651      	mov	r1, sl
  338410:	1c07      	adds	r7, r0, #0
  338412:	f746 eebc 	blx	27f18c <_stack+0x1ff18c>
  338416:	4641      	mov	r1, r8
  338418:	51a0      	str	r0, [r4, r6]
  33841a:	1c38      	adds	r0, r7, #0
  33841c:	f746 eeb6 	blx	27f18c <_stack+0x1ff18c>
  338420:	69a3      	ldr	r3, [r4, #24]
  338422:	5160      	str	r0, [r4, r5]
  338424:	219c      	movs	r1, #156
  338426:	6b1b      	ldr	r3, [r3, #48]
  338428:	20d0      	movs	r0, #208
  33842a:	0040      	lsls	r0, r0, #1
  33842c:	1c1e      	adds	r6, r3, #0
  33842e:	0089      	lsls	r1, r1, #2
  338430:	22d0      	movs	r2, #208
  338432:	181f      	adds	r7, r3, r0
  338434:	36d0      	adds	r6, #208
  338436:	18c9      	adds	r1, r1, r3
  338438:	0092      	lsls	r2, r2, #2
  33843a:	4688      	mov	r8, r1
  33843c:	18d2      	adds	r2, r2, r3
  33843e:	6af9      	ldr	r1, [r7, #44]
  338440:	6af0      	ldr	r0, [r6, #44]
  338442:	4692      	mov	sl, r2
  338444:	f746 edca 	blx	27efdc <_stack+0x1fefdc>
  338448:	4643      	mov	r3, r8
  33844a:	6ad9      	ldr	r1, [r3, #44]
  33844c:	f746 edc6 	blx	27efdc <_stack+0x1fefdc>
  338450:	4652      	mov	r2, sl
  338452:	6ad1      	ldr	r1, [r2, #44]
  338454:	f746 edc2 	blx	27efdc <_stack+0x1fefdc>
  338458:	21fa      	movs	r1, #250
  33845a:	0589      	lsls	r1, r1, #22
  33845c:	f746 ee96 	blx	27f18c <_stack+0x1ff18c>
  338460:	6b39      	ldr	r1, [r7, #48]
  338462:	4681      	mov	r9, r0
  338464:	6b30      	ldr	r0, [r6, #48]
  338466:	f746 edba 	blx	27efdc <_stack+0x1fefdc>
  33846a:	4643      	mov	r3, r8
  33846c:	6b19      	ldr	r1, [r3, #48]
  33846e:	f746 edb6 	blx	27efdc <_stack+0x1fefdc>
  338472:	4652      	mov	r2, sl
  338474:	6b11      	ldr	r1, [r2, #48]
  338476:	f746 edb2 	blx	27efdc <_stack+0x1fefdc>
  33847a:	21fa      	movs	r1, #250
  33847c:	0589      	lsls	r1, r1, #22
  33847e:	f746 ee86 	blx	27f18c <_stack+0x1ff18c>
  338482:	6ab9      	ldr	r1, [r7, #40]
  338484:	4683      	mov	fp, r0
  338486:	6ab0      	ldr	r0, [r6, #40]
  338488:	f746 eda8 	blx	27efdc <_stack+0x1fefdc>
  33848c:	4643      	mov	r3, r8
  33848e:	6a99      	ldr	r1, [r3, #40]
  338490:	4656      	mov	r6, sl
  338492:	f746 eda4 	blx	27efdc <_stack+0x1fefdc>
  338496:	6ab1      	ldr	r1, [r6, #40]
  338498:	f746 eda0 	blx	27efdc <_stack+0x1fefdc>
  33849c:	21fa      	movs	r1, #250
  33849e:	0589      	lsls	r1, r1, #22
  3384a0:	f746 ee74 	blx	27f18c <_stack+0x1ff18c>
  3384a4:	ad22      	add	r5, sp, #136
  3384a6:	4659      	mov	r1, fp
  3384a8:	9022      	str	r0, [sp, #136]
  3384aa:	4648      	mov	r0, r9
  3384ac:	6068      	str	r0, [r5, #4]
  3384ae:	60a9      	str	r1, [r5, #8]
  3384b0:	1c28      	adds	r0, r5, #0
  3384b2:	f757 fce1 	bl	28fe78 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  3384b6:	2398      	movs	r3, #152
  3384b8:	58e0      	ldr	r0, [r4, r3]
  3384ba:	f746 e9b2 	blx	27e820 <_stack+0x1fe820>
  3384be:	4955      	ldr	r1, [pc, #340]	(338614 <_ZN4Boat12UpdatePhysicEf+0x6d4>)
  3384c0:	f746 ee64 	blx	27f18c <_stack+0x1ff18c>
  3384c4:	9a22      	ldr	r2, [sp, #136]
  3384c6:	686b      	ldr	r3, [r5, #4]
  3384c8:	1c07      	adds	r7, r0, #0
  3384ca:	2100      	movs	r1, #0
  3384cc:	1c10      	adds	r0, r2, #0
  3384ce:	469a      	mov	sl, r3
  3384d0:	4690      	mov	r8, r2
  3384d2:	f746 ee5c 	blx	27f18c <_stack+0x1ff18c>
  3384d6:	68ae      	ldr	r6, [r5, #8]
  3384d8:	2100      	movs	r1, #0
  3384da:	46b1      	mov	r9, r6
  3384dc:	1c06      	adds	r6, r0, #0
  3384de:	4650      	mov	r0, sl
  3384e0:	f746 ee54 	blx	27f18c <_stack+0x1ff18c>
  3384e4:	1c01      	adds	r1, r0, #0
  3384e6:	1c30      	adds	r0, r6, #0
  3384e8:	f746 ed78 	blx	27efdc <_stack+0x1fefdc>
  3384ec:	4649      	mov	r1, r9
  3384ee:	1c06      	adds	r6, r0, #0
  3384f0:	1c38      	adds	r0, r7, #0
  3384f2:	f746 ee4c 	blx	27f18c <_stack+0x1ff18c>
  3384f6:	1c01      	adds	r1, r0, #0
  3384f8:	1c30      	adds	r0, r6, #0
  3384fa:	f746 ed70 	blx	27efdc <_stack+0x1fefdc>
  3384fe:	1c06      	adds	r6, r0, #0
  338500:	1c31      	adds	r1, r6, #0
  338502:	4640      	mov	r0, r8
  338504:	f746 ee42 	blx	27f18c <_stack+0x1ff18c>
  338508:	1c31      	adds	r1, r6, #0
  33850a:	9022      	str	r0, [sp, #136]
  33850c:	4650      	mov	r0, sl
  33850e:	f746 ee3e 	blx	27f18c <_stack+0x1ff18c>
  338512:	1c31      	adds	r1, r6, #0
  338514:	6068      	str	r0, [r5, #4]
  338516:	4648      	mov	r0, r9
  338518:	f746 ee38 	blx	27f18c <_stack+0x1ff18c>
  33851c:	4b3e      	ldr	r3, [pc, #248]	(338618 <_ZN4Boat12UpdatePhysicEf+0x6d8>)
  33851e:	60a8      	str	r0, [r5, #8]
  338520:	5ce2      	ldrb	r2, [r4, r3]
  338522:	2301      	movs	r3, #1
  338524:	4013      	ands	r3, r2
  338526:	d106      	bne.n	338536 <_ZN4Boat12UpdatePhysicEf+0x5f6>
  338528:	22c0      	movs	r2, #192
  33852a:	0052      	lsls	r2, r2, #1
  33852c:	58a2      	ldr	r2, [r4, r2]
  33852e:	0690      	lsls	r0, r2, #26
  338530:	d401      	bmi.n	338536 <_ZN4Boat12UpdatePhysicEf+0x5f6>
  338532:	f000 fd77 	bl	339024 <_ZN4Boat12UpdatePhysicEf+0x10e4>
  338536:	2b00      	cmp	r3, #0
  338538:	d100      	bne.n	33853c <_ZN4Boat12UpdatePhysicEf+0x5fc>
  33853a:	e166      	b.n	33880a <_ZN4Boat12UpdatePhysicEf+0x8ca>
  33853c:	2384      	movs	r3, #132
  33853e:	58e3      	ldr	r3, [r4, r3]
  338540:	2700      	movs	r7, #0
  338542:	4698      	mov	r8, r3
  338544:	2b00      	cmp	r3, #0
  338546:	dd15      	ble.n	338574 <_ZN4Boat12UpdatePhysicEf+0x634>
  338548:	2388      	movs	r3, #136
  33854a:	58e5      	ldr	r5, [r4, r3]
  33854c:	1c23      	adds	r3, r4, #0
  33854e:	2600      	movs	r6, #0
  338550:	4644      	mov	r4, r8
  338552:	3524      	adds	r5, #36
  338554:	4698      	mov	r8, r3
  338556:	7c2b      	ldrb	r3, [r5, #16]
  338558:	2b00      	cmp	r3, #0
  33855a:	d105      	bne.n	338568 <_ZN4Boat12UpdatePhysicEf+0x628>
  33855c:	6828      	ldr	r0, [r5, #0]
  33855e:	2100      	movs	r1, #0
  338560:	f746 eb3e 	blx	27ebe0 <_stack+0x1febe0>
  338564:	2800      	cmp	r0, #0
  338566:	d000      	beq.n	33856a <_ZN4Boat12UpdatePhysicEf+0x62a>
  338568:	3701      	adds	r7, #1
  33856a:	3601      	adds	r6, #1
  33856c:	3548      	adds	r5, #72
  33856e:	42a6      	cmp	r6, r4
  338570:	d1f1      	bne.n	338556 <_ZN4Boat12UpdatePhysicEf+0x616>
  338572:	4644      	mov	r4, r8
  338574:	1c38      	adds	r0, r7, #0
  338576:	f746 ec0c 	blx	27ed90 <_stack+0x1fed90>
  33857a:	21fa      	movs	r1, #250
  33857c:	0589      	lsls	r1, r1, #22
  33857e:	f746 ee06 	blx	27f18c <_stack+0x1ff18c>
  338582:	1c01      	adds	r1, r0, #0
  338584:	9805      	ldr	r0, [sp, #20]
  338586:	f746 ee02 	blx	27f18c <_stack+0x1ff18c>
  33858a:	4924      	ldr	r1, [pc, #144]	(33861c <_ZN4Boat12UpdatePhysicEf+0x6dc>)
  33858c:	f746 edfe 	blx	27f18c <_stack+0x1ff18c>
  338590:	21fe      	movs	r1, #254
  338592:	0589      	lsls	r1, r1, #22
  338594:	f746 ed22 	blx	27efdc <_stack+0x1fefdc>
  338598:	21fe      	movs	r1, #254
  33859a:	0589      	lsls	r1, r1, #22
  33859c:	1c07      	adds	r7, r0, #0
  33859e:	f746 eb20 	blx	27ebe0 <_stack+0x1febe0>
  3385a2:	2800      	cmp	r0, #0
  3385a4:	d100      	bne.n	3385a8 <_ZN4Boat12UpdatePhysicEf+0x668>
  3385a6:	e0f9      	b.n	33879c <_ZN4Boat12UpdatePhysicEf+0x85c>
  3385a8:	1c38      	adds	r0, r7, #0
  3385aa:	2100      	movs	r1, #0
  3385ac:	f746 eb18 	blx	27ebe0 <_stack+0x1febe0>
  3385b0:	46b8      	mov	r8, r7
  3385b2:	2800      	cmp	r0, #0
  3385b4:	d100      	bne.n	3385b8 <_ZN4Boat12UpdatePhysicEf+0x678>
  3385b6:	e0f4      	b.n	3387a2 <_ZN4Boat12UpdatePhysicEf+0x862>
  3385b8:	2700      	movs	r7, #0
  3385ba:	46b8      	mov	r8, r7
  3385bc:	e0f1      	b.n	3387a2 <_ZN4Boat12UpdatePhysicEf+0x862>
  3385be:	1c2b      	adds	r3, r5, #0
  3385c0:	33d8      	adds	r3, #216
  3385c2:	6ad8      	ldr	r0, [r3, #44]
  3385c4:	2100      	movs	r1, #0
  3385c6:	f746 eb0c 	blx	27ebe0 <_stack+0x1febe0>
  3385ca:	2800      	cmp	r0, #0
  3385cc:	d101      	bne.n	3385d2 <_ZN4Boat12UpdatePhysicEf+0x692>
  3385ce:	f000 fcd2 	bl	338f76 <_ZN4Boat12UpdatePhysicEf+0x1036>
  3385d2:	6f6a      	ldr	r2, [r5, #116]
  3385d4:	2100      	movs	r1, #0
  3385d6:	1c10      	adds	r0, r2, #0
  3385d8:	4690      	mov	r8, r2
  3385da:	f746 e92e 	blx	27e838 <_stack+0x1fe838>
  3385de:	2800      	cmp	r0, #0
  3385e0:	d100      	bne.n	3385e4 <_ZN4Boat12UpdatePhysicEf+0x6a4>
  3385e2:	e4cf      	b.n	337f84 <_ZN4Boat12UpdatePhysicEf+0x44>
  3385e4:	1c2b      	adds	r3, r5, #0
  3385e6:	3390      	adds	r3, #144
  3385e8:	6ad8      	ldr	r0, [r3, #44]
  3385ea:	2100      	movs	r1, #0
  3385ec:	f746 e924 	blx	27e838 <_stack+0x1fe838>
  3385f0:	2800      	cmp	r0, #0
  3385f2:	d100      	bne.n	3385f6 <_ZN4Boat12UpdatePhysicEf+0x6b6>
  3385f4:	e4c6      	b.n	337f84 <_ZN4Boat12UpdatePhysicEf+0x44>
  3385f6:	23ff      	movs	r3, #255
  3385f8:	009b      	lsls	r3, r3, #2
  3385fa:	58e5      	ldr	r5, [r4, r3]
  3385fc:	2100      	movs	r1, #0
  3385fe:	1c28      	adds	r0, r5, #0
  338600:	f746 e91a 	blx	27e838 <_stack+0x1fe838>
  338604:	2800      	cmp	r0, #0
  338606:	d100      	bne.n	33860a <_ZN4Boat12UpdatePhysicEf+0x6ca>
  338608:	e597      	b.n	33813a <_ZN4Boat12UpdatePhysicEf+0x1fa>
  33860a:	e51b      	b.n	338044 <_ZN4Boat12UpdatePhysicEf+0x104>
  33860c:	3e19999a 	.word	0x3e19999a
  338610:	000001a9 	.word	0x000001a9
  338614:	411ccccd 	.word	0x411ccccd
  338618:	00000225 	.word	0x00000225
  33861c:	bfc00000 	.word	0xbfc00000
  338620:	465b      	mov	r3, fp
  338622:	58e5      	ldr	r5, [r4, r3]
  338624:	2398      	movs	r3, #152
  338626:	58e0      	ldr	r0, [r4, r3]
  338628:	f746 e8fa 	blx	27e820 <_stack+0x1fe820>
  33862c:	990e      	ldr	r1, [sp, #56]
  33862e:	4680      	mov	r8, r0
  338630:	980a      	ldr	r0, [sp, #40]
  338632:	f746 edac 	blx	27f18c <_stack+0x1ff18c>
  338636:	990d      	ldr	r1, [sp, #52]
  338638:	1c06      	adds	r6, r0, #0
  33863a:	980b      	ldr	r0, [sp, #44]
  33863c:	f746 eda6 	blx	27f18c <_stack+0x1ff18c>
  338640:	1c01      	adds	r1, r0, #0
  338642:	1c30      	adds	r0, r6, #0
  338644:	f746 ecca 	blx	27efdc <_stack+0x1fefdc>
  338648:	49cf      	ldr	r1, [pc, #828]	(338988 <_ZN4Boat12UpdatePhysicEf+0xa48>)
  33864a:	f746 eda0 	blx	27f18c <_stack+0x1ff18c>
  33864e:	4641      	mov	r1, r8
  338650:	f746 ed9c 	blx	27f18c <_stack+0x1ff18c>
  338654:	49cd      	ldr	r1, [pc, #820]	(33898c <_ZN4Boat12UpdatePhysicEf+0xa4c>)
  338656:	f746 ed9a 	blx	27f18c <_stack+0x1ff18c>
  33865a:	990a      	ldr	r1, [sp, #40]
  33865c:	1c06      	adds	r6, r0, #0
  33865e:	f746 ed96 	blx	27f18c <_stack+0x1ff18c>
  338662:	990b      	ldr	r1, [sp, #44]
  338664:	900a      	str	r0, [sp, #40]
  338666:	1c30      	adds	r0, r6, #0
  338668:	f746 ed90 	blx	27f18c <_stack+0x1ff18c>
  33866c:	4651      	mov	r1, sl
  33866e:	900b      	str	r0, [sp, #44]
  338670:	9808      	ldr	r0, [sp, #32]
  338672:	f746 ed8c 	blx	27f18c <_stack+0x1ff18c>
  338676:	1c39      	adds	r1, r7, #0
  338678:	1c06      	adds	r6, r0, #0
  33867a:	980c      	ldr	r0, [sp, #48]
  33867c:	f746 ed86 	blx	27f18c <_stack+0x1ff18c>
  338680:	1c01      	adds	r1, r0, #0
  338682:	1c30      	adds	r0, r6, #0
  338684:	f746 ecaa 	blx	27efdc <_stack+0x1fefdc>
  338688:	49bf      	ldr	r1, [pc, #764]	(338988 <_ZN4Boat12UpdatePhysicEf+0xa48>)
  33868a:	f746 ed80 	blx	27f18c <_stack+0x1ff18c>
  33868e:	1c01      	adds	r1, r0, #0
  338690:	4640      	mov	r0, r8
  338692:	f746 ed7c 	blx	27f18c <_stack+0x1ff18c>
  338696:	49bd      	ldr	r1, [pc, #756]	(33898c <_ZN4Boat12UpdatePhysicEf+0xa4c>)
  338698:	f746 ed78 	blx	27f18c <_stack+0x1ff18c>
  33869c:	9908      	ldr	r1, [sp, #32]
  33869e:	1c06      	adds	r6, r0, #0
  3386a0:	f746 ed74 	blx	27f18c <_stack+0x1ff18c>
  3386a4:	990c      	ldr	r1, [sp, #48]
  3386a6:	9003      	str	r0, [sp, #12]
  3386a8:	1c30      	adds	r0, r6, #0
  3386aa:	f746 ed70 	blx	27f18c <_stack+0x1ff18c>
  3386ae:	4bb8      	ldr	r3, [pc, #736]	(338990 <_ZN4Boat12UpdatePhysicEf+0xa50>)
  3386b0:	9006      	str	r0, [sp, #24]
  3386b2:	5ce3      	ldrb	r3, [r4, r3]
  3386b4:	2b00      	cmp	r3, #0
  3386b6:	d100      	bne.n	3386ba <_ZN4Boat12UpdatePhysicEf+0x77a>
  3386b8:	e68f      	b.n	3383da <_ZN4Boat12UpdatePhysicEf+0x49a>
  3386ba:	23f5      	movs	r3, #245
  3386bc:	009b      	lsls	r3, r3, #2
  3386be:	21fc      	movs	r1, #252
  3386c0:	58e0      	ldr	r0, [r4, r3]
  3386c2:	0589      	lsls	r1, r1, #22
  3386c4:	f746 e8b8 	blx	27e838 <_stack+0x1fe838>
  3386c8:	2800      	cmp	r0, #0
  3386ca:	d100      	bne.n	3386ce <_ZN4Boat12UpdatePhysicEf+0x78e>
  3386cc:	e685      	b.n	3383da <_ZN4Boat12UpdatePhysicEf+0x49a>
  3386ce:	2388      	movs	r3, #136
  3386d0:	58e7      	ldr	r7, [r4, r3]
  3386d2:	1c3e      	adds	r6, r7, #0
  3386d4:	3690      	adds	r6, #144
  3386d6:	37d8      	adds	r7, #216
  3386d8:	68f9      	ldr	r1, [r7, #12]
  3386da:	68f0      	ldr	r0, [r6, #12]
  3386dc:	f746 ec7e 	blx	27efdc <_stack+0x1fefdc>
  3386e0:	21fc      	movs	r1, #252
  3386e2:	0589      	lsls	r1, r1, #22
  3386e4:	f746 ed52 	blx	27f18c <_stack+0x1ff18c>
  3386e8:	49aa      	ldr	r1, [pc, #680]	(338994 <_ZN4Boat12UpdatePhysicEf+0xa54>)
  3386ea:	f746 ece4 	blx	27f0b4 <_stack+0x1ff0b4>
  3386ee:	6939      	ldr	r1, [r7, #16]
  3386f0:	4680      	mov	r8, r0
  3386f2:	6930      	ldr	r0, [r6, #16]
  3386f4:	f746 ec72 	blx	27efdc <_stack+0x1fefdc>
  3386f8:	21fc      	movs	r1, #252
  3386fa:	0589      	lsls	r1, r1, #22
  3386fc:	f746 ed46 	blx	27f18c <_stack+0x1ff18c>
  338700:	49a4      	ldr	r1, [pc, #656]	(338994 <_ZN4Boat12UpdatePhysicEf+0xa54>)
  338702:	f746 ecd8 	blx	27f0b4 <_stack+0x1ff0b4>
  338706:	1c06      	adds	r6, r0, #0
  338708:	6ca8      	ldr	r0, [r5, #72]
  33870a:	6ae9      	ldr	r1, [r5, #44]
  33870c:	4682      	mov	sl, r0
  33870e:	4640      	mov	r0, r8
  338710:	f746 e8c8 	blx	27e8a4 <_stack+0x1fe8a4>
  338714:	6b29      	ldr	r1, [r5, #48]
  338716:	1c07      	adds	r7, r0, #0
  338718:	1c30      	adds	r0, r6, #0
  33871a:	f746 e8c4 	blx	27e8a4 <_stack+0x1fe8a4>
  33871e:	2280      	movs	r2, #128
  338720:	0612      	lsls	r2, r2, #24
  338722:	1c11      	adds	r1, r2, #0
  338724:	4451      	add	r1, sl
  338726:	f746 ed32 	blx	27f18c <_stack+0x1ff18c>
  33872a:	1c39      	adds	r1, r7, #0
  33872c:	1c06      	adds	r6, r0, #0
  33872e:	4650      	mov	r0, sl
  338730:	f746 ed2c 	blx	27f18c <_stack+0x1ff18c>
  338734:	6c29      	ldr	r1, [r5, #64]
  338736:	1c07      	adds	r7, r0, #0
  338738:	1c30      	adds	r0, r6, #0
  33873a:	f746 ec50 	blx	27efdc <_stack+0x1fefdc>
  33873e:	9002      	str	r0, [sp, #8]
  338740:	6c69      	ldr	r1, [r5, #68]
  338742:	1c38      	adds	r0, r7, #0
  338744:	f746 ec4a 	blx	27efdc <_stack+0x1fefdc>
  338748:	9004      	str	r0, [sp, #16]
  33874a:	9802      	ldr	r0, [sp, #8]
  33874c:	1c01      	adds	r1, r0, #0
  33874e:	f746 ed1e 	blx	27f18c <_stack+0x1ff18c>
  338752:	1c05      	adds	r5, r0, #0
  338754:	9804      	ldr	r0, [sp, #16]
  338756:	1c01      	adds	r1, r0, #0
  338758:	f746 ed18 	blx	27f18c <_stack+0x1ff18c>
  33875c:	1c01      	adds	r1, r0, #0
  33875e:	1c28      	adds	r0, r5, #0
  338760:	f746 ec3c 	blx	27efdc <_stack+0x1fefdc>
  338764:	f745 efa8 	blx	27e6b8 <_stack+0x1fe6b8>
  338768:	2100      	movs	r1, #0
  33876a:	1c05      	adds	r5, r0, #0
  33876c:	f745 ef08 	blx	27e580 <_stack+0x1fe580>
  338770:	2800      	cmp	r0, #0
  338772:	d10f      	bne.n	338794 <_ZN4Boat12UpdatePhysicEf+0x854>
  338774:	23ac      	movs	r3, #172
  338776:	58e0      	ldr	r0, [r4, r3]
  338778:	1c29      	adds	r1, r5, #0
  33877a:	f746 ec9c 	blx	27f0b4 <_stack+0x1ff0b4>
  33877e:	1c05      	adds	r5, r0, #0
  338780:	1c29      	adds	r1, r5, #0
  338782:	9802      	ldr	r0, [sp, #8]
  338784:	f746 ed02 	blx	27f18c <_stack+0x1ff18c>
  338788:	1c29      	adds	r1, r5, #0
  33878a:	9002      	str	r0, [sp, #8]
  33878c:	9804      	ldr	r0, [sp, #16]
  33878e:	f746 ecfe 	blx	27f18c <_stack+0x1ff18c>
  338792:	9004      	str	r0, [sp, #16]
  338794:	2394      	movs	r3, #148
  338796:	009b      	lsls	r3, r3, #2
  338798:	58e5      	ldr	r5, [r4, r3]
  33879a:	e621      	b.n	3383e0 <_ZN4Boat12UpdatePhysicEf+0x4a0>
  33879c:	27fe      	movs	r7, #254
  33879e:	05bf      	lsls	r7, r7, #22
  3387a0:	46b8      	mov	r8, r7
  3387a2:	2594      	movs	r5, #148
  3387a4:	00ad      	lsls	r5, r5, #2
  3387a6:	5966      	ldr	r6, [r4, r5]
  3387a8:	1c39      	adds	r1, r7, #0
  3387aa:	6c33      	ldr	r3, [r6, #64]
  3387ac:	6c70      	ldr	r0, [r6, #68]
  3387ae:	469a      	mov	sl, r3
  3387b0:	f746 ecec 	blx	27f18c <_stack+0x1ff18c>
  3387b4:	1c39      	adds	r1, r7, #0
  3387b6:	6470      	str	r0, [r6, #68]
  3387b8:	4650      	mov	r0, sl
  3387ba:	f746 ece8 	blx	27f18c <_stack+0x1ff18c>
  3387be:	6430      	str	r0, [r6, #64]
  3387c0:	5966      	ldr	r6, [r4, r5]
  3387c2:	4641      	mov	r1, r8
  3387c4:	6cb0      	ldr	r0, [r6, #72]
  3387c6:	f746 ece2 	blx	27f18c <_stack+0x1ff18c>
  3387ca:	64b0      	str	r0, [r6, #72]
  3387cc:	5965      	ldr	r5, [r4, r5]
  3387ce:	6c29      	ldr	r1, [r5, #64]
  3387d0:	6c6e      	ldr	r6, [r5, #68]
  3387d2:	1c08      	adds	r0, r1, #0
  3387d4:	f746 ecda 	blx	27f18c <_stack+0x1ff18c>
  3387d8:	1c31      	adds	r1, r6, #0
  3387da:	1c07      	adds	r7, r0, #0
  3387dc:	1c30      	adds	r0, r6, #0
  3387de:	f746 ecd6 	blx	27f18c <_stack+0x1ff18c>
  3387e2:	1c01      	adds	r1, r0, #0
  3387e4:	1c38      	adds	r0, r7, #0
  3387e6:	f746 ebfa 	blx	27efdc <_stack+0x1fefdc>
  3387ea:	6ca9      	ldr	r1, [r5, #72]
  3387ec:	f746 ebf6 	blx	27efdc <_stack+0x1fefdc>
  3387f0:	4969      	ldr	r1, [pc, #420]	(338998 <_ZN4Boat12UpdatePhysicEf+0xa58>)
  3387f2:	f746 e9f6 	blx	27ebe0 <_stack+0x1febe0>
  3387f6:	2800      	cmp	r0, #0
  3387f8:	d007      	beq.n	33880a <_ZN4Boat12UpdatePhysicEf+0x8ca>
  3387fa:	6822      	ldr	r2, [r4, #0]
  3387fc:	23a4      	movs	r3, #164
  3387fe:	1c20      	adds	r0, r4, #0
  338800:	58d3      	ldr	r3, [r2, r3]
  338802:	4798      	blx	r3
  338804:	4b65      	ldr	r3, [pc, #404]	(33899c <_ZN4Boat12UpdatePhysicEf+0xa5c>)
  338806:	2200      	movs	r2, #0
  338808:	54e2      	strb	r2, [r4, r3]
  33880a:	2384      	movs	r3, #132
  33880c:	58e3      	ldr	r3, [r4, r3]
  33880e:	4864      	ldr	r0, [pc, #400]	(3389a0 <_ZN4Boat12UpdatePhysicEf+0xa60>)
  338810:	2294      	movs	r2, #148
  338812:	4698      	mov	r8, r3
  338814:	2188      	movs	r1, #136
  338816:	0093      	lsls	r3, r2, #2
  338818:	2700      	movs	r7, #0
  33881a:	26d0      	movs	r6, #208
  33881c:	2500      	movs	r5, #0
  33881e:	4682      	mov	sl, r0
  338820:	4689      	mov	r9, r1
  338822:	469b      	mov	fp, r3
  338824:	e001      	b.n	33882a <_ZN4Boat12UpdatePhysicEf+0x8ea>
  338826:	36d0      	adds	r6, #208
  338828:	3748      	adds	r7, #72
  33882a:	4545      	cmp	r5, r8
  33882c:	da27      	bge.n	33887e <_ZN4Boat12UpdatePhysicEf+0x93e>
  33882e:	69a3      	ldr	r3, [r4, #24]
  338830:	9907      	ldr	r1, [sp, #28]
  338832:	3501      	adds	r5, #1
  338834:	6b1b      	ldr	r3, [r3, #48]
  338836:	199b      	adds	r3, r3, r6
  338838:	8818      	ldrh	r0, [r3, #0]
  33883a:	4684      	mov	ip, r0
  33883c:	4650      	mov	r0, sl
  33883e:	580a      	ldr	r2, [r1, r0]
  338840:	6812      	ldr	r2, [r2, #0]
  338842:	4594      	cmp	ip, r2
  338844:	d1ef      	bne.n	338826 <_ZN4Boat12UpdatePhysicEf+0x8e6>
  338846:	4649      	mov	r1, r9
  338848:	5862      	ldr	r2, [r4, r1]
  33884a:	19d2      	adds	r2, r2, r7
  33884c:	3234      	adds	r2, #52
  33884e:	7812      	ldrb	r2, [r2, #0]
  338850:	2a00      	cmp	r2, #0
  338852:	d0e8      	beq.n	338826 <_ZN4Boat12UpdatePhysicEf+0x8e6>
  338854:	6a9a      	ldr	r2, [r3, #40]
  338856:	9204      	str	r2, [sp, #16]
  338858:	6ad9      	ldr	r1, [r3, #44]
  33885a:	465b      	mov	r3, fp
  33885c:	58e3      	ldr	r3, [r4, r3]
  33885e:	6c58      	ldr	r0, [r3, #68]
  338860:	4698      	mov	r8, r3
  338862:	f746 ebbc 	blx	27efdc <_stack+0x1fefdc>
  338866:	4641      	mov	r1, r8
  338868:	6448      	str	r0, [r1, #68]
  33886a:	6c08      	ldr	r0, [r1, #64]
  33886c:	9904      	ldr	r1, [sp, #16]
  33886e:	f746 ebb6 	blx	27efdc <_stack+0x1fefdc>
  338872:	4642      	mov	r2, r8
  338874:	6410      	str	r0, [r2, #64]
  338876:	2384      	movs	r3, #132
  338878:	58e3      	ldr	r3, [r4, r3]
  33887a:	4698      	mov	r8, r3
  33887c:	e7d3      	b.n	338826 <_ZN4Boat12UpdatePhysicEf+0x8e6>
  33887e:	4b47      	ldr	r3, [pc, #284]	(33899c <_ZN4Boat12UpdatePhysicEf+0xa5c>)
  338880:	5ce3      	ldrb	r3, [r4, r3]
  338882:	07de      	lsls	r6, r3, #31
  338884:	d44f      	bmi.n	338926 <_ZN4Boat12UpdatePhysicEf+0x9e6>
  338886:	23a0      	movs	r3, #160
  338888:	009b      	lsls	r3, r3, #2
  33888a:	58e0      	ldr	r0, [r4, r3]
  33888c:	25bc      	movs	r5, #188
  33888e:	006d      	lsls	r5, r5, #1
  338890:	5966      	ldr	r6, [r4, r5]
  338892:	2800      	cmp	r0, #0
  338894:	d100      	bne.n	338898 <_ZN4Boat12UpdatePhysicEf+0x958>
  338896:	e378      	b.n	338f8a <_ZN4Boat12UpdatePhysicEf+0x104a>
  338898:	f7d3 fdea 	bl	30c470 <_ZNK9Character15isCurrentPlayerEv>
  33889c:	2800      	cmp	r0, #0
  33889e:	d100      	bne.n	3388a2 <_ZN4Boat12UpdatePhysicEf+0x962>
  3388a0:	e373      	b.n	338f8a <_ZN4Boat12UpdatePhysicEf+0x104a>
  3388a2:	5965      	ldr	r5, [r4, r5]
  3388a4:	2100      	movs	r1, #0
  3388a6:	1c28      	adds	r0, r5, #0
  3388a8:	f745 ee6a 	blx	27e580 <_stack+0x1fe580>
  3388ac:	2800      	cmp	r0, #0
  3388ae:	d101      	bne.n	3388b4 <_ZN4Boat12UpdatePhysicEf+0x974>
  3388b0:	f000 fd88 	bl	3393c4 <_ZN4Boat12UpdatePhysicEf+0x1484>
  3388b4:	2500      	movs	r5, #0
  3388b6:	23a0      	movs	r3, #160
  3388b8:	58e0      	ldr	r0, [r4, r3]
  3388ba:	493a      	ldr	r1, [pc, #232]	(3389a4 <_ZN4Boat12UpdatePhysicEf+0xa64>)
  3388bc:	f746 ec66 	blx	27f18c <_stack+0x1ff18c>
  3388c0:	1c01      	adds	r1, r0, #0
  3388c2:	1c28      	adds	r0, r5, #0
  3388c4:	f746 ec62 	blx	27f18c <_stack+0x1ff18c>
  3388c8:	23ba      	movs	r3, #186
  3388ca:	005b      	lsls	r3, r3, #1
  3388cc:	5ce3      	ldrb	r3, [r4, r3]
  3388ce:	2b00      	cmp	r3, #0
  3388d0:	d001      	beq.n	3388d6 <_ZN4Boat12UpdatePhysicEf+0x996>
  3388d2:	f000 fd73 	bl	3393bc <_ZN4Boat12UpdatePhysicEf+0x147c>
  3388d6:	4934      	ldr	r1, [pc, #208]	(3389a8 <_ZN4Boat12UpdatePhysicEf+0xa68>)
  3388d8:	f746 ec58 	blx	27f18c <_stack+0x1ff18c>
  3388dc:	22f5      	movs	r2, #245
  3388de:	23a8      	movs	r3, #168
  3388e0:	0092      	lsls	r2, r2, #2
  3388e2:	009b      	lsls	r3, r3, #2
  3388e4:	58e1      	ldr	r1, [r4, r3]
  3388e6:	1c05      	adds	r5, r0, #0
  3388e8:	58a0      	ldr	r0, [r4, r2]
  3388ea:	f746 ebe4 	blx	27f0b4 <_stack+0x1ff0b4>
  3388ee:	2384      	movs	r3, #132
  3388f0:	005b      	lsls	r3, r3, #1
  3388f2:	58e1      	ldr	r1, [r4, r3]
  3388f4:	f746 ec4a 	blx	27f18c <_stack+0x1ff18c>
  3388f8:	1c01      	adds	r1, r0, #0
  3388fa:	20fe      	movs	r0, #254
  3388fc:	0580      	lsls	r0, r0, #22
  3388fe:	f745 efd2 	blx	27e8a4 <_stack+0x1fe8a4>
  338902:	1c01      	adds	r1, r0, #0
  338904:	1c28      	adds	r0, r5, #0
  338906:	f746 ec42 	blx	27f18c <_stack+0x1ff18c>
  33890a:	2386      	movs	r3, #134
  33890c:	005b      	lsls	r3, r3, #1
  33890e:	58e1      	ldr	r1, [r4, r3]
  338910:	f746 ec3c 	blx	27f18c <_stack+0x1ff18c>
  338914:	2180      	movs	r1, #128
  338916:	239a      	movs	r3, #154
  338918:	0609      	lsls	r1, r1, #24
  33891a:	009b      	lsls	r3, r3, #2
  33891c:	1840      	adds	r0, r0, r1
  33891e:	50e0      	str	r0, [r4, r3]
  338920:	2384      	movs	r3, #132
  338922:	58e3      	ldr	r3, [r4, r3]
  338924:	4698      	mov	r8, r3
  338926:	229a      	movs	r2, #154
  338928:	2394      	movs	r3, #148
  33892a:	0052      	lsls	r2, r2, #1
  33892c:	005b      	lsls	r3, r3, #1
  33892e:	58e1      	ldr	r1, [r4, r3]
  338930:	58a0      	ldr	r0, [r4, r2]
  338932:	f745 efb8 	blx	27e8a4 <_stack+0x1fe8a4>
  338936:	229c      	movs	r2, #156
  338938:	2396      	movs	r3, #150
  33893a:	900c      	str	r0, [sp, #48]
  33893c:	0052      	lsls	r2, r2, #1
  33893e:	005b      	lsls	r3, r3, #1
  338940:	58e1      	ldr	r1, [r4, r3]
  338942:	58a0      	ldr	r0, [r4, r2]
  338944:	f745 efae 	blx	27e8a4 <_stack+0x1fe8a4>
  338948:	229e      	movs	r2, #158
  33894a:	2398      	movs	r3, #152
  33894c:	900a      	str	r0, [sp, #40]
  33894e:	0052      	lsls	r2, r2, #1
  338950:	005b      	lsls	r3, r3, #1
  338952:	58a0      	ldr	r0, [r4, r2]
  338954:	58e1      	ldr	r1, [r4, r3]
  338956:	f745 efa6 	blx	27e8a4 <_stack+0x1fe8a4>
  33895a:	4642      	mov	r2, r8
  33895c:	900b      	str	r0, [sp, #44]
  33895e:	2a00      	cmp	r2, #0
  338960:	dc00      	bgt.n	338964 <_ZN4Boat12UpdatePhysicEf+0xa24>
  338962:	e0c7      	b.n	338af4 <_ZN4Boat12UpdatePhysicEf+0xbb4>
  338964:	4911      	ldr	r1, [pc, #68]	(3389ac <_ZN4Boat12UpdatePhysicEf+0xa6c>)
  338966:	9805      	ldr	r0, [sp, #20]
  338968:	f746 ec10 	blx	27f18c <_stack+0x1ff18c>
  33896c:	22d4      	movs	r2, #212
  33896e:	9008      	str	r0, [sp, #32]
  338970:	23d0      	movs	r3, #208
  338972:	2601      	movs	r6, #1
  338974:	2000      	movs	r0, #0
  338976:	2100      	movs	r1, #0
  338978:	0052      	lsls	r2, r2, #1
  33897a:	4699      	mov	r9, r3
  33897c:	46b2      	mov	sl, r6
  33897e:	4680      	mov	r8, r0
  338980:	9104      	str	r1, [sp, #16]
  338982:	2788      	movs	r7, #136
  338984:	9206      	str	r2, [sp, #24]
  338986:	e039      	b.n	3389fc <_ZN4Boat12UpdatePhysicEf+0xabc>
  338988:	bf99999a 	.word	0xbf99999a
  33898c:	3e19999a 	.word	0x3e19999a
  338990:	000001a9 	.word	0x000001a9
  338994:	42c80000 	.word	0x42c80000
  338998:	3a83126f 	.word	0x3a83126f
  33899c:	00000225 	.word	0x00000225
  3389a0:	000034bc 	.word	0x000034bc
  3389a4:	3c8efa35 	.word	0x3c8efa35
  3389a8:	bf800000 	.word	0xbf800000
  3389ac:	c4f52a8f 	.word	0xc4f52a8f
  3389b0:	22b8      	movs	r2, #184
  3389b2:	58a1      	ldr	r1, [r4, r2]
  3389b4:	f746 eb12 	blx	27efdc <_stack+0x1fefdc>
  3389b8:	59e6      	ldr	r6, [r4, r7]
  3389ba:	4446      	add	r6, r8
  3389bc:	6170      	str	r0, [r6, #20]
  3389be:	59e3      	ldr	r3, [r4, r7]
  3389c0:	2080      	movs	r0, #128
  3389c2:	0600      	lsls	r0, r0, #24
  3389c4:	1c01      	adds	r1, r0, #0
  3389c6:	2600      	movs	r6, #0
  3389c8:	4443      	add	r3, r8
  3389ca:	4459      	add	r1, fp
  3389cc:	631e      	str	r6, [r3, #48]
  3389ce:	9103      	str	r1, [sp, #12]
  3389d0:	59e5      	ldr	r5, [r4, r7]
  3389d2:	4445      	add	r5, r8
  3389d4:	6b2e      	ldr	r6, [r5, #48]
  3389d6:	9903      	ldr	r1, [sp, #12]
  3389d8:	4658      	mov	r0, fp
  3389da:	f746 eb00 	blx	27efdc <_stack+0x1fefdc>
  3389de:	1c31      	adds	r1, r6, #0
  3389e0:	f746 eafc 	blx	27efdc <_stack+0x1fefdc>
  3389e4:	2301      	movs	r3, #1
  3389e6:	6328      	str	r0, [r5, #48]
  3389e8:	2084      	movs	r0, #132
  3389ea:	449a      	add	sl, r3
  3389ec:	9902      	ldr	r1, [sp, #8]
  3389ee:	5823      	ldr	r3, [r4, r0]
  3389f0:	2248      	movs	r2, #72
  3389f2:	26d0      	movs	r6, #208
  3389f4:	4490      	add	r8, r2
  3389f6:	44b1      	add	r9, r6
  3389f8:	428b      	cmp	r3, r1
  3389fa:	dd7b      	ble.n	338af4 <_ZN4Boat12UpdatePhysicEf+0xbb4>
  3389fc:	69a6      	ldr	r6, [r4, #24]
  3389fe:	4653      	mov	r3, sl
  338a00:	9302      	str	r3, [sp, #8]
  338a02:	2e00      	cmp	r6, #0
  338a04:	d027      	beq.n	338a56 <_ZN4Boat12UpdatePhysicEf+0xb16>
  338a06:	6b35      	ldr	r5, [r6, #48]
  338a08:	2080      	movs	r0, #128
  338a0a:	0600      	lsls	r0, r0, #24
  338a0c:	444d      	add	r5, r9
  338a0e:	6aa9      	ldr	r1, [r5, #40]
  338a10:	1809      	adds	r1, r1, r0
  338a12:	980c      	ldr	r0, [sp, #48]
  338a14:	f746 ebba 	blx	27f18c <_stack+0x1ff18c>
  338a18:	6ae9      	ldr	r1, [r5, #44]
  338a1a:	2280      	movs	r2, #128
  338a1c:	0612      	lsls	r2, r2, #24
  338a1e:	1889      	adds	r1, r1, r2
  338a20:	4683      	mov	fp, r0
  338a22:	980a      	ldr	r0, [sp, #40]
  338a24:	f746 ebb2 	blx	27f18c <_stack+0x1ff18c>
  338a28:	1c01      	adds	r1, r0, #0
  338a2a:	4658      	mov	r0, fp
  338a2c:	f746 ead6 	blx	27efdc <_stack+0x1fefdc>
  338a30:	6b29      	ldr	r1, [r5, #48]
  338a32:	2380      	movs	r3, #128
  338a34:	061b      	lsls	r3, r3, #24
  338a36:	18c9      	adds	r1, r1, r3
  338a38:	4683      	mov	fp, r0
  338a3a:	980b      	ldr	r0, [sp, #44]
  338a3c:	f746 eba6 	blx	27f18c <_stack+0x1ff18c>
  338a40:	1c01      	adds	r1, r0, #0
  338a42:	4658      	mov	r0, fp
  338a44:	f746 eaca 	blx	27efdc <_stack+0x1fefdc>
  338a48:	49e1      	ldr	r1, [pc, #900]	(338dd0 <_ZN4Boat12UpdatePhysicEf+0xe90>)
  338a4a:	f746 eba0 	blx	27f18c <_stack+0x1ff18c>
  338a4e:	9905      	ldr	r1, [sp, #20]
  338a50:	f746 eb9c 	blx	27f18c <_stack+0x1ff18c>
  338a54:	9004      	str	r0, [sp, #16]
  338a56:	9904      	ldr	r1, [sp, #16]
  338a58:	9808      	ldr	r0, [sp, #32]
  338a5a:	f746 eac0 	blx	27efdc <_stack+0x1fefdc>
  338a5e:	59e1      	ldr	r1, [r4, r7]
  338a60:	4683      	mov	fp, r0
  338a62:	4441      	add	r1, r8
  338a64:	6948      	ldr	r0, [r1, #20]
  338a66:	310c      	adds	r1, #12
  338a68:	9003      	str	r0, [sp, #12]
  338a6a:	1c30      	adds	r0, r6, #0
  338a6c:	f76c ff2c 	bl	2a58c8 <_ZN16PhysicAttributes14GetWaterHeightERKN6glitch4core8vector3dIfEE>
  338a70:	9906      	ldr	r1, [sp, #24]
  338a72:	1c05      	adds	r5, r0, #0
  338a74:	5c63      	ldrb	r3, [r4, r1]
  338a76:	2b00      	cmp	r3, #0
  338a78:	d19a      	bne.n	3389b0 <_ZN4Boat12UpdatePhysicEf+0xa70>
  338a7a:	9803      	ldr	r0, [sp, #12]
  338a7c:	1c29      	adds	r1, r5, #0
  338a7e:	f746 e8b0 	blx	27ebe0 <_stack+0x1febe0>
  338a82:	2800      	cmp	r0, #0
  338a84:	d105      	bne.n	338a92 <_ZN4Boat12UpdatePhysicEf+0xb52>
  338a86:	59e5      	ldr	r5, [r4, r7]
  338a88:	2200      	movs	r2, #0
  338a8a:	4445      	add	r5, r8
  338a8c:	6b2e      	ldr	r6, [r5, #48]
  338a8e:	9203      	str	r2, [sp, #12]
  338a90:	e7a1      	b.n	3389d6 <_ZN4Boat12UpdatePhysicEf+0xa96>
  338a92:	2380      	movs	r3, #128
  338a94:	061b      	lsls	r3, r3, #24
  338a96:	1c29      	adds	r1, r5, #0
  338a98:	9803      	ldr	r0, [sp, #12]
  338a9a:	1c1e      	adds	r6, r3, #0
  338a9c:	f745 ef02 	blx	27e8a4 <_stack+0x1fe8a4>
  338aa0:	445e      	add	r6, fp
  338aa2:	1c01      	adds	r1, r0, #0
  338aa4:	1c30      	adds	r0, r6, #0
  338aa6:	26b8      	movs	r6, #184
  338aa8:	f746 eb70 	blx	27f18c <_stack+0x1ff18c>
  338aac:	59a1      	ldr	r1, [r4, r6]
  338aae:	f746 eb02 	blx	27f0b4 <_stack+0x1ff0b4>
  338ab2:	9003      	str	r0, [sp, #12]
  338ab4:	59e5      	ldr	r5, [r4, r7]
  338ab6:	49c7      	ldr	r1, [pc, #796]	(338dd4 <_ZN4Boat12UpdatePhysicEf+0xe94>)
  338ab8:	4445      	add	r5, r8
  338aba:	6b2e      	ldr	r6, [r5, #48]
  338abc:	1c30      	adds	r0, r6, #0
  338abe:	4008      	ands	r0, r1
  338ac0:	2100      	movs	r1, #0
  338ac2:	f745 eeba 	blx	27e838 <_stack+0x1fe838>
  338ac6:	2800      	cmp	r0, #0
  338ac8:	d085      	beq.n	3389d6 <_ZN4Boat12UpdatePhysicEf+0xa96>
  338aca:	49c3      	ldr	r1, [pc, #780]	(338dd8 <_ZN4Boat12UpdatePhysicEf+0xe98>)
  338acc:	9805      	ldr	r0, [sp, #20]
  338ace:	f746 eb5e 	blx	27f18c <_stack+0x1ff18c>
  338ad2:	2100      	movs	r1, #0
  338ad4:	900d      	str	r0, [sp, #52]
  338ad6:	1c30      	adds	r0, r6, #0
  338ad8:	f745 eeae 	blx	27e838 <_stack+0x1fe838>
  338adc:	2800      	cmp	r0, #0
  338ade:	d100      	bne.n	338ae2 <_ZN4Boat12UpdatePhysicEf+0xba2>
  338ae0:	e16c      	b.n	338dbc <_ZN4Boat12UpdatePhysicEf+0xe7c>
  338ae2:	1c30      	adds	r0, r6, #0
  338ae4:	990d      	ldr	r1, [sp, #52]
  338ae6:	f745 eede 	blx	27e8a4 <_stack+0x1fe8a4>
  338aea:	6328      	str	r0, [r5, #48]
  338aec:	59e5      	ldr	r5, [r4, r7]
  338aee:	4445      	add	r5, r8
  338af0:	6b2e      	ldr	r6, [r5, #48]
  338af2:	e770      	b.n	3389d6 <_ZN4Boat12UpdatePhysicEf+0xa96>
  338af4:	2388      	movs	r3, #136
  338af6:	58e5      	ldr	r5, [r4, r3]
  338af8:	2100      	movs	r1, #0
  338afa:	2700      	movs	r7, #0
  338afc:	6aaa      	ldr	r2, [r5, #40]
  338afe:	1c10      	adds	r0, r2, #0
  338b00:	4692      	mov	sl, r2
  338b02:	f746 e86e 	blx	27ebe0 <_stack+0x1febe0>
  338b06:	2800      	cmp	r0, #0
  338b08:	d000      	beq.n	338b0c <_ZN4Boat12UpdatePhysicEf+0xbcc>
  338b0a:	2701      	movs	r7, #1
  338b0c:	063f      	lsls	r7, r7, #24
  338b0e:	0e3f      	lsrs	r7, r7, #24
  338b10:	2f00      	cmp	r7, #0
  338b12:	d100      	bne.n	338b16 <_ZN4Boat12UpdatePhysicEf+0xbd6>
  338b14:	e164      	b.n	338de0 <_ZN4Boat12UpdatePhysicEf+0xea0>
  338b16:	1c2b      	adds	r3, r5, #0
  338b18:	33d8      	adds	r3, #216
  338b1a:	6a98      	ldr	r0, [r3, #40]
  338b1c:	2100      	movs	r1, #0
  338b1e:	f746 e860 	blx	27ebe0 <_stack+0x1febe0>
  338b22:	2800      	cmp	r0, #0
  338b24:	d100      	bne.n	338b28 <_ZN4Boat12UpdatePhysicEf+0xbe8>
  338b26:	e22a      	b.n	338f7e <_ZN4Boat12UpdatePhysicEf+0x103e>
  338b28:	2048      	movs	r0, #72
  338b2a:	1940      	adds	r0, r0, r5
  338b2c:	6a86      	ldr	r6, [r0, #40]
  338b2e:	4680      	mov	r8, r0
  338b30:	4681      	mov	r9, r0
  338b32:	2100      	movs	r1, #0
  338b34:	1c30      	adds	r0, r6, #0
  338b36:	f745 ee80 	blx	27e838 <_stack+0x1fe838>
  338b3a:	2800      	cmp	r0, #0
  338b3c:	d100      	bne.n	338b40 <_ZN4Boat12UpdatePhysicEf+0xc00>
  338b3e:	e154      	b.n	338dea <_ZN4Boat12UpdatePhysicEf+0xeaa>
  338b40:	1c2b      	adds	r3, r5, #0
  338b42:	3390      	adds	r3, #144
  338b44:	6a98      	ldr	r0, [r3, #40]
  338b46:	2100      	movs	r1, #0
  338b48:	f745 ee76 	blx	27e838 <_stack+0x1fe838>
  338b4c:	2800      	cmp	r0, #0
  338b4e:	d100      	bne.n	338b52 <_ZN4Boat12UpdatePhysicEf+0xc12>
  338b50:	e14b      	b.n	338dea <_ZN4Boat12UpdatePhysicEf+0xeaa>
  338b52:	2384      	movs	r3, #132
  338b54:	58e3      	ldr	r3, [r4, r3]
  338b56:	2b00      	cmp	r3, #0
  338b58:	dc01      	bgt.n	338b5e <_ZN4Boat12UpdatePhysicEf+0xc1e>
  338b5a:	f000 fdf9 	bl	339750 <_ZN4Boat12UpdatePhysicEf+0x1810>
  338b5e:	2200      	movs	r2, #0
  338b60:	2300      	movs	r3, #0
  338b62:	2100      	movs	r1, #0
  338b64:	2684      	movs	r6, #132
  338b66:	2788      	movs	r7, #136
  338b68:	1c28      	adds	r0, r5, #0
  338b6a:	e000      	b.n	338b6e <_ZN4Boat12UpdatePhysicEf+0xc2e>
  338b6c:	59e0      	ldr	r0, [r4, r7]
  338b6e:	1880      	adds	r0, r0, r2
  338b70:	6301      	str	r1, [r0, #48]
  338b72:	59a0      	ldr	r0, [r4, r6]
  338b74:	3301      	adds	r3, #1
  338b76:	3248      	adds	r2, #72
  338b78:	4298      	cmp	r0, r3
  338b7a:	dcf7      	bgt.n	338b6c <_ZN4Boat12UpdatePhysicEf+0xc2c>
  338b7c:	2388      	movs	r3, #136
  338b7e:	58e5      	ldr	r5, [r4, r3]
  338b80:	2700      	movs	r7, #0
  338b82:	6aa8      	ldr	r0, [r5, #40]
  338b84:	f746 e82c 	blx	27ebe0 <_stack+0x1febe0>
  338b88:	2800      	cmp	r0, #0
  338b8a:	d000      	beq.n	338b8e <_ZN4Boat12UpdatePhysicEf+0xc4e>
  338b8c:	2701      	movs	r7, #1
  338b8e:	2648      	movs	r6, #72
  338b90:	1976      	adds	r6, r6, r5
  338b92:	46b1      	mov	r9, r6
  338b94:	6ab6      	ldr	r6, [r6, #40]
  338b96:	063f      	lsls	r7, r7, #24
  338b98:	0e3f      	lsrs	r7, r7, #24
  338b9a:	2f00      	cmp	r7, #0
  338b9c:	d01e      	beq.n	338bdc <_ZN4Boat12UpdatePhysicEf+0xc9c>
  338b9e:	1c2b      	adds	r3, r5, #0
  338ba0:	3390      	adds	r3, #144
  338ba2:	2700      	movs	r7, #0
  338ba4:	6a98      	ldr	r0, [r3, #40]
  338ba6:	1c39      	adds	r1, r7, #0
  338ba8:	f746 e81a 	blx	27ebe0 <_stack+0x1febe0>
  338bac:	2800      	cmp	r0, #0
  338bae:	d014      	beq.n	338bda <_ZN4Boat12UpdatePhysicEf+0xc9a>
  338bb0:	20d8      	movs	r0, #216
  338bb2:	1940      	adds	r0, r0, r5
  338bb4:	4680      	mov	r8, r0
  338bb6:	1c39      	adds	r1, r7, #0
  338bb8:	6a80      	ldr	r0, [r0, #40]
  338bba:	f745 ee3e 	blx	27e838 <_stack+0x1fe838>
  338bbe:	2800      	cmp	r0, #0
  338bc0:	d00b      	beq.n	338bda <_ZN4Boat12UpdatePhysicEf+0xc9a>
  338bc2:	1c30      	adds	r0, r6, #0
  338bc4:	1c39      	adds	r1, r7, #0
  338bc6:	f745 ee38 	blx	27e838 <_stack+0x1fe838>
  338bca:	2800      	cmp	r0, #0
  338bcc:	d006      	beq.n	338bdc <_ZN4Boat12UpdatePhysicEf+0xc9c>
  338bce:	4649      	mov	r1, r9
  338bd0:	4642      	mov	r2, r8
  338bd2:	630f      	str	r7, [r1, #48]
  338bd4:	2388      	movs	r3, #136
  338bd6:	6317      	str	r7, [r2, #48]
  338bd8:	58e5      	ldr	r5, [r4, r3]
  338bda:	6f2e      	ldr	r6, [r5, #112]
  338bdc:	2700      	movs	r7, #0
  338bde:	1c30      	adds	r0, r6, #0
  338be0:	1c39      	adds	r1, r7, #0
  338be2:	f745 effe 	blx	27ebe0 <_stack+0x1febe0>
  338be6:	2800      	cmp	r0, #0
  338be8:	d008      	beq.n	338bfc <_ZN4Boat12UpdatePhysicEf+0xcbc>
  338bea:	1c2b      	adds	r3, r5, #0
  338bec:	33d8      	adds	r3, #216
  338bee:	6a98      	ldr	r0, [r3, #40]
  338bf0:	1c39      	adds	r1, r7, #0
  338bf2:	f745 eff6 	blx	27ebe0 <_stack+0x1febe0>
  338bf6:	2800      	cmp	r0, #0
  338bf8:	d000      	beq.n	338bfc <_ZN4Boat12UpdatePhysicEf+0xcbc>
  338bfa:	e1a9      	b.n	338f50 <_ZN4Boat12UpdatePhysicEf+0x1010>
  338bfc:	6823      	ldr	r3, [r4, #0]
  338bfe:	ad10      	add	r5, sp, #64
  338c00:	1c21      	adds	r1, r4, #0
  338c02:	6ddb      	ldr	r3, [r3, #92]
  338c04:	1c28      	adds	r0, r5, #0
  338c06:	69a6      	ldr	r6, [r4, #24]
  338c08:	4798      	blx	r3
  338c0a:	6822      	ldr	r2, [r4, #0]
  338c0c:	239c      	movs	r3, #156
  338c0e:	1c20      	adds	r0, r4, #0
  338c10:	58d3      	ldr	r3, [r2, r3]
  338c12:	4798      	blx	r3
  338c14:	1c03      	adds	r3, r0, #0
  338c16:	6899      	ldr	r1, [r3, #8]
  338c18:	6940      	ldr	r0, [r0, #20]
  338c1a:	f745 ee44 	blx	27e8a4 <_stack+0x1fe8a4>
  338c1e:	2300      	movs	r3, #0
  338c20:	1c02      	adds	r2, r0, #0
  338c22:	1c29      	adds	r1, r5, #0
  338c24:	1c30      	adds	r0, r6, #0
  338c26:	9300      	str	r3, [sp, #0]
  338c28:	f775 ff04 	bl	2aea34 <_ZN16PhysicAttributes9GetHeightERKN6glitch4core8vector3dIfEEfib>
  338c2c:	239b      	movs	r3, #155
  338c2e:	009b      	lsls	r3, r3, #2
  338c30:	50e0      	str	r0, [r4, r3]
  338c32:	2384      	movs	r3, #132
  338c34:	58e3      	ldr	r3, [r4, r3]
  338c36:	2b00      	cmp	r3, #0
  338c38:	dc00      	bgt.n	338c3c <_ZN4Boat12UpdatePhysicEf+0xcfc>
  338c3a:	e111      	b.n	338e60 <_ZN4Boat12UpdatePhysicEf+0xf20>
  338c3c:	23d0      	movs	r3, #208
  338c3e:	4a64      	ldr	r2, [pc, #400]	(338dd0 <_ZN4Boat12UpdatePhysicEf+0xe90>)
  338c40:	469a      	mov	sl, r3
  338c42:	239a      	movs	r3, #154
  338c44:	2100      	movs	r1, #0
  338c46:	2601      	movs	r6, #1
  338c48:	2000      	movs	r0, #0
  338c4a:	005b      	lsls	r3, r3, #1
  338c4c:	46b0      	mov	r8, r6
  338c4e:	4683      	mov	fp, r0
  338c50:	9102      	str	r1, [sp, #8]
  338c52:	1c0f      	adds	r7, r1, #0
  338c54:	4691      	mov	r9, r2
  338c56:	9303      	str	r3, [sp, #12]
  338c58:	e021      	b.n	338c9e <_ZN4Boat12UpdatePhysicEf+0xd5e>
  338c5a:	46b1      	mov	r9, r6
  338c5c:	21fe      	movs	r1, #254
  338c5e:	0589      	lsls	r1, r1, #22
  338c60:	1c38      	adds	r0, r7, #0
  338c62:	f746 e9bc 	blx	27efdc <_stack+0x1fefdc>
  338c66:	4649      	mov	r1, r9
  338c68:	f745 ee88 	blx	27e97c <_stack+0x1fe97c>
  338c6c:	2800      	cmp	r0, #0
  338c6e:	d002      	beq.n	338c76 <_ZN4Boat12UpdatePhysicEf+0xd36>
  338c70:	2301      	movs	r3, #1
  338c72:	2134      	movs	r1, #52
  338c74:	546b      	strb	r3, [r5, r1]
  338c76:	6aab      	ldr	r3, [r5, #40]
  338c78:	62eb      	str	r3, [r5, #44]
  338c7a:	2384      	movs	r3, #132
  338c7c:	58e3      	ldr	r3, [r4, r3]
  338c7e:	4543      	cmp	r3, r8
  338c80:	dc00      	bgt.n	338c84 <_ZN4Boat12UpdatePhysicEf+0xd44>
  338c82:	e0ed      	b.n	338e60 <_ZN4Boat12UpdatePhysicEf+0xf20>
  338c84:	4646      	mov	r6, r8
  338c86:	2e01      	cmp	r6, #1
  338c88:	d900      	bls.n	338c8c <_ZN4Boat12UpdatePhysicEf+0xd4c>
  338c8a:	e0e4      	b.n	338e56 <_ZN4Boat12UpdatePhysicEf+0xf16>
  338c8c:	4850      	ldr	r0, [pc, #320]	(338dd0 <_ZN4Boat12UpdatePhysicEf+0xe90>)
  338c8e:	2700      	movs	r7, #0
  338c90:	4681      	mov	r9, r0
  338c92:	2248      	movs	r2, #72
  338c94:	2301      	movs	r3, #1
  338c96:	26d0      	movs	r6, #208
  338c98:	4493      	add	fp, r2
  338c9a:	4498      	add	r8, r3
  338c9c:	44b2      	add	sl, r6
  338c9e:	2088      	movs	r0, #136
  338ca0:	5825      	ldr	r5, [r4, r0]
  338ca2:	2134      	movs	r1, #52
  338ca4:	445d      	add	r5, fp
  338ca6:	5c6b      	ldrb	r3, [r5, r1]
  338ca8:	2b00      	cmp	r3, #0
  338caa:	d100      	bne.n	338cae <_ZN4Boat12UpdatePhysicEf+0xd6e>
  338cac:	e0be      	b.n	338e2c <_ZN4Boat12UpdatePhysicEf+0xeec>
  338cae:	69a6      	ldr	r6, [r4, #24]
  338cb0:	4a4a      	ldr	r2, [pc, #296]	(338ddc <_ZN4Boat12UpdatePhysicEf+0xe9c>)
  338cb2:	6b33      	ldr	r3, [r6, #48]
  338cb4:	4453      	add	r3, sl
  338cb6:	885b      	ldrh	r3, [r3, #2]
  338cb8:	4293      	cmp	r3, r2
  338cba:	d100      	bne.n	338cbe <_ZN4Boat12UpdatePhysicEf+0xd7e>
  338cbc:	e0b7      	b.n	338e2e <_ZN4Boat12UpdatePhysicEf+0xeee>
  338cbe:	6823      	ldr	r3, [r4, #0]
  338cc0:	209c      	movs	r0, #156
  338cc2:	581b      	ldr	r3, [r3, r0]
  338cc4:	1c20      	adds	r0, r4, #0
  338cc6:	4798      	blx	r3
  338cc8:	1c29      	adds	r1, r5, #0
  338cca:	310c      	adds	r1, #12
  338ccc:	1c03      	adds	r3, r0, #0
  338cce:	9104      	str	r1, [sp, #16]
  338cd0:	6899      	ldr	r1, [r3, #8]
  338cd2:	6940      	ldr	r0, [r0, #20]
  338cd4:	f745 ede6 	blx	27e8a4 <_stack+0x1fe8a4>
  338cd8:	2300      	movs	r3, #0
  338cda:	1c02      	adds	r2, r0, #0
  338cdc:	9300      	str	r3, [sp, #0]
  338cde:	1c30      	adds	r0, r6, #0
  338ce0:	9904      	ldr	r1, [sp, #16]
  338ce2:	4643      	mov	r3, r8
  338ce4:	f775 fea6 	bl	2aea34 <_ZN16PhysicAttributes9GetHeightERKN6glitch4core8vector3dIfEEfib>
  338ce8:	6969      	ldr	r1, [r5, #20]
  338cea:	6268      	str	r0, [r5, #36]
  338cec:	f745 edda 	blx	27e8a4 <_stack+0x1fe8a4>
  338cf0:	69a3      	ldr	r3, [r4, #24]
  338cf2:	6b1b      	ldr	r3, [r3, #48]
  338cf4:	4453      	add	r3, sl
  338cf6:	6b19      	ldr	r1, [r3, #48]
  338cf8:	f746 ea48 	blx	27f18c <_stack+0x1ff18c>
  338cfc:	2280      	movs	r2, #128
  338cfe:	62a8      	str	r0, [r5, #40]
  338d00:	23f0      	movs	r3, #240
  338d02:	0612      	lsls	r2, r2, #24
  338d04:	1c06      	adds	r6, r0, #0
  338d06:	18ba      	adds	r2, r7, r2
  338d08:	4648      	mov	r0, r9
  338d0a:	58e1      	ldr	r1, [r4, r3]
  338d0c:	1c17      	adds	r7, r2, #0
  338d0e:	f746 e966 	blx	27efdc <_stack+0x1fefdc>
  338d12:	1c39      	adds	r1, r7, #0
  338d14:	4681      	mov	r9, r0
  338d16:	1c30      	adds	r0, r6, #0
  338d18:	f745 ef62 	blx	27ebe0 <_stack+0x1febe0>
  338d1c:	2800      	cmp	r0, #0
  338d1e:	d000      	beq.n	338d22 <_ZN4Boat12UpdatePhysicEf+0xde2>
  338d20:	1c3e      	adds	r6, r7, #0
  338d22:	4648      	mov	r0, r9
  338d24:	1c31      	adds	r1, r6, #0
  338d26:	f745 ed88 	blx	27e838 <_stack+0x1fe838>
  338d2a:	2800      	cmp	r0, #0
  338d2c:	d100      	bne.n	338d30 <_ZN4Boat12UpdatePhysicEf+0xdf0>
  338d2e:	464e      	mov	r6, r9
  338d30:	62ae      	str	r6, [r5, #40]
  338d32:	2300      	movs	r3, #0
  338d34:	2634      	movs	r6, #52
  338d36:	55ab      	strb	r3, [r5, r6]
  338d38:	9805      	ldr	r0, [sp, #20]
  338d3a:	6b29      	ldr	r1, [r5, #48]
  338d3c:	f746 ea26 	blx	27f18c <_stack+0x1ff18c>
  338d40:	6969      	ldr	r1, [r5, #20]
  338d42:	f746 e94c 	blx	27efdc <_stack+0x1fefdc>
  338d46:	6a6f      	ldr	r7, [r5, #36]
  338d48:	6168      	str	r0, [r5, #20]
  338d4a:	1c06      	adds	r6, r0, #0
  338d4c:	1c39      	adds	r1, r7, #0
  338d4e:	46b9      	mov	r9, r7
  338d50:	f745 ef46 	blx	27ebe0 <_stack+0x1febe0>
  338d54:	2800      	cmp	r0, #0
  338d56:	d100      	bne.n	338d5a <_ZN4Boat12UpdatePhysicEf+0xe1a>
  338d58:	e77f      	b.n	338c5a <_ZN4Boat12UpdatePhysicEf+0xd1a>
  338d5a:	616f      	str	r7, [r5, #20]
  338d5c:	69a3      	ldr	r3, [r4, #24]
  338d5e:	2b00      	cmp	r3, #0
  338d60:	d029      	beq.n	338db6 <_ZN4Boat12UpdatePhysicEf+0xe76>
  338d62:	6b1e      	ldr	r6, [r3, #48]
  338d64:	9a03      	ldr	r2, [sp, #12]
  338d66:	2180      	movs	r1, #128
  338d68:	4456      	add	r6, sl
  338d6a:	6ab0      	ldr	r0, [r6, #40]
  338d6c:	0609      	lsls	r1, r1, #24
  338d6e:	1840      	adds	r0, r0, r1
  338d70:	58a1      	ldr	r1, [r4, r2]
  338d72:	f746 ea0c 	blx	27f18c <_stack+0x1ff18c>
  338d76:	9002      	str	r0, [sp, #8]
  338d78:	6af0      	ldr	r0, [r6, #44]
  338d7a:	2380      	movs	r3, #128
  338d7c:	061b      	lsls	r3, r3, #24
  338d7e:	18c0      	adds	r0, r0, r3
  338d80:	239c      	movs	r3, #156
  338d82:	005b      	lsls	r3, r3, #1
  338d84:	58e1      	ldr	r1, [r4, r3]
  338d86:	f746 ea02 	blx	27f18c <_stack+0x1ff18c>
  338d8a:	1c01      	adds	r1, r0, #0
  338d8c:	9802      	ldr	r0, [sp, #8]
  338d8e:	f746 e926 	blx	27efdc <_stack+0x1fefdc>
  338d92:	9002      	str	r0, [sp, #8]
  338d94:	6b30      	ldr	r0, [r6, #48]
  338d96:	239e      	movs	r3, #158
  338d98:	2680      	movs	r6, #128
  338d9a:	005b      	lsls	r3, r3, #1
  338d9c:	0636      	lsls	r6, r6, #24
  338d9e:	58e1      	ldr	r1, [r4, r3]
  338da0:	1980      	adds	r0, r0, r6
  338da2:	f746 e9f4 	blx	27f18c <_stack+0x1ff18c>
  338da6:	1c01      	adds	r1, r0, #0
  338da8:	9802      	ldr	r0, [sp, #8]
  338daa:	f746 e918 	blx	27efdc <_stack+0x1fefdc>
  338dae:	4908      	ldr	r1, [pc, #32]	(338dd0 <_ZN4Boat12UpdatePhysicEf+0xe90>)
  338db0:	f746 e9ec 	blx	27f18c <_stack+0x1ff18c>
  338db4:	9002      	str	r0, [sp, #8]
  338db6:	9802      	ldr	r0, [sp, #8]
  338db8:	6328      	str	r0, [r5, #48]
  338dba:	e74f      	b.n	338c5c <_ZN4Boat12UpdatePhysicEf+0xd1c>
  338dbc:	1c30      	adds	r0, r6, #0
  338dbe:	990d      	ldr	r1, [sp, #52]
  338dc0:	f746 e90c 	blx	27efdc <_stack+0x1fefdc>
  338dc4:	6328      	str	r0, [r5, #48]
  338dc6:	59e5      	ldr	r5, [r4, r7]
  338dc8:	4445      	add	r5, r8
  338dca:	6b2e      	ldr	r6, [r5, #48]
  338dcc:	e603      	b.n	3389d6 <_ZN4Boat12UpdatePhysicEf+0xa96>
  338dce:	46c0      	nop			(mov r8, r8)
  338dd0:	42c80000 	.word	0x42c80000
  338dd4:	7fffffff 	.word	0x7fffffff
  338dd8:	44160000 	.word	0x44160000
  338ddc:	00005ffd 	.word	0x00005ffd
  338de0:	2248      	movs	r2, #72
  338de2:	1952      	adds	r2, r2, r5
  338de4:	6a96      	ldr	r6, [r2, #40]
  338de6:	4690      	mov	r8, r2
  338de8:	4691      	mov	r9, r2
  338dea:	1c30      	adds	r0, r6, #0
  338dec:	2100      	movs	r1, #0
  338dee:	f745 eef8 	blx	27ebe0 <_stack+0x1febe0>
  338df2:	2800      	cmp	r0, #0
  338df4:	d100      	bne.n	338df8 <_ZN4Boat12UpdatePhysicEf+0xeb8>
  338df6:	e6d0      	b.n	338b9a <_ZN4Boat12UpdatePhysicEf+0xc5a>
  338df8:	1c2b      	adds	r3, r5, #0
  338dfa:	3390      	adds	r3, #144
  338dfc:	6a98      	ldr	r0, [r3, #40]
  338dfe:	2100      	movs	r1, #0
  338e00:	f745 eeee 	blx	27ebe0 <_stack+0x1febe0>
  338e04:	2800      	cmp	r0, #0
  338e06:	d100      	bne.n	338e0a <_ZN4Boat12UpdatePhysicEf+0xeca>
  338e08:	e6c7      	b.n	338b9a <_ZN4Boat12UpdatePhysicEf+0xc5a>
  338e0a:	4650      	mov	r0, sl
  338e0c:	2100      	movs	r1, #0
  338e0e:	f745 ed14 	blx	27e838 <_stack+0x1fe838>
  338e12:	2800      	cmp	r0, #0
  338e14:	d100      	bne.n	338e18 <_ZN4Boat12UpdatePhysicEf+0xed8>
  338e16:	e6c0      	b.n	338b9a <_ZN4Boat12UpdatePhysicEf+0xc5a>
  338e18:	1c2b      	adds	r3, r5, #0
  338e1a:	33d8      	adds	r3, #216
  338e1c:	6a98      	ldr	r0, [r3, #40]
  338e1e:	2100      	movs	r1, #0
  338e20:	f745 ed0a 	blx	27e838 <_stack+0x1fe838>
  338e24:	2800      	cmp	r0, #0
  338e26:	d000      	beq.n	338e2a <_ZN4Boat12UpdatePhysicEf+0xeea>
  338e28:	e693      	b.n	338b52 <_ZN4Boat12UpdatePhysicEf+0xc12>
  338e2a:	e6b6      	b.n	338b9a <_ZN4Boat12UpdatePhysicEf+0xc5a>
  338e2c:	69a6      	ldr	r6, [r4, #24]
  338e2e:	6823      	ldr	r3, [r4, #0]
  338e30:	229c      	movs	r2, #156
  338e32:	1c20      	adds	r0, r4, #0
  338e34:	589b      	ldr	r3, [r3, r2]
  338e36:	4798      	blx	r3
  338e38:	1c03      	adds	r3, r0, #0
  338e3a:	6899      	ldr	r1, [r3, #8]
  338e3c:	6940      	ldr	r0, [r0, #20]
  338e3e:	f745 ed32 	blx	27e8a4 <_stack+0x1fe8a4>
  338e42:	1c2b      	adds	r3, r5, #0
  338e44:	1c02      	adds	r2, r0, #0
  338e46:	4640      	mov	r0, r8
  338e48:	9000      	str	r0, [sp, #0]
  338e4a:	330c      	adds	r3, #12
  338e4c:	1c30      	adds	r0, r6, #0
  338e4e:	2100      	movs	r1, #0
  338e50:	f775 ff5e 	bl	2aed10 <_ZN16PhysicAttributes13GetHeightFromEifRKN6glitch4core8vector3dIfEEi>
  338e54:	e748      	b.n	338ce8 <_ZN4Boat12UpdatePhysicEf+0xda8>
  338e56:	23f4      	movs	r3, #244
  338e58:	2100      	movs	r1, #0
  338e5a:	58e7      	ldr	r7, [r4, r3]
  338e5c:	4689      	mov	r9, r1
  338e5e:	e718      	b.n	338c92 <_ZN4Boat12UpdatePhysicEf+0xd52>
  338e60:	1c20      	adds	r0, r4, #0
  338e62:	f00d fb59 	bl	346518 <_ZNK7Vehicle10isAirborneEv>
  338e66:	2800      	cmp	r0, #0
  338e68:	d000      	beq.n	338e6c <_ZN4Boat12UpdatePhysicEf+0xf2c>
  338e6a:	e09e      	b.n	338faa <_ZN4Boat12UpdatePhysicEf+0x106a>
  338e6c:	4b67      	ldr	r3, [pc, #412]	(33900c <_ZN4Boat12UpdatePhysicEf+0x10cc>)
  338e6e:	5ce2      	ldrb	r2, [r4, r3]
  338e70:	2a00      	cmp	r2, #0
  338e72:	d156      	bne.n	338f22 <_ZN4Boat12UpdatePhysicEf+0xfe2>
  338e74:	23c0      	movs	r3, #192
  338e76:	005b      	lsls	r3, r3, #1
  338e78:	58e3      	ldr	r3, [r4, r3]
  338e7a:	0798      	lsls	r0, r3, #30
  338e7c:	d444      	bmi.n	338f08 <_ZN4Boat12UpdatePhysicEf+0xfc8>
  338e7e:	2399      	movs	r3, #153
  338e80:	009b      	lsls	r3, r3, #2
  338e82:	58e0      	ldr	r0, [r4, r3]
  338e84:	2100      	movs	r1, #0
  338e86:	f745 efa2 	blx	27edcc <_stack+0x1fedcc>
  338e8a:	2800      	cmp	r0, #0
  338e8c:	d03c      	beq.n	338f08 <_ZN4Boat12UpdatePhysicEf+0xfc8>
  338e8e:	2384      	movs	r3, #132
  338e90:	58e3      	ldr	r3, [r4, r3]
  338e92:	2b00      	cmp	r3, #0
  338e94:	dd10      	ble.n	338eb8 <_ZN4Boat12UpdatePhysicEf+0xf78>
  338e96:	2200      	movs	r2, #0
  338e98:	2300      	movs	r3, #0
  338e9a:	2588      	movs	r5, #136
  338e9c:	2744      	movs	r7, #68
  338e9e:	2601      	movs	r6, #1
  338ea0:	2084      	movs	r0, #132
  338ea2:	5961      	ldr	r1, [r4, r5]
  338ea4:	1889      	adds	r1, r1, r2
  338ea6:	6c49      	ldr	r1, [r1, #68]
  338ea8:	2900      	cmp	r1, #0
  338eaa:	d000      	beq.n	338eae <_ZN4Boat12UpdatePhysicEf+0xf6e>
  338eac:	55ce      	strb	r6, [r1, r7]
  338eae:	5821      	ldr	r1, [r4, r0]
  338eb0:	3301      	adds	r3, #1
  338eb2:	3248      	adds	r2, #72
  338eb4:	4299      	cmp	r1, r3
  338eb6:	dcf4      	bgt.n	338ea2 <_ZN4Boat12UpdatePhysicEf+0xf62>
  338eb8:	1c20      	adds	r0, r4, #0
  338eba:	9905      	ldr	r1, [sp, #20]
  338ebc:	f016 f994 	bl	34f1e8 <_ZN7Vehicle12HandleLightsEf>
  338ec0:	23c6      	movs	r3, #198
  338ec2:	005b      	lsls	r3, r3, #1
  338ec4:	58e0      	ldr	r0, [r4, r3]
  338ec6:	2100      	movs	r1, #0
  338ec8:	f745 eb5a 	blx	27e580 <_stack+0x1fe580>
  338ecc:	2800      	cmp	r0, #0
  338ece:	d010      	beq.n	338ef2 <_ZN4Boat12UpdatePhysicEf+0xfb2>
  338ed0:	23c8      	movs	r3, #200
  338ed2:	005b      	lsls	r3, r3, #1
  338ed4:	58e0      	ldr	r0, [r4, r3]
  338ed6:	2100      	movs	r1, #0
  338ed8:	f745 eb52 	blx	27e580 <_stack+0x1fe580>
  338edc:	2800      	cmp	r0, #0
  338ede:	d008      	beq.n	338ef2 <_ZN4Boat12UpdatePhysicEf+0xfb2>
  338ee0:	23bc      	movs	r3, #188
  338ee2:	005b      	lsls	r3, r3, #1
  338ee4:	58e0      	ldr	r0, [r4, r3]
  338ee6:	2100      	movs	r1, #0
  338ee8:	f745 eb4a 	blx	27e580 <_stack+0x1fe580>
  338eec:	2800      	cmp	r0, #0
  338eee:	d000      	beq.n	338ef2 <_ZN4Boat12UpdatePhysicEf+0xfb2>
  338ef0:	e07e      	b.n	338ff0 <_ZN4Boat12UpdatePhysicEf+0x10b0>
  338ef2:	23d4      	movs	r3, #212
  338ef4:	005b      	lsls	r3, r3, #1
  338ef6:	2200      	movs	r2, #0
  338ef8:	b029      	add	sp, #164
  338efa:	54e2      	strb	r2, [r4, r3]
  338efc:	bc3c      	pop	{r2, r3, r4, r5}
  338efe:	4690      	mov	r8, r2
  338f00:	4699      	mov	r9, r3
  338f02:	46a2      	mov	sl, r4
  338f04:	46ab      	mov	fp, r5
  338f06:	bdf0      	pop	{r4, r5, r6, r7, pc}
  338f08:	2388      	movs	r3, #136
  338f0a:	58e3      	ldr	r3, [r4, r3]
  338f0c:	1c1a      	adds	r2, r3, #0
  338f0e:	32c4      	adds	r2, #196
  338f10:	7812      	ldrb	r2, [r2, #0]
  338f12:	2a00      	cmp	r2, #0
  338f14:	d0bb      	beq.n	338e8e <_ZN4Boat12UpdatePhysicEf+0xf4e>
  338f16:	330d      	adds	r3, #13
  338f18:	33ff      	adds	r3, #255
  338f1a:	781b      	ldrb	r3, [r3, #0]
  338f1c:	2b00      	cmp	r3, #0
  338f1e:	d1cb      	bne.n	338eb8 <_ZN4Boat12UpdatePhysicEf+0xf78>
  338f20:	e7b5      	b.n	338e8e <_ZN4Boat12UpdatePhysicEf+0xf4e>
  338f22:	2200      	movs	r2, #0
  338f24:	54e2      	strb	r2, [r4, r3]
  338f26:	23a0      	movs	r3, #160
  338f28:	009b      	lsls	r3, r3, #2
  338f2a:	58e2      	ldr	r2, [r4, r3]
  338f2c:	9e07      	ldr	r6, [sp, #28]
  338f2e:	4b38      	ldr	r3, [pc, #224]	(339010 <_ZN4Boat12UpdatePhysicEf+0x10d0>)
  338f30:	58f3      	ldr	r3, [r6, r3]
  338f32:	6818      	ldr	r0, [r3, #0]
  338f34:	1c01      	adds	r1, r0, #0
  338f36:	1e4d      	subs	r5, r1, #1
  338f38:	41a9      	sbcs	r1, r5
  338f3a:	1d03      	adds	r3, r0, #4
  338f3c:	4249      	negs	r1, r1
  338f3e:	400b      	ands	r3, r1
  338f40:	4293      	cmp	r3, r2
  338f42:	d197      	bne.n	338e74 <_ZN4Boat12UpdatePhysicEf+0xf34>
  338f44:	f7ef f8f4 	bl	328130 <_ZN6Player12jumpFinishedEv>
  338f48:	e794      	b.n	338e74 <_ZN4Boat12UpdatePhysicEf+0xf34>
  338f4a:	5166      	str	r6, [r4, r5]
  338f4c:	f7ff f88c 	bl	338068 <_ZN4Boat12UpdatePhysicEf+0x128>
  338f50:	1c2e      	adds	r6, r5, #0
  338f52:	3690      	adds	r6, #144
  338f54:	6ab0      	ldr	r0, [r6, #40]
  338f56:	1c39      	adds	r1, r7, #0
  338f58:	f745 ec6e 	blx	27e838 <_stack+0x1fe838>
  338f5c:	2800      	cmp	r0, #0
  338f5e:	d100      	bne.n	338f62 <_ZN4Boat12UpdatePhysicEf+0x1022>
  338f60:	e64c      	b.n	338bfc <_ZN4Boat12UpdatePhysicEf+0xcbc>
  338f62:	6aa8      	ldr	r0, [r5, #40]
  338f64:	1c39      	adds	r1, r7, #0
  338f66:	f745 ec68 	blx	27e838 <_stack+0x1fe838>
  338f6a:	2800      	cmp	r0, #0
  338f6c:	d100      	bne.n	338f70 <_ZN4Boat12UpdatePhysicEf+0x1030>
  338f6e:	e645      	b.n	338bfc <_ZN4Boat12UpdatePhysicEf+0xcbc>
  338f70:	632f      	str	r7, [r5, #48]
  338f72:	6337      	str	r7, [r6, #48]
  338f74:	e642      	b.n	338bfc <_ZN4Boat12UpdatePhysicEf+0xcbc>
  338f76:	6f69      	ldr	r1, [r5, #116]
  338f78:	4688      	mov	r8, r1
  338f7a:	f7ff f803 	bl	337f84 <_ZN4Boat12UpdatePhysicEf+0x44>
  338f7e:	2648      	movs	r6, #72
  338f80:	1976      	adds	r6, r6, r5
  338f82:	46b0      	mov	r8, r6
  338f84:	46b1      	mov	r9, r6
  338f86:	6ab6      	ldr	r6, [r6, #40]
  338f88:	e72f      	b.n	338dea <_ZN4Boat12UpdatePhysicEf+0xeaa>
  338f8a:	23a0      	movs	r3, #160
  338f8c:	58e0      	ldr	r0, [r4, r3]
  338f8e:	4921      	ldr	r1, [pc, #132]	(339014 <_ZN4Boat12UpdatePhysicEf+0x10d4>)
  338f90:	f746 e8fc 	blx	27f18c <_stack+0x1ff18c>
  338f94:	1c31      	adds	r1, r6, #0
  338f96:	f746 e8fa 	blx	27f18c <_stack+0x1ff18c>
  338f9a:	23ba      	movs	r3, #186
  338f9c:	005b      	lsls	r3, r3, #1
  338f9e:	5ce3      	ldrb	r3, [r4, r3]
  338fa0:	2b00      	cmp	r3, #0
  338fa2:	d023      	beq.n	338fec <_ZN4Boat12UpdatePhysicEf+0x10ac>
  338fa4:	21fe      	movs	r1, #254
  338fa6:	0589      	lsls	r1, r1, #22
  338fa8:	e4ad      	b.n	338906 <_ZN4Boat12UpdatePhysicEf+0x9c6>
  338faa:	1c20      	adds	r0, r4, #0
  338fac:	f00e fcd2 	bl	347954 <_ZNK7Vehicle9isInWaterEv>
  338fb0:	2800      	cmp	r0, #0
  338fb2:	d000      	beq.n	338fb6 <_ZN4Boat12UpdatePhysicEf+0x1076>
  338fb4:	e75a      	b.n	338e6c <_ZN4Boat12UpdatePhysicEf+0xf2c>
  338fb6:	4b15      	ldr	r3, [pc, #84]	(33900c <_ZN4Boat12UpdatePhysicEf+0x10cc>)
  338fb8:	2201      	movs	r2, #1
  338fba:	54e2      	strb	r2, [r4, r3]
  338fbc:	e75a      	b.n	338e74 <_ZN4Boat12UpdatePhysicEf+0xf34>
  338fbe:	4b16      	ldr	r3, [pc, #88]	(339018 <_ZN4Boat12UpdatePhysicEf+0x10d8>)
  338fc0:	58e0      	ldr	r0, [r4, r3]
  338fc2:	3b08      	subs	r3, #8
  338fc4:	58e1      	ldr	r1, [r4, r3]
  338fc6:	f746 e876 	blx	27f0b4 <_stack+0x1ff0b4>
  338fca:	1c06      	adds	r6, r0, #0
  338fcc:	25bc      	movs	r5, #188
  338fce:	006d      	lsls	r5, r5, #1
  338fd0:	5960      	ldr	r0, [r4, r5]
  338fd2:	1c31      	adds	r1, r6, #0
  338fd4:	f746 e8da 	blx	27f18c <_stack+0x1ff18c>
  338fd8:	5160      	str	r0, [r4, r5]
  338fda:	25c6      	movs	r5, #198
  338fdc:	006d      	lsls	r5, r5, #1
  338fde:	5960      	ldr	r0, [r4, r5]
  338fe0:	1c31      	adds	r1, r6, #0
  338fe2:	f746 e8d4 	blx	27f18c <_stack+0x1ff18c>
  338fe6:	5160      	str	r0, [r4, r5]
  338fe8:	f7ff f8bd 	bl	338166 <_ZN4Boat12UpdatePhysicEf+0x226>
  338fec:	490b      	ldr	r1, [pc, #44]	(33901c <_ZN4Boat12UpdatePhysicEf+0x10dc>)
  338fee:	e48a      	b.n	338906 <_ZN4Boat12UpdatePhysicEf+0x9c6>
  338ff0:	2394      	movs	r3, #148
  338ff2:	009b      	lsls	r3, r3, #2
  338ff4:	58e5      	ldr	r5, [r4, r3]
  338ff6:	9a05      	ldr	r2, [sp, #20]
  338ff8:	1c20      	adds	r0, r4, #0
  338ffa:	6ca9      	ldr	r1, [r5, #72]
  338ffc:	4b08      	ldr	r3, [pc, #32]	(339020 <_ZN4Boat12UpdatePhysicEf+0x10e0>)
  338ffe:	9200      	str	r2, [sp, #0]
  339000:	2200      	movs	r2, #0
  339002:	f00d fccd 	bl	3469a0 <_ZNK7Vehicle19_accelerateVelocityEffff>
  339006:	64a8      	str	r0, [r5, #72]
  339008:	e773      	b.n	338ef2 <_ZN4Boat12UpdatePhysicEf+0xfb2>
  33900a:	46c0      	nop			(mov r8, r8)
  33900c:	0000021d 	.word	0x0000021d
  339010:	00002844 	.word	0x00002844
  339014:	3c8efa35 	.word	0x3c8efa35
  339018:	0000044c 	.word	0x0000044c
  33901c:	bf800000 	.word	0xbf800000
  339020:	3e4ccccd 	.word	0x3e4ccccd
  339024:	2388      	movs	r3, #136
  339026:	58e6      	ldr	r6, [r4, r3]
  339028:	af1f      	add	r7, sp, #124
  33902a:	1c35      	adds	r5, r6, #0
  33902c:	3590      	adds	r5, #144
  33902e:	36d8      	adds	r6, #216
  339030:	6931      	ldr	r1, [r6, #16]
  339032:	6928      	ldr	r0, [r5, #16]
  339034:	f745 efd2 	blx	27efdc <_stack+0x1fefdc>
  339038:	21fc      	movs	r1, #252
  33903a:	0589      	lsls	r1, r1, #22
  33903c:	f746 e8a6 	blx	27f18c <_stack+0x1ff18c>
  339040:	6971      	ldr	r1, [r6, #20]
  339042:	4682      	mov	sl, r0
  339044:	6968      	ldr	r0, [r5, #20]
  339046:	f745 efca 	blx	27efdc <_stack+0x1fefdc>
  33904a:	21fc      	movs	r1, #252
  33904c:	0589      	lsls	r1, r1, #22
  33904e:	f746 e89e 	blx	27f18c <_stack+0x1ff18c>
  339052:	68f1      	ldr	r1, [r6, #12]
  339054:	4680      	mov	r8, r0
  339056:	68e8      	ldr	r0, [r5, #12]
  339058:	f745 efc0 	blx	27efdc <_stack+0x1fefdc>
  33905c:	21fc      	movs	r1, #252
  33905e:	0589      	lsls	r1, r1, #22
  339060:	f746 e894 	blx	27f18c <_stack+0x1ff18c>
  339064:	4642      	mov	r2, r8
  339066:	4651      	mov	r1, sl
  339068:	6079      	str	r1, [r7, #4]
  33906a:	60ba      	str	r2, [r7, #8]
  33906c:	901f      	str	r0, [sp, #124]
  33906e:	1c39      	adds	r1, r7, #0
  339070:	69a0      	ldr	r0, [r4, #24]
  339072:	f76c fc29 	bl	2a58c8 <_ZN16PhysicAttributes14GetWaterHeightERKN6glitch4core8vector3dIfEE>
  339076:	4641      	mov	r1, r8
  339078:	f745 ebde 	blx	27e838 <_stack+0x1fe838>
  33907c:	2600      	movs	r6, #0
  33907e:	2800      	cmp	r0, #0
  339080:	d009      	beq.n	339096 <_ZN4Boat12UpdatePhysicEf+0x1156>
  339082:	69a3      	ldr	r3, [r4, #24]
  339084:	9807      	ldr	r0, [sp, #28]
  339086:	6b1b      	ldr	r3, [r3, #48]
  339088:	881e      	ldrh	r6, [r3, #0]
  33908a:	4bd9      	ldr	r3, [pc, #868]	(3393f0 <_ZN4Boat12UpdatePhysicEf+0x14b0>)
  33908c:	58c3      	ldr	r3, [r0, r3]
  33908e:	681b      	ldr	r3, [r3, #0]
  339090:	1af6      	subs	r6, r6, r3
  339092:	4273      	negs	r3, r6
  339094:	415e      	adcs	r6, r3
  339096:	1c20      	adds	r0, r4, #0
  339098:	f00d fa70 	bl	34657c <_ZNK7Vehicle13hasAWheelDownEv>
  33909c:	2800      	cmp	r0, #0
  33909e:	d100      	bne.n	3390a2 <_ZN4Boat12UpdatePhysicEf+0x1162>
  3390a0:	e19c      	b.n	3393dc <_ZN4Boat12UpdatePhysicEf+0x149c>
  3390a2:	23e7      	movs	r3, #231
  3390a4:	009b      	lsls	r3, r3, #2
  3390a6:	58e0      	ldr	r0, [r4, r3]
  3390a8:	f745 ee72 	blx	27ed90 <_stack+0x1fed90>
  3390ac:	23e6      	movs	r3, #230
  3390ae:	009b      	lsls	r3, r3, #2
  3390b0:	1c05      	adds	r5, r0, #0
  3390b2:	58e0      	ldr	r0, [r4, r3]
  3390b4:	f745 ee6c 	blx	27ed90 <_stack+0x1fed90>
  3390b8:	1c01      	adds	r1, r0, #0
  3390ba:	1c28      	adds	r0, r5, #0
  3390bc:	f745 effa 	blx	27f0b4 <_stack+0x1ff0b4>
  3390c0:	49cc      	ldr	r1, [pc, #816]	(3393f4 <_ZN4Boat12UpdatePhysicEf+0x14b4>)
  3390c2:	1c05      	adds	r5, r0, #0
  3390c4:	f745 ebb8 	blx	27e838 <_stack+0x1fe838>
  3390c8:	2800      	cmp	r0, #0
  3390ca:	d000      	beq.n	3390ce <_ZN4Boat12UpdatePhysicEf+0x118e>
  3390cc:	e18a      	b.n	3393e4 <_ZN4Boat12UpdatePhysicEf+0x14a4>
  3390ce:	1c28      	adds	r0, r5, #0
  3390d0:	49c9      	ldr	r1, [pc, #804]	(3393f8 <_ZN4Boat12UpdatePhysicEf+0x14b8>)
  3390d2:	f745 ed86 	blx	27ebe0 <_stack+0x1febe0>
  3390d6:	2800      	cmp	r0, #0
  3390d8:	d100      	bne.n	3390dc <_ZN4Boat12UpdatePhysicEf+0x119c>
  3390da:	e334      	b.n	339746 <_ZN4Boat12UpdatePhysicEf+0x1806>
  3390dc:	23a8      	movs	r3, #168
  3390de:	009b      	lsls	r3, r3, #2
  3390e0:	58e0      	ldr	r0, [r4, r3]
  3390e2:	49c5      	ldr	r1, [pc, #788]	(3393f8 <_ZN4Boat12UpdatePhysicEf+0x14b8>)
  3390e4:	f746 e852 	blx	27f18c <_stack+0x1ff18c>
  3390e8:	1c01      	adds	r1, r0, #0
  3390ea:	f745 ef78 	blx	27efdc <_stack+0x1fefdc>
  3390ee:	4682      	mov	sl, r0
  3390f0:	23c0      	movs	r3, #192
  3390f2:	005b      	lsls	r3, r3, #1
  3390f4:	58e3      	ldr	r3, [r4, r3]
  3390f6:	00d9      	lsls	r1, r3, #3
  3390f8:	d500      	bpl.n	3390fc <_ZN4Boat12UpdatePhysicEf+0x11bc>
  3390fa:	e257      	b.n	3395ac <_ZN4Boat12UpdatePhysicEf+0x166c>
  3390fc:	2388      	movs	r3, #136
  3390fe:	58e5      	ldr	r5, [r4, r3]
  339100:	23d8      	movs	r3, #216
  339102:	1c2f      	adds	r7, r5, #0
  339104:	195b      	adds	r3, r3, r5
  339106:	3790      	adds	r7, #144
  339108:	68d9      	ldr	r1, [r3, #12]
  33910a:	68f8      	ldr	r0, [r7, #12]
  33910c:	4698      	mov	r8, r3
  33910e:	f745 ef66 	blx	27efdc <_stack+0x1fefdc>
  339112:	21fc      	movs	r1, #252
  339114:	0589      	lsls	r1, r1, #22
  339116:	f746 e83a 	blx	27f18c <_stack+0x1ff18c>
  33911a:	49b8      	ldr	r1, [pc, #736]	(3393fc <_ZN4Boat12UpdatePhysicEf+0x14bc>)
  33911c:	f745 efca 	blx	27f0b4 <_stack+0x1ff0b4>
  339120:	4642      	mov	r2, r8
  339122:	900c      	str	r0, [sp, #48]
  339124:	6911      	ldr	r1, [r2, #16]
  339126:	6938      	ldr	r0, [r7, #16]
  339128:	f745 ef58 	blx	27efdc <_stack+0x1fefdc>
  33912c:	21fc      	movs	r1, #252
  33912e:	0589      	lsls	r1, r1, #22
  339130:	f746 e82c 	blx	27f18c <_stack+0x1ff18c>
  339134:	49b1      	ldr	r1, [pc, #708]	(3393fc <_ZN4Boat12UpdatePhysicEf+0x14bc>)
  339136:	f745 efbe 	blx	27f0b4 <_stack+0x1ff0b4>
  33913a:	9008      	str	r0, [sp, #32]
  33913c:	68eb      	ldr	r3, [r5, #12]
  33913e:	469b      	mov	fp, r3
  339140:	1c2b      	adds	r3, r5, #0
  339142:	3348      	adds	r3, #72
  339144:	68d8      	ldr	r0, [r3, #12]
  339146:	900f      	str	r0, [sp, #60]
  339148:	692d      	ldr	r5, [r5, #16]
  33914a:	9807      	ldr	r0, [sp, #28]
  33914c:	950e      	str	r5, [sp, #56]
  33914e:	691b      	ldr	r3, [r3, #16]
  339150:	930d      	str	r3, [sp, #52]
  339152:	69a3      	ldr	r3, [r4, #24]
  339154:	6b1a      	ldr	r2, [r3, #48]
  339156:	8811      	ldrh	r1, [r2, #0]
  339158:	4aa5      	ldr	r2, [pc, #660]	(3393f0 <_ZN4Boat12UpdatePhysicEf+0x14b0>)
  33915a:	5882      	ldr	r2, [r0, r2]
  33915c:	6812      	ldr	r2, [r2, #0]
  33915e:	4291      	cmp	r1, r2
  339160:	d048      	beq.n	3391f4 <_ZN4Boat12UpdatePhysicEf+0x12b4>
  339162:	2e00      	cmp	r6, #0
  339164:	d146      	bne.n	3391f4 <_ZN4Boat12UpdatePhysicEf+0x12b4>
  339166:	4aa6      	ldr	r2, [pc, #664]	(339400 <_ZN4Boat12UpdatePhysicEf+0x14c0>)
  339168:	5ca2      	ldrb	r2, [r4, r2]
  33916a:	2a00      	cmp	r2, #0
  33916c:	d142      	bne.n	3391f4 <_ZN4Boat12UpdatePhysicEf+0x12b4>
  33916e:	25bc      	movs	r5, #188
  339170:	006d      	lsls	r5, r5, #1
  339172:	21fd      	movs	r1, #253
  339174:	5960      	ldr	r0, [r4, r5]
  339176:	0589      	lsls	r1, r1, #22
  339178:	f746 e808 	blx	27f18c <_stack+0x1ff18c>
  33917c:	2394      	movs	r3, #148
  33917e:	009b      	lsls	r3, r3, #2
  339180:	5160      	str	r0, [r4, r5]
  339182:	58e5      	ldr	r5, [r4, r3]
  339184:	980c      	ldr	r0, [sp, #48]
  339186:	6ae9      	ldr	r1, [r5, #44]
  339188:	f745 eb8c 	blx	27e8a4 <_stack+0x1fe8a4>
  33918c:	6cae      	ldr	r6, [r5, #72]
  33918e:	6b29      	ldr	r1, [r5, #48]
  339190:	1c07      	adds	r7, r0, #0
  339192:	9808      	ldr	r0, [sp, #32]
  339194:	f745 eb86 	blx	27e8a4 <_stack+0x1fe8a4>
  339198:	2280      	movs	r2, #128
  33919a:	0612      	lsls	r2, r2, #24
  33919c:	18b1      	adds	r1, r6, r2
  33919e:	f745 eff6 	blx	27f18c <_stack+0x1ff18c>
  3391a2:	1c39      	adds	r1, r7, #0
  3391a4:	4680      	mov	r8, r0
  3391a6:	1c30      	adds	r0, r6, #0
  3391a8:	f745 eff0 	blx	27f18c <_stack+0x1ff18c>
  3391ac:	6c29      	ldr	r1, [r5, #64]
  3391ae:	1c06      	adds	r6, r0, #0
  3391b0:	4640      	mov	r0, r8
  3391b2:	f745 ef14 	blx	27efdc <_stack+0x1fefdc>
  3391b6:	9002      	str	r0, [sp, #8]
  3391b8:	6c69      	ldr	r1, [r5, #68]
  3391ba:	1c30      	adds	r0, r6, #0
  3391bc:	f745 ef0e 	blx	27efdc <_stack+0x1fefdc>
  3391c0:	9004      	str	r0, [sp, #16]
  3391c2:	9802      	ldr	r0, [sp, #8]
  3391c4:	1c01      	adds	r1, r0, #0
  3391c6:	f745 efe2 	blx	27f18c <_stack+0x1ff18c>
  3391ca:	1c05      	adds	r5, r0, #0
  3391cc:	9804      	ldr	r0, [sp, #16]
  3391ce:	1c01      	adds	r1, r0, #0
  3391d0:	f745 efdc 	blx	27f18c <_stack+0x1ff18c>
  3391d4:	1c01      	adds	r1, r0, #0
  3391d6:	1c28      	adds	r0, r5, #0
  3391d8:	f745 ef00 	blx	27efdc <_stack+0x1fefdc>
  3391dc:	f745 ea6c 	blx	27e6b8 <_stack+0x1fe6b8>
  3391e0:	2100      	movs	r1, #0
  3391e2:	1c05      	adds	r5, r0, #0
  3391e4:	f745 eb28 	blx	27e838 <_stack+0x1fe838>
  3391e8:	2800      	cmp	r0, #0
  3391ea:	d000      	beq.n	3391ee <_ZN4Boat12UpdatePhysicEf+0x12ae>
  3391ec:	e2b5      	b.n	33975a <_ZN4Boat12UpdatePhysicEf+0x181a>
  3391ee:	69a3      	ldr	r3, [r4, #24]
  3391f0:	2600      	movs	r6, #0
  3391f2:	46b2      	mov	sl, r6
  3391f4:	2b00      	cmp	r3, #0
  3391f6:	d100      	bne.n	3391fa <_ZN4Boat12UpdatePhysicEf+0x12ba>
  3391f8:	e106      	b.n	339408 <_ZN4Boat12UpdatePhysicEf+0x14c8>
  3391fa:	222c      	movs	r2, #44
  3391fc:	5c9a      	ldrb	r2, [r3, r2]
  3391fe:	2a00      	cmp	r2, #0
  339200:	d000      	beq.n	339204 <_ZN4Boat12UpdatePhysicEf+0x12c4>
  339202:	e101      	b.n	339408 <_ZN4Boat12UpdatePhysicEf+0x14c8>
  339204:	2394      	movs	r3, #148
  339206:	009b      	lsls	r3, r3, #2
  339208:	58e5      	ldr	r5, [r4, r3]
  33920a:	6c2f      	ldr	r7, [r5, #64]
  33920c:	6c6e      	ldr	r6, [r5, #68]
  33920e:	1c39      	adds	r1, r7, #0
  339210:	1c38      	adds	r0, r7, #0
  339212:	f745 efbc 	blx	27f18c <_stack+0x1ff18c>
  339216:	1c31      	adds	r1, r6, #0
  339218:	4680      	mov	r8, r0
  33921a:	1c30      	adds	r0, r6, #0
  33921c:	f745 efb6 	blx	27f18c <_stack+0x1ff18c>
  339220:	1c01      	adds	r1, r0, #0
  339222:	4640      	mov	r0, r8
  339224:	f745 eeda 	blx	27efdc <_stack+0x1fefdc>
  339228:	23a7      	movs	r3, #167
  33922a:	009b      	lsls	r3, r3, #2
  33922c:	58e1      	ldr	r1, [r4, r3]
  33922e:	4681      	mov	r9, r0
  339230:	1c08      	adds	r0, r1, #0
  339232:	f745 efac 	blx	27f18c <_stack+0x1ff18c>
  339236:	4649      	mov	r1, r9
  339238:	4680      	mov	r8, r0
  33923a:	f745 ecd2 	blx	27ebe0 <_stack+0x1febe0>
  33923e:	2800      	cmp	r0, #0
  339240:	d100      	bne.n	339244 <_ZN4Boat12UpdatePhysicEf+0x1304>
  339242:	e236      	b.n	3396b2 <_ZN4Boat12UpdatePhysicEf+0x1772>
  339244:	4640      	mov	r0, r8
  339246:	4649      	mov	r1, r9
  339248:	f745 ef34 	blx	27f0b4 <_stack+0x1ff0b4>
  33924c:	4680      	mov	r8, r0
  33924e:	4641      	mov	r1, r8
  339250:	1c30      	adds	r0, r6, #0
  339252:	f745 ef9c 	blx	27f18c <_stack+0x1ff18c>
  339256:	4641      	mov	r1, r8
  339258:	6468      	str	r0, [r5, #68]
  33925a:	1c38      	adds	r0, r7, #0
  33925c:	f745 ef96 	blx	27f18c <_stack+0x1ff18c>
  339260:	6428      	str	r0, [r5, #64]
  339262:	2394      	movs	r3, #148
  339264:	009b      	lsls	r3, r3, #2
  339266:	58e5      	ldr	r5, [r4, r3]
  339268:	2208      	movs	r2, #8
  33926a:	882b      	ldrh	r3, [r5, #0]
  33926c:	4213      	tst	r3, r2
  33926e:	d004      	beq.n	33927a <_ZN4Boat12UpdatePhysicEf+0x133a>
  339270:	4393      	bics	r3, r2
  339272:	802b      	strh	r3, [r5, #0]
  339274:	2200      	movs	r2, #0
  339276:	238c      	movs	r3, #140
  339278:	50ea      	str	r2, [r5, r3]
  33927a:	6fae      	ldr	r6, [r5, #120]
  33927c:	9803      	ldr	r0, [sp, #12]
  33927e:	1c31      	adds	r1, r6, #0
  339280:	f745 ef84 	blx	27f18c <_stack+0x1ff18c>
  339284:	1c01      	adds	r1, r0, #0
  339286:	6c28      	ldr	r0, [r5, #64]
  339288:	f745 eea8 	blx	27efdc <_stack+0x1fefdc>
  33928c:	6428      	str	r0, [r5, #64]
  33928e:	9806      	ldr	r0, [sp, #24]
  339290:	1c31      	adds	r1, r6, #0
  339292:	f745 ef7c 	blx	27f18c <_stack+0x1ff18c>
  339296:	1c01      	adds	r1, r0, #0
  339298:	6c68      	ldr	r0, [r5, #68]
  33929a:	f745 eea0 	blx	27efdc <_stack+0x1fefdc>
  33929e:	6caa      	ldr	r2, [r5, #72]
  3392a0:	6468      	str	r0, [r5, #68]
  3392a2:	2380      	movs	r3, #128
  3392a4:	6ae9      	ldr	r1, [r5, #44]
  3392a6:	980c      	ldr	r0, [sp, #48]
  3392a8:	58ef      	ldr	r7, [r5, r3]
  3392aa:	4690      	mov	r8, r2
  3392ac:	f745 eafa 	blx	27e8a4 <_stack+0x1fe8a4>
  3392b0:	1c01      	adds	r1, r0, #0
  3392b2:	9806      	ldr	r0, [sp, #24]
  3392b4:	f745 ef6a 	blx	27f18c <_stack+0x1ff18c>
  3392b8:	6b29      	ldr	r1, [r5, #48]
  3392ba:	1c06      	adds	r6, r0, #0
  3392bc:	9808      	ldr	r0, [sp, #32]
  3392be:	f745 eaf2 	blx	27e8a4 <_stack+0x1fe8a4>
  3392c2:	1c01      	adds	r1, r0, #0
  3392c4:	9803      	ldr	r0, [sp, #12]
  3392c6:	f745 ef62 	blx	27f18c <_stack+0x1ff18c>
  3392ca:	1c01      	adds	r1, r0, #0
  3392cc:	1c30      	adds	r0, r6, #0
  3392ce:	f745 eaea 	blx	27e8a4 <_stack+0x1fe8a4>
  3392d2:	1c01      	adds	r1, r0, #0
  3392d4:	1c38      	adds	r0, r7, #0
  3392d6:	f745 ef5a 	blx	27f18c <_stack+0x1ff18c>
  3392da:	1c01      	adds	r1, r0, #0
  3392dc:	4640      	mov	r0, r8
  3392de:	f745 ee7e 	blx	27efdc <_stack+0x1fefdc>
  3392e2:	2394      	movs	r3, #148
  3392e4:	009b      	lsls	r3, r3, #2
  3392e6:	64a8      	str	r0, [r5, #72]
  3392e8:	58e5      	ldr	r5, [r4, r3]
  3392ea:	2208      	movs	r2, #8
  3392ec:	882b      	ldrh	r3, [r5, #0]
  3392ee:	4213      	tst	r3, r2
  3392f0:	d004      	beq.n	3392fc <_ZN4Boat12UpdatePhysicEf+0x13bc>
  3392f2:	4393      	bics	r3, r2
  3392f4:	802b      	strh	r3, [r5, #0]
  3392f6:	2200      	movs	r2, #0
  3392f8:	238c      	movs	r3, #140
  3392fa:	50ea      	str	r2, [r5, r3]
  3392fc:	6fae      	ldr	r6, [r5, #120]
  3392fe:	980a      	ldr	r0, [sp, #40]
  339300:	1c31      	adds	r1, r6, #0
  339302:	f745 ef44 	blx	27f18c <_stack+0x1ff18c>
  339306:	1c01      	adds	r1, r0, #0
  339308:	6c28      	ldr	r0, [r5, #64]
  33930a:	f745 ee68 	blx	27efdc <_stack+0x1fefdc>
  33930e:	6428      	str	r0, [r5, #64]
  339310:	980b      	ldr	r0, [sp, #44]
  339312:	1c31      	adds	r1, r6, #0
  339314:	f745 ef3a 	blx	27f18c <_stack+0x1ff18c>
  339318:	1c01      	adds	r1, r0, #0
  33931a:	6c68      	ldr	r0, [r5, #68]
  33931c:	f745 ee5e 	blx	27efdc <_stack+0x1fefdc>
  339320:	6cab      	ldr	r3, [r5, #72]
  339322:	6468      	str	r0, [r5, #68]
  339324:	990f      	ldr	r1, [sp, #60]
  339326:	4698      	mov	r8, r3
  339328:	4658      	mov	r0, fp
  33932a:	2380      	movs	r3, #128
  33932c:	58ef      	ldr	r7, [r5, r3]
  33932e:	f745 ee56 	blx	27efdc <_stack+0x1fefdc>
  339332:	21fc      	movs	r1, #252
  339334:	0589      	lsls	r1, r1, #22
  339336:	f745 ef2a 	blx	27f18c <_stack+0x1ff18c>
  33933a:	4930      	ldr	r1, [pc, #192]	(3393fc <_ZN4Boat12UpdatePhysicEf+0x14bc>)
  33933c:	f745 eeba 	blx	27f0b4 <_stack+0x1ff0b4>
  339340:	6ae9      	ldr	r1, [r5, #44]
  339342:	f745 eab0 	blx	27e8a4 <_stack+0x1fe8a4>
  339346:	1c01      	adds	r1, r0, #0
  339348:	980b      	ldr	r0, [sp, #44]
  33934a:	f745 ef20 	blx	27f18c <_stack+0x1ff18c>
  33934e:	990d      	ldr	r1, [sp, #52]
  339350:	1c06      	adds	r6, r0, #0
  339352:	980e      	ldr	r0, [sp, #56]
  339354:	f745 ee42 	blx	27efdc <_stack+0x1fefdc>
  339358:	21fc      	movs	r1, #252
  33935a:	0589      	lsls	r1, r1, #22
  33935c:	f745 ef16 	blx	27f18c <_stack+0x1ff18c>
  339360:	4926      	ldr	r1, [pc, #152]	(3393fc <_ZN4Boat12UpdatePhysicEf+0x14bc>)
  339362:	f745 eea8 	blx	27f0b4 <_stack+0x1ff0b4>
  339366:	6b29      	ldr	r1, [r5, #48]
  339368:	f745 ea9c 	blx	27e8a4 <_stack+0x1fe8a4>
  33936c:	1c01      	adds	r1, r0, #0
  33936e:	980a      	ldr	r0, [sp, #40]
  339370:	f745 ef0c 	blx	27f18c <_stack+0x1ff18c>
  339374:	1c01      	adds	r1, r0, #0
  339376:	1c30      	adds	r0, r6, #0
  339378:	f745 ea94 	blx	27e8a4 <_stack+0x1fe8a4>
  33937c:	1c01      	adds	r1, r0, #0
  33937e:	1c38      	adds	r0, r7, #0
  339380:	f745 ef04 	blx	27f18c <_stack+0x1ff18c>
  339384:	1c01      	adds	r1, r0, #0
  339386:	4640      	mov	r0, r8
  339388:	f745 ee28 	blx	27efdc <_stack+0x1fefdc>
  33938c:	64a8      	str	r0, [r5, #72]
  33938e:	4b1d      	ldr	r3, [pc, #116]	(339404 <_ZN4Boat12UpdatePhysicEf+0x14c4>)
  339390:	5ce2      	ldrb	r2, [r4, r3]
  339392:	2301      	movs	r3, #1
  339394:	4013      	ands	r3, r2
  339396:	f7ff f8ce 	bl	338536 <_ZN4Boat12UpdatePhysicEf+0x5f6>
  33939a:	22c6      	movs	r2, #198
  33939c:	2300      	movs	r3, #0
  33939e:	0052      	lsls	r2, r2, #1
  3393a0:	50a3      	str	r3, [r4, r2]
  3393a2:	22bc      	movs	r2, #188
  3393a4:	0052      	lsls	r2, r2, #1
  3393a6:	50a3      	str	r3, [r4, r2]
  3393a8:	22c8      	movs	r2, #200
  3393aa:	0052      	lsls	r2, r2, #1
  3393ac:	50a3      	str	r3, [r4, r2]
  3393ae:	22be      	movs	r2, #190
  3393b0:	0052      	lsls	r2, r2, #1
  3393b2:	50a3      	str	r3, [r4, r2]
  3393b4:	f7fe fec8 	bl	338148 <_ZN4Boat12UpdatePhysicEf+0x208>
  3393b8:	2600      	movs	r6, #0
  3393ba:	e607      	b.n	338fcc <_ZN4Boat12UpdatePhysicEf+0x108c>
  3393bc:	21fe      	movs	r1, #254
  3393be:	0589      	lsls	r1, r1, #22
  3393c0:	f7ff fa8a 	bl	3388d8 <_ZN4Boat12UpdatePhysicEf+0x998>
  3393c4:	21fe      	movs	r1, #254
  3393c6:	1c28      	adds	r0, r5, #0
  3393c8:	0589      	lsls	r1, r1, #22
  3393ca:	f745 e8da 	blx	27e580 <_stack+0x1fe580>
  3393ce:	2800      	cmp	r0, #0
  3393d0:	d100      	bne.n	3393d4 <_ZN4Boat12UpdatePhysicEf+0x1494>
  3393d2:	e0b8      	b.n	339546 <_ZN4Boat12UpdatePhysicEf+0x1606>
  3393d4:	25fe      	movs	r5, #254
  3393d6:	05ad      	lsls	r5, r5, #22
  3393d8:	f7ff fa6d 	bl	3388b6 <_ZN4Boat12UpdatePhysicEf+0x976>
  3393dc:	2e00      	cmp	r6, #0
  3393de:	d000      	beq.n	3393e2 <_ZN4Boat12UpdatePhysicEf+0x14a2>
  3393e0:	e65f      	b.n	3390a2 <_ZN4Boat12UpdatePhysicEf+0x1162>
  3393e2:	e7d4      	b.n	33938e <_ZN4Boat12UpdatePhysicEf+0x144e>
  3393e4:	23a8      	movs	r3, #168
  3393e6:	009b      	lsls	r3, r3, #2
  3393e8:	58e3      	ldr	r3, [r4, r3]
  3393ea:	469a      	mov	sl, r3
  3393ec:	e680      	b.n	3390f0 <_ZN4Boat12UpdatePhysicEf+0x11b0>
  3393ee:	46c0      	nop			(mov r8, r8)
  3393f0:	000033a4 	.word	0x000033a4
  3393f4:	3e99999a 	.word	0x3e99999a
  3393f8:	3e19999a 	.word	0x3e19999a
  3393fc:	42c80000 	.word	0x42c80000
  339400:	0000043c 	.word	0x0000043c
  339404:	00000225 	.word	0x00000225
  339408:	6b1a      	ldr	r2, [r3, #48]
  33940a:	219c      	movs	r1, #156
  33940c:	2680      	movs	r6, #128
  33940e:	5850      	ldr	r0, [r2, r1]
  339410:	0636      	lsls	r6, r6, #24
  339412:	21a0      	movs	r1, #160
  339414:	1980      	adds	r0, r0, r6
  339416:	2698      	movs	r6, #152
  339418:	5851      	ldr	r1, [r2, r1]
  33941a:	5992      	ldr	r2, [r2, r6]
  33941c:	2680      	movs	r6, #128
  33941e:	0636      	lsls	r6, r6, #24
  339420:	1992      	adds	r2, r2, r6
  339422:	ad13      	add	r5, sp, #76
  339424:	9213      	str	r2, [sp, #76]
  339426:	198a      	adds	r2, r1, r6
  339428:	6068      	str	r0, [r5, #4]
  33942a:	60aa      	str	r2, [r5, #8]
  33942c:	6b1e      	ldr	r6, [r3, #48]
  33942e:	6b30      	ldr	r0, [r6, #48]
  339430:	f745 ebd6 	blx	27ebe0 <_stack+0x1febe0>
  339434:	2800      	cmp	r0, #0
  339436:	d005      	beq.n	339444 <_ZN4Boat12UpdatePhysicEf+0x1504>
  339438:	6ab3      	ldr	r3, [r6, #40]
  33943a:	9313      	str	r3, [sp, #76]
  33943c:	6af3      	ldr	r3, [r6, #44]
  33943e:	606b      	str	r3, [r5, #4]
  339440:	6b33      	ldr	r3, [r6, #48]
  339442:	60ab      	str	r3, [r5, #8]
  339444:	23b4      	movs	r3, #180
  339446:	005b      	lsls	r3, r3, #1
  339448:	58e3      	ldr	r3, [r4, r3]
  33944a:	2694      	movs	r6, #148
  33944c:	00b6      	lsls	r6, r6, #2
  33944e:	469a      	mov	sl, r3
  339450:	23b6      	movs	r3, #182
  339452:	005b      	lsls	r3, r3, #1
  339454:	58e3      	ldr	r3, [r4, r3]
  339456:	2700      	movs	r7, #0
  339458:	4698      	mov	r8, r3
  33945a:	59a3      	ldr	r3, [r4, r6]
  33945c:	6c18      	ldr	r0, [r3, #64]
  33945e:	9003      	str	r0, [sp, #12]
  339460:	6c5b      	ldr	r3, [r3, #68]
  339462:	1c28      	adds	r0, r5, #0
  339464:	60af      	str	r7, [r5, #8]
  339466:	9304      	str	r3, [sp, #16]
  339468:	f756 fd06 	bl	28fe78 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  33946c:	9913      	ldr	r1, [sp, #76]
  33946e:	686a      	ldr	r2, [r5, #4]
  339470:	68a8      	ldr	r0, [r5, #8]
  339472:	4689      	mov	r9, r1
  339474:	1c39      	adds	r1, r7, #0
  339476:	4693      	mov	fp, r2
  339478:	f745 ee88 	blx	27f18c <_stack+0x1ff18c>
  33947c:	4649      	mov	r1, r9
  33947e:	1c05      	adds	r5, r0, #0
  339480:	4650      	mov	r0, sl
  339482:	f745 ee84 	blx	27f18c <_stack+0x1ff18c>
  339486:	4659      	mov	r1, fp
  339488:	9002      	str	r0, [sp, #8]
  33948a:	4640      	mov	r0, r8
  33948c:	f745 ee7e 	blx	27f18c <_stack+0x1ff18c>
  339490:	1c01      	adds	r1, r0, #0
  339492:	9802      	ldr	r0, [sp, #8]
  339494:	f745 eda2 	blx	27efdc <_stack+0x1fefdc>
  339498:	1c29      	adds	r1, r5, #0
  33949a:	f745 eda0 	blx	27efdc <_stack+0x1fefdc>
  33949e:	1c39      	adds	r1, r7, #0
  3394a0:	f745 eb9e 	blx	27ebe0 <_stack+0x1febe0>
  3394a4:	2800      	cmp	r0, #0
  3394a6:	d155      	bne.n	339554 <_ZN4Boat12UpdatePhysicEf+0x1614>
  3394a8:	4649      	mov	r1, r9
  3394aa:	9803      	ldr	r0, [sp, #12]
  3394ac:	f745 ee6e 	blx	27f18c <_stack+0x1ff18c>
  3394b0:	4659      	mov	r1, fp
  3394b2:	4681      	mov	r9, r0
  3394b4:	9804      	ldr	r0, [sp, #16]
  3394b6:	f745 ee6a 	blx	27f18c <_stack+0x1ff18c>
  3394ba:	1c01      	adds	r1, r0, #0
  3394bc:	4648      	mov	r0, r9
  3394be:	f745 ed8e 	blx	27efdc <_stack+0x1fefdc>
  3394c2:	1c01      	adds	r1, r0, #0
  3394c4:	1c28      	adds	r0, r5, #0
  3394c6:	f745 ed8a 	blx	27efdc <_stack+0x1fefdc>
  3394ca:	1c39      	adds	r1, r7, #0
  3394cc:	f745 eb88 	blx	27ebe0 <_stack+0x1febe0>
  3394d0:	2800      	cmp	r0, #0
  3394d2:	d13f      	bne.n	339554 <_ZN4Boat12UpdatePhysicEf+0x1614>
  3394d4:	59a5      	ldr	r5, [r4, r6]
  3394d6:	2208      	movs	r2, #8
  3394d8:	882b      	ldrh	r3, [r5, #0]
  3394da:	4213      	tst	r3, r2
  3394dc:	d003      	beq.n	3394e6 <_ZN4Boat12UpdatePhysicEf+0x15a6>
  3394de:	4393      	bics	r3, r2
  3394e0:	802b      	strh	r3, [r5, #0]
  3394e2:	238c      	movs	r3, #140
  3394e4:	50ef      	str	r7, [r5, r3]
  3394e6:	6ce8      	ldr	r0, [r5, #76]
  3394e8:	4651      	mov	r1, sl
  3394ea:	f745 ed78 	blx	27efdc <_stack+0x1fefdc>
  3394ee:	4641      	mov	r1, r8
  3394f0:	64e8      	str	r0, [r5, #76]
  3394f2:	6d28      	ldr	r0, [r5, #80]
  3394f4:	f745 ed72 	blx	27efdc <_stack+0x1fefdc>
  3394f8:	6528      	str	r0, [r5, #80]
  3394fa:	980c      	ldr	r0, [sp, #48]
  3394fc:	6ae9      	ldr	r1, [r5, #44]
  3394fe:	f745 e9d2 	blx	27e8a4 <_stack+0x1fe8a4>
  339502:	1c01      	adds	r1, r0, #0
  339504:	4640      	mov	r0, r8
  339506:	f745 ee42 	blx	27f18c <_stack+0x1ff18c>
  33950a:	6b29      	ldr	r1, [r5, #48]
  33950c:	1c06      	adds	r6, r0, #0
  33950e:	9808      	ldr	r0, [sp, #32]
  339510:	f745 e9c8 	blx	27e8a4 <_stack+0x1fe8a4>
  339514:	1c01      	adds	r1, r0, #0
  339516:	4650      	mov	r0, sl
  339518:	f745 ee38 	blx	27f18c <_stack+0x1ff18c>
  33951c:	1c01      	adds	r1, r0, #0
  33951e:	1c30      	adds	r0, r6, #0
  339520:	f745 e9c0 	blx	27e8a4 <_stack+0x1fe8a4>
  339524:	6d6f      	ldr	r7, [r5, #84]
  339526:	1c01      	adds	r1, r0, #0
  339528:	1c38      	adds	r0, r7, #0
  33952a:	f745 ed58 	blx	27efdc <_stack+0x1fefdc>
  33952e:	6568      	str	r0, [r5, #84]
  339530:	69a2      	ldr	r2, [r4, #24]
  339532:	232c      	movs	r3, #44
  339534:	2100      	movs	r1, #0
  339536:	54d1      	strb	r1, [r2, r3]
  339538:	33fa      	adds	r3, #250
  33953a:	33ff      	adds	r3, #255
  33953c:	5ce2      	ldrb	r2, [r4, r3]
  33953e:	2301      	movs	r3, #1
  339540:	4013      	ands	r3, r2
  339542:	f7fe fff8 	bl	338536 <_ZN4Boat12UpdatePhysicEf+0x5f6>
  339546:	1c28      	adds	r0, r5, #0
  339548:	4999      	ldr	r1, [pc, #612]	(3397b0 <_ZN4Boat12UpdatePhysicEf+0x1870>)
  33954a:	f745 ed24 	blx	27ef94 <_stack+0x1fef94>
  33954e:	1c05      	adds	r5, r0, #0
  339550:	f7ff f9b1 	bl	3388b6 <_ZN4Boat12UpdatePhysicEf+0x976>
  339554:	2394      	movs	r3, #148
  339556:	009b      	lsls	r3, r3, #2
  339558:	58e2      	ldr	r2, [r4, r3]
  33955a:	2500      	movs	r5, #0
  33955c:	6455      	str	r5, [r2, #68]
  33955e:	6415      	str	r5, [r2, #64]
  339560:	58e3      	ldr	r3, [r4, r3]
  339562:	649d      	str	r5, [r3, #72]
  339564:	2384      	movs	r3, #132
  339566:	58e3      	ldr	r3, [r4, r3]
  339568:	2b00      	cmp	r3, #0
  33956a:	dd0b      	ble.n	339584 <_ZN4Boat12UpdatePhysicEf+0x1644>
  33956c:	2200      	movs	r2, #0
  33956e:	2300      	movs	r3, #0
  339570:	2688      	movs	r6, #136
  339572:	2084      	movs	r0, #132
  339574:	59a1      	ldr	r1, [r4, r6]
  339576:	3301      	adds	r3, #1
  339578:	1889      	adds	r1, r1, r2
  33957a:	630d      	str	r5, [r1, #48]
  33957c:	5821      	ldr	r1, [r4, r0]
  33957e:	3248      	adds	r2, #72
  339580:	4299      	cmp	r1, r3
  339582:	dcf7      	bgt.n	339574 <_ZN4Boat12UpdatePhysicEf+0x1634>
  339584:	229a      	movs	r2, #154
  339586:	2300      	movs	r3, #0
  339588:	0052      	lsls	r2, r2, #1
  33958a:	50a3      	str	r3, [r4, r2]
  33958c:	229c      	movs	r2, #156
  33958e:	0052      	lsls	r2, r2, #1
  339590:	50a3      	str	r3, [r4, r2]
  339592:	229e      	movs	r2, #158
  339594:	0052      	lsls	r2, r2, #1
  339596:	50a3      	str	r3, [r4, r2]
  339598:	2294      	movs	r2, #148
  33959a:	0052      	lsls	r2, r2, #1
  33959c:	50a3      	str	r3, [r4, r2]
  33959e:	2296      	movs	r2, #150
  3395a0:	0052      	lsls	r2, r2, #1
  3395a2:	50a3      	str	r3, [r4, r2]
  3395a4:	2298      	movs	r2, #152
  3395a6:	0052      	lsls	r2, r2, #1
  3395a8:	50a3      	str	r3, [r4, r2]
  3395aa:	e7c1      	b.n	339530 <_ZN4Boat12UpdatePhysicEf+0x15f0>
  3395ac:	4b81      	ldr	r3, [pc, #516]	(3397b4 <_ZN4Boat12UpdatePhysicEf+0x1874>)
  3395ae:	9a07      	ldr	r2, [sp, #28]
  3395b0:	58d5      	ldr	r5, [r2, r3]
  3395b2:	6828      	ldr	r0, [r5, #0]
  3395b4:	6803      	ldr	r3, [r0, #0]
  3395b6:	6c5b      	ldr	r3, [r3, #68]
  3395b8:	4798      	blx	r3
  3395ba:	2800      	cmp	r0, #0
  3395bc:	d100      	bne.n	3395c0 <_ZN4Boat12UpdatePhysicEf+0x1680>
  3395be:	e59d      	b.n	3390fc <_ZN4Boat12UpdatePhysicEf+0x11bc>
  3395c0:	4650      	mov	r0, sl
  3395c2:	f745 eb8c 	blx	27ecdc <_stack+0x1fecdc>
  3395c6:	9008      	str	r0, [sp, #32]
  3395c8:	9109      	str	r1, [sp, #36]
  3395ca:	23bc      	movs	r3, #188
  3395cc:	005b      	lsls	r3, r3, #1
  3395ce:	58e0      	ldr	r0, [r4, r3]
  3395d0:	f745 eb84 	blx	27ecdc <_stack+0x1fecdc>
  3395d4:	4b73      	ldr	r3, [pc, #460]	(3397a4 <_ZN4Boat12UpdatePhysicEf+0x1864>)
  3395d6:	4a72      	ldr	r2, [pc, #456]	(3397a0 <_ZN4Boat12UpdatePhysicEf+0x1860>)
  3395d8:	f745 ec6a 	blx	27eeb0 <_stack+0x1feeb0>
  3395dc:	4a72      	ldr	r2, [pc, #456]	(3397a8 <_ZN4Boat12UpdatePhysicEf+0x1868>)
  3395de:	4b73      	ldr	r3, [pc, #460]	(3397ac <_ZN4Boat12UpdatePhysicEf+0x186c>)
  3395e0:	f745 ecc0 	blx	27ef64 <_stack+0x1fef64>
  3395e4:	1c02      	adds	r2, r0, #0
  3395e6:	1c0b      	adds	r3, r1, #0
  3395e8:	9808      	ldr	r0, [sp, #32]
  3395ea:	9909      	ldr	r1, [sp, #36]
  3395ec:	f745 ec60 	blx	27eeb0 <_stack+0x1feeb0>
  3395f0:	f745 ead8 	blx	27eba4 <_stack+0x1feba4>
  3395f4:	4680      	mov	r8, r0
  3395f6:	6828      	ldr	r0, [r5, #0]
  3395f8:	ad1c      	add	r5, sp, #112
  3395fa:	af19      	add	r7, sp, #100
  3395fc:	6803      	ldr	r3, [r0, #0]
  3395fe:	6c5b      	ldr	r3, [r3, #68]
  339600:	4798      	blx	r3
  339602:	6803      	ldr	r3, [r0, #0]
  339604:	1c01      	adds	r1, r0, #0
  339606:	1c28      	adds	r0, r5, #0
  339608:	6ddb      	ldr	r3, [r3, #92]
  33960a:	4798      	blx	r3
  33960c:	6823      	ldr	r3, [r4, #0]
  33960e:	1c38      	adds	r0, r7, #0
  339610:	1c21      	adds	r1, r4, #0
  339612:	6ddb      	ldr	r3, [r3, #92]
  339614:	4798      	blx	r3
  339616:	9919      	ldr	r1, [sp, #100]
  339618:	981c      	ldr	r0, [sp, #112]
  33961a:	f745 e944 	blx	27e8a4 <_stack+0x1fe8a4>
  33961e:	6879      	ldr	r1, [r7, #4]
  339620:	4682      	mov	sl, r0
  339622:	6868      	ldr	r0, [r5, #4]
  339624:	f745 e93e 	blx	27e8a4 <_stack+0x1fe8a4>
  339628:	68b9      	ldr	r1, [r7, #8]
  33962a:	4681      	mov	r9, r0
  33962c:	68a8      	ldr	r0, [r5, #8]
  33962e:	f745 e93a 	blx	27e8a4 <_stack+0x1fe8a4>
  339632:	6823      	ldr	r3, [r4, #0]
  339634:	ad16      	add	r5, sp, #88
  339636:	4683      	mov	fp, r0
  339638:	6e9b      	ldr	r3, [r3, #104]
  33963a:	1c28      	adds	r0, r5, #0
  33963c:	1c21      	adds	r1, r4, #0
  33963e:	4798      	blx	r3
  339640:	9916      	ldr	r1, [sp, #88]
  339642:	4650      	mov	r0, sl
  339644:	f745 eda2 	blx	27f18c <_stack+0x1ff18c>
  339648:	6869      	ldr	r1, [r5, #4]
  33964a:	1c07      	adds	r7, r0, #0
  33964c:	4648      	mov	r0, r9
  33964e:	f745 ed9e 	blx	27f18c <_stack+0x1ff18c>
  339652:	1c01      	adds	r1, r0, #0
  339654:	1c38      	adds	r0, r7, #0
  339656:	f745 ecc2 	blx	27efdc <_stack+0x1fefdc>
  33965a:	68a9      	ldr	r1, [r5, #8]
  33965c:	1c07      	adds	r7, r0, #0
  33965e:	4658      	mov	r0, fp
  339660:	f745 ed94 	blx	27f18c <_stack+0x1ff18c>
  339664:	1c01      	adds	r1, r0, #0
  339666:	1c38      	adds	r0, r7, #0
  339668:	f745 ecb8 	blx	27efdc <_stack+0x1fefdc>
  33966c:	4952      	ldr	r1, [pc, #328]	(3397b8 <_ZN4Boat12UpdatePhysicEf+0x1878>)
  33966e:	f745 ed22 	blx	27f0b4 <_stack+0x1ff0b4>
  339672:	4952      	ldr	r1, [pc, #328]	(3397bc <_ZN4Boat12UpdatePhysicEf+0x187c>)
  339674:	27fe      	movs	r7, #254
  339676:	05bf      	lsls	r7, r7, #22
  339678:	1c05      	adds	r5, r0, #0
  33967a:	9027      	str	r0, [sp, #156]
  33967c:	9126      	str	r1, [sp, #152]
  33967e:	9725      	str	r7, [sp, #148]
  339680:	f745 eaae 	blx	27ebe0 <_stack+0x1febe0>
  339684:	ab26      	add	r3, sp, #152
  339686:	2800      	cmp	r0, #0
  339688:	d107      	bne.n	33969a <_ZN4Boat12UpdatePhysicEf+0x175a>
  33968a:	1c28      	adds	r0, r5, #0
  33968c:	1c39      	adds	r1, r7, #0
  33968e:	f745 eaa8 	blx	27ebe0 <_stack+0x1febe0>
  339692:	ab27      	add	r3, sp, #156
  339694:	2800      	cmp	r0, #0
  339696:	d100      	bne.n	33969a <_ZN4Boat12UpdatePhysicEf+0x175a>
  339698:	ab25      	add	r3, sp, #148
  33969a:	6819      	ldr	r1, [r3, #0]
  33969c:	4640      	mov	r0, r8
  33969e:	f745 ed76 	blx	27f18c <_stack+0x1ff18c>
  3396a2:	4947      	ldr	r1, [pc, #284]	(3397c0 <_ZN4Boat12UpdatePhysicEf+0x1880>)
  3396a4:	f745 ed72 	blx	27f18c <_stack+0x1ff18c>
  3396a8:	4641      	mov	r1, r8
  3396aa:	f745 ec98 	blx	27efdc <_stack+0x1fefdc>
  3396ae:	4682      	mov	sl, r0
  3396b0:	e524      	b.n	3390fc <_ZN4Boat12UpdatePhysicEf+0x11bc>
  3396b2:	4640      	mov	r0, r8
  3396b4:	4649      	mov	r1, r9
  3396b6:	f744 ef64 	blx	27e580 <_stack+0x1fe580>
  3396ba:	2800      	cmp	r0, #0
  3396bc:	d000      	beq.n	3396c0 <_ZN4Boat12UpdatePhysicEf+0x1780>
  3396be:	e5d0      	b.n	339262 <_ZN4Boat12UpdatePhysicEf+0x1322>
  3396c0:	23f5      	movs	r3, #245
  3396c2:	009b      	lsls	r3, r3, #2
  3396c4:	58e0      	ldr	r0, [r4, r3]
  3396c6:	4651      	mov	r1, sl
  3396c8:	f745 ea8a 	blx	27ebe0 <_stack+0x1febe0>
  3396cc:	2800      	cmp	r0, #0
  3396ce:	d15f      	bne.n	339790 <_ZN4Boat12UpdatePhysicEf+0x1850>
  3396d0:	2000      	movs	r0, #0
  3396d2:	1c06      	adds	r6, r0, #0
  3396d4:	9902      	ldr	r1, [sp, #8]
  3396d6:	f745 e8e6 	blx	27e8a4 <_stack+0x1fe8a4>
  3396da:	9904      	ldr	r1, [sp, #16]
  3396dc:	1c07      	adds	r7, r0, #0
  3396de:	1c30      	adds	r0, r6, #0
  3396e0:	f745 e8e0 	blx	27e8a4 <_stack+0x1fe8a4>
  3396e4:	882b      	ldrh	r3, [r5, #0]
  3396e6:	2208      	movs	r2, #8
  3396e8:	1c06      	adds	r6, r0, #0
  3396ea:	4213      	tst	r3, r2
  3396ec:	d004      	beq.n	3396f8 <_ZN4Boat12UpdatePhysicEf+0x17b8>
  3396ee:	4393      	bics	r3, r2
  3396f0:	802b      	strh	r3, [r5, #0]
  3396f2:	2200      	movs	r2, #0
  3396f4:	238c      	movs	r3, #140
  3396f6:	50ea      	str	r2, [r5, r3]
  3396f8:	6ce8      	ldr	r0, [r5, #76]
  3396fa:	1c39      	adds	r1, r7, #0
  3396fc:	f745 ec6e 	blx	27efdc <_stack+0x1fefdc>
  339700:	1c31      	adds	r1, r6, #0
  339702:	64e8      	str	r0, [r5, #76]
  339704:	6d28      	ldr	r0, [r5, #80]
  339706:	f745 ec6a 	blx	27efdc <_stack+0x1fefdc>
  33970a:	6d69      	ldr	r1, [r5, #84]
  33970c:	6528      	str	r0, [r5, #80]
  33970e:	980c      	ldr	r0, [sp, #48]
  339710:	4688      	mov	r8, r1
  339712:	6ae9      	ldr	r1, [r5, #44]
  339714:	f745 e8c6 	blx	27e8a4 <_stack+0x1fe8a4>
  339718:	1c01      	adds	r1, r0, #0
  33971a:	1c30      	adds	r0, r6, #0
  33971c:	f745 ed36 	blx	27f18c <_stack+0x1ff18c>
  339720:	6b29      	ldr	r1, [r5, #48]
  339722:	1c06      	adds	r6, r0, #0
  339724:	9808      	ldr	r0, [sp, #32]
  339726:	f745 e8be 	blx	27e8a4 <_stack+0x1fe8a4>
  33972a:	1c01      	adds	r1, r0, #0
  33972c:	1c38      	adds	r0, r7, #0
  33972e:	f745 ed2e 	blx	27f18c <_stack+0x1ff18c>
  339732:	1c01      	adds	r1, r0, #0
  339734:	1c30      	adds	r0, r6, #0
  339736:	f745 e8b6 	blx	27e8a4 <_stack+0x1fe8a4>
  33973a:	1c01      	adds	r1, r0, #0
  33973c:	4640      	mov	r0, r8
  33973e:	f745 ec4e 	blx	27efdc <_stack+0x1fefdc>
  339742:	6568      	str	r0, [r5, #84]
  339744:	e58d      	b.n	339262 <_ZN4Boat12UpdatePhysicEf+0x1322>
  339746:	23a8      	movs	r3, #168
  339748:	009b      	lsls	r3, r3, #2
  33974a:	1c28      	adds	r0, r5, #0
  33974c:	58e1      	ldr	r1, [r4, r3]
  33974e:	e4c9      	b.n	3390e4 <_ZN4Boat12UpdatePhysicEf+0x11a4>
  339750:	4641      	mov	r1, r8
  339752:	46c1      	mov	r9, r8
  339754:	6a8e      	ldr	r6, [r1, #40]
  339756:	f7ff fa20 	bl	338b9a <_ZN4Boat12UpdatePhysicEf+0xc5a>
  33975a:	23ac      	movs	r3, #172
  33975c:	58e0      	ldr	r0, [r4, r3]
  33975e:	4919      	ldr	r1, [pc, #100]	(3397c4 <_ZN4Boat12UpdatePhysicEf+0x1884>)
  339760:	f745 ed14 	blx	27f18c <_stack+0x1ff18c>
  339764:	1c29      	adds	r1, r5, #0
  339766:	f745 eca6 	blx	27f0b4 <_stack+0x1ff0b4>
  33976a:	21fd      	movs	r1, #253
  33976c:	0589      	lsls	r1, r1, #22
  33976e:	f745 ed0e 	blx	27f18c <_stack+0x1ff18c>
  339772:	1c05      	adds	r5, r0, #0
  339774:	1c29      	adds	r1, r5, #0
  339776:	9802      	ldr	r0, [sp, #8]
  339778:	f745 ed08 	blx	27f18c <_stack+0x1ff18c>
  33977c:	1c29      	adds	r1, r5, #0
  33977e:	9002      	str	r0, [sp, #8]
  339780:	9804      	ldr	r0, [sp, #16]
  339782:	f745 ed04 	blx	27f18c <_stack+0x1ff18c>
  339786:	9004      	str	r0, [sp, #16]
  339788:	2000      	movs	r0, #0
  33978a:	69a3      	ldr	r3, [r4, #24]
  33978c:	4682      	mov	sl, r0
  33978e:	e531      	b.n	3391f4 <_ZN4Boat12UpdatePhysicEf+0x12b4>
  339790:	23b6      	movs	r3, #182
  339792:	005b      	lsls	r3, r3, #1
  339794:	58e6      	ldr	r6, [r4, r3]
  339796:	23b4      	movs	r3, #180
  339798:	005b      	lsls	r3, r3, #1
  33979a:	58e0      	ldr	r0, [r4, r3]
  33979c:	e79a      	b.n	3396d4 <_ZN4Boat12UpdatePhysicEf+0x1794>
  33979e:	46c0      	nop			(mov r8, r8)
  3397a0:	66666666 	.word	0x66666666
  3397a4:	bfe66666 	.word	0xbfe66666
  3397a8:	00000000 	.word	0x00000000
  3397ac:	3ff00000 	.word	0x3ff00000
  3397b0:	3fcf1bbd 	.word	0x3fcf1bbd
  3397b4:	00002844 	.word	0x00002844
  3397b8:	458ca000 	.word	0x458ca000
  3397bc:	bf800000 	.word	0xbf800000
  3397c0:	3f2b851f 	.word	0x3f2b851f
  3397c4:	40a00000 	.word	0x40a00000
