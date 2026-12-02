/* _ZN10Helicopter10stepPhysicEv
 * Helicopter::stepPhysic()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49298
 * Address: 0x0033e9c1  Size: 0x4f4
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Helicopter
 * Source file candidate: Helicopter.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49298
 * Status: analysis listing
 */

0033e9c0 <_ZN10Helicopter10stepPhysicEv>:
  33e9c0:	b5f0      	push	{r4, r5, r6, r7, lr}
  33e9c2:	465f      	mov	r7, fp
  33e9c4:	4656      	mov	r6, sl
  33e9c6:	464d      	mov	r5, r9
  33e9c8:	4644      	mov	r4, r8
  33e9ca:	b4f0      	push	{r4, r5, r6, r7}
  33e9cc:	4a9f      	ldr	r2, [pc, #636]	(33ec4c <_ZN10Helicopter10stepPhysicEv+0x28c>)
  33e9ce:	b09b      	sub	sp, #108
  33e9d0:	1c04      	adds	r4, r0, #0
  33e9d2:	447a      	add	r2, pc
  33e9d4:	9200      	str	r2, [sp, #0]
  33e9d6:	6900      	ldr	r0, [r0, #16]
  33e9d8:	268e      	movs	r6, #142
  33e9da:	00b6      	lsls	r6, r6, #2
  33e9dc:	6803      	ldr	r3, [r0, #0]
  33e9de:	278f      	movs	r7, #143
  33e9e0:	00bf      	lsls	r7, r7, #2
  33e9e2:	6b9b      	ldr	r3, [r3, #56]
  33e9e4:	4798      	blx	r3
  33e9e6:	2391      	movs	r3, #145
  33e9e8:	1c05      	adds	r5, r0, #0
  33e9ea:	009a      	lsls	r2, r3, #2
  33e9ec:	6829      	ldr	r1, [r5, #0]
  33e9ee:	59a0      	ldr	r0, [r4, r6]
  33e9f0:	4692      	mov	sl, r2
  33e9f2:	f740 ebcc 	blx	27f18c <_stack+0x1ff18c>
  33e9f6:	6929      	ldr	r1, [r5, #16]
  33e9f8:	4680      	mov	r8, r0
  33e9fa:	59e0      	ldr	r0, [r4, r7]
  33e9fc:	f740 ebc6 	blx	27f18c <_stack+0x1ff18c>
  33ea00:	1c01      	adds	r1, r0, #0
  33ea02:	4640      	mov	r0, r8
  33ea04:	f740 eaea 	blx	27efdc <_stack+0x1fefdc>
  33ea08:	2390      	movs	r3, #144
  33ea0a:	009a      	lsls	r2, r3, #2
  33ea0c:	6a29      	ldr	r1, [r5, #32]
  33ea0e:	4681      	mov	r9, r0
  33ea10:	58a0      	ldr	r0, [r4, r2]
  33ea12:	4690      	mov	r8, r2
  33ea14:	f740 ebba 	blx	27f18c <_stack+0x1ff18c>
  33ea18:	1c01      	adds	r1, r0, #0
  33ea1a:	4648      	mov	r0, r9
  33ea1c:	f740 eade 	blx	27efdc <_stack+0x1fefdc>
  33ea20:	4653      	mov	r3, sl
  33ea22:	2292      	movs	r2, #146
  33ea24:	50e0      	str	r0, [r4, r3]
  33ea26:	6869      	ldr	r1, [r5, #4]
  33ea28:	0093      	lsls	r3, r2, #2
  33ea2a:	59a0      	ldr	r0, [r4, r6]
  33ea2c:	469a      	mov	sl, r3
  33ea2e:	f740 ebae 	blx	27f18c <_stack+0x1ff18c>
  33ea32:	6969      	ldr	r1, [r5, #20]
  33ea34:	4681      	mov	r9, r0
  33ea36:	59e0      	ldr	r0, [r4, r7]
  33ea38:	f740 eba8 	blx	27f18c <_stack+0x1ff18c>
  33ea3c:	1c01      	adds	r1, r0, #0
  33ea3e:	4648      	mov	r0, r9
  33ea40:	f740 eacc 	blx	27efdc <_stack+0x1fefdc>
  33ea44:	4642      	mov	r2, r8
  33ea46:	6a69      	ldr	r1, [r5, #36]
  33ea48:	4681      	mov	r9, r0
  33ea4a:	58a0      	ldr	r0, [r4, r2]
  33ea4c:	f740 eb9e 	blx	27f18c <_stack+0x1ff18c>
  33ea50:	1c01      	adds	r1, r0, #0
  33ea52:	4648      	mov	r0, r9
  33ea54:	f740 eac2 	blx	27efdc <_stack+0x1fefdc>
  33ea58:	4653      	mov	r3, sl
  33ea5a:	50e0      	str	r0, [r4, r3]
  33ea5c:	68a9      	ldr	r1, [r5, #8]
  33ea5e:	59a0      	ldr	r0, [r4, r6]
  33ea60:	f740 eb94 	blx	27f18c <_stack+0x1ff18c>
  33ea64:	69a9      	ldr	r1, [r5, #24]
  33ea66:	1c06      	adds	r6, r0, #0
  33ea68:	59e0      	ldr	r0, [r4, r7]
  33ea6a:	f740 eb90 	blx	27f18c <_stack+0x1ff18c>
  33ea6e:	1c01      	adds	r1, r0, #0
  33ea70:	1c30      	adds	r0, r6, #0
  33ea72:	f740 eab4 	blx	27efdc <_stack+0x1fefdc>
  33ea76:	4642      	mov	r2, r8
  33ea78:	6aa9      	ldr	r1, [r5, #40]
  33ea7a:	1c06      	adds	r6, r0, #0
  33ea7c:	58a0      	ldr	r0, [r4, r2]
  33ea7e:	f740 eb86 	blx	27f18c <_stack+0x1ff18c>
  33ea82:	1c01      	adds	r1, r0, #0
  33ea84:	1c30      	adds	r0, r6, #0
  33ea86:	f740 eaaa 	blx	27efdc <_stack+0x1fefdc>
  33ea8a:	2393      	movs	r3, #147
  33ea8c:	009b      	lsls	r3, r3, #2
  33ea8e:	50e0      	str	r0, [r4, r3]
  33ea90:	2394      	movs	r3, #148
  33ea92:	009b      	lsls	r3, r3, #2
  33ea94:	58e7      	ldr	r7, [r4, r3]
  33ea96:	1c05      	adds	r5, r0, #0
  33ea98:	496d      	ldr	r1, [pc, #436]	(33ec50 <_ZN10Helicopter10stepPhysicEv+0x290>)
  33ea9a:	68b8      	ldr	r0, [r7, #8]
  33ea9c:	f740 eb76 	blx	27f18c <_stack+0x1ff18c>
  33eaa0:	2388      	movs	r3, #136
  33eaa2:	58e6      	ldr	r6, [r4, r3]
  33eaa4:	4683      	mov	fp, r0
  33eaa6:	6df1      	ldr	r1, [r6, #92]
  33eaa8:	6970      	ldr	r0, [r6, #20]
  33eaaa:	f740 ea98 	blx	27efdc <_stack+0x1fefdc>
  33eaae:	2390      	movs	r3, #144
  33eab0:	199b      	adds	r3, r3, r6
  33eab2:	6959      	ldr	r1, [r3, #20]
  33eab4:	469a      	mov	sl, r3
  33eab6:	f740 ea92 	blx	27efdc <_stack+0x1fefdc>
  33eaba:	22d8      	movs	r2, #216
  33eabc:	1992      	adds	r2, r2, r6
  33eabe:	6951      	ldr	r1, [r2, #20]
  33eac0:	4690      	mov	r8, r2
  33eac2:	f740 ea8c 	blx	27efdc <_stack+0x1fefdc>
  33eac6:	2384      	movs	r3, #132
  33eac8:	4681      	mov	r9, r0
  33eaca:	58e0      	ldr	r0, [r4, r3]
  33eacc:	f740 e960 	blx	27ed90 <_stack+0x1fed90>
  33ead0:	1c01      	adds	r1, r0, #0
  33ead2:	4648      	mov	r0, r9
  33ead4:	f740 eaee 	blx	27f0b4 <_stack+0x1ff0b4>
  33ead8:	1c29      	adds	r1, r5, #0
  33eada:	f73f eee4 	blx	27e8a4 <_stack+0x1fe8a4>
  33eade:	495c      	ldr	r1, [pc, #368]	(33ec50 <_ZN10Helicopter10stepPhysicEv+0x290>)
  33eae0:	4681      	mov	r9, r0
  33eae2:	6878      	ldr	r0, [r7, #4]
  33eae4:	f740 eb52 	blx	27f18c <_stack+0x1ff18c>
  33eae8:	ad17      	add	r5, sp, #92
  33eaea:	465b      	mov	r3, fp
  33eaec:	606b      	str	r3, [r5, #4]
  33eaee:	464a      	mov	r2, r9
  33eaf0:	2392      	movs	r3, #146
  33eaf2:	60aa      	str	r2, [r5, #8]
  33eaf4:	005b      	lsls	r3, r3, #1
  33eaf6:	5ce3      	ldrb	r3, [r4, r3]
  33eaf8:	9017      	str	r0, [sp, #92]
  33eafa:	2b00      	cmp	r3, #0
  33eafc:	d100      	bne.n	33eb00 <_ZN10Helicopter10stepPhysicEv+0x140>
  33eafe:	e0ab      	b.n	33ec58 <_ZN10Helicopter10stepPhysicEv+0x298>
  33eb00:	2348      	movs	r3, #72
  33eb02:	4642      	mov	r2, r8
  33eb04:	199b      	adds	r3, r3, r6
  33eb06:	6911      	ldr	r1, [r2, #16]
  33eb08:	6918      	ldr	r0, [r3, #16]
  33eb0a:	4699      	mov	r9, r3
  33eb0c:	f740 ea66 	blx	27efdc <_stack+0x1fefdc>
  33eb10:	21fc      	movs	r1, #252
  33eb12:	0589      	lsls	r1, r1, #22
  33eb14:	f740 eb3a 	blx	27f18c <_stack+0x1ff18c>
  33eb18:	4653      	mov	r3, sl
  33eb1a:	6919      	ldr	r1, [r3, #16]
  33eb1c:	1c07      	adds	r7, r0, #0
  33eb1e:	6930      	ldr	r0, [r6, #16]
  33eb20:	f740 ea5c 	blx	27efdc <_stack+0x1fefdc>
  33eb24:	21fc      	movs	r1, #252
  33eb26:	0589      	lsls	r1, r1, #22
  33eb28:	f740 eb30 	blx	27f18c <_stack+0x1ff18c>
  33eb2c:	1c01      	adds	r1, r0, #0
  33eb2e:	1c38      	adds	r0, r7, #0
  33eb30:	f73f eeb8 	blx	27e8a4 <_stack+0x1fe8a4>
  33eb34:	4643      	mov	r3, r8
  33eb36:	464a      	mov	r2, r9
  33eb38:	9001      	str	r0, [sp, #4]
  33eb3a:	6959      	ldr	r1, [r3, #20]
  33eb3c:	6950      	ldr	r0, [r2, #20]
  33eb3e:	f740 ea4e 	blx	27efdc <_stack+0x1fefdc>
  33eb42:	21fc      	movs	r1, #252
  33eb44:	0589      	lsls	r1, r1, #22
  33eb46:	f740 eb22 	blx	27f18c <_stack+0x1ff18c>
  33eb4a:	4652      	mov	r2, sl
  33eb4c:	6951      	ldr	r1, [r2, #20]
  33eb4e:	1c07      	adds	r7, r0, #0
  33eb50:	6970      	ldr	r0, [r6, #20]
  33eb52:	f740 ea44 	blx	27efdc <_stack+0x1fefdc>
  33eb56:	21fc      	movs	r1, #252
  33eb58:	0589      	lsls	r1, r1, #22
  33eb5a:	f740 eb18 	blx	27f18c <_stack+0x1ff18c>
  33eb5e:	1c01      	adds	r1, r0, #0
  33eb60:	1c38      	adds	r0, r7, #0
  33eb62:	f73f eea0 	blx	27e8a4 <_stack+0x1fe8a4>
  33eb66:	4642      	mov	r2, r8
  33eb68:	464b      	mov	r3, r9
  33eb6a:	68d1      	ldr	r1, [r2, #12]
  33eb6c:	4683      	mov	fp, r0
  33eb6e:	68d8      	ldr	r0, [r3, #12]
  33eb70:	f740 ea34 	blx	27efdc <_stack+0x1fefdc>
  33eb74:	21fc      	movs	r1, #252
  33eb76:	0589      	lsls	r1, r1, #22
  33eb78:	f740 eb08 	blx	27f18c <_stack+0x1ff18c>
  33eb7c:	4653      	mov	r3, sl
  33eb7e:	68d9      	ldr	r1, [r3, #12]
  33eb80:	4680      	mov	r8, r0
  33eb82:	68f0      	ldr	r0, [r6, #12]
  33eb84:	f740 ea2a 	blx	27efdc <_stack+0x1fefdc>
  33eb88:	21fc      	movs	r1, #252
  33eb8a:	0589      	lsls	r1, r1, #22
  33eb8c:	f740 eafe 	blx	27f18c <_stack+0x1ff18c>
  33eb90:	1c01      	adds	r1, r0, #0
  33eb92:	4640      	mov	r0, r8
  33eb94:	f73f ee86 	blx	27e8a4 <_stack+0x1fe8a4>
  33eb98:	9a01      	ldr	r2, [sp, #4]
  33eb9a:	af14      	add	r7, sp, #80
  33eb9c:	465b      	mov	r3, fp
  33eb9e:	607a      	str	r2, [r7, #4]
  33eba0:	9014      	str	r0, [sp, #80]
  33eba2:	60bb      	str	r3, [r7, #8]
  33eba4:	1c38      	adds	r0, r7, #0
  33eba6:	f751 f967 	bl	28fe78 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  33ebaa:	9b14      	ldr	r3, [sp, #80]
  33ebac:	ae11      	add	r6, sp, #68
  33ebae:	1c30      	adds	r0, r6, #0
  33ebb0:	9311      	str	r3, [sp, #68]
  33ebb2:	687b      	ldr	r3, [r7, #4]
  33ebb4:	6073      	str	r3, [r6, #4]
  33ebb6:	2300      	movs	r3, #0
  33ebb8:	60b3      	str	r3, [r6, #8]
  33ebba:	f751 f95d 	bl	28fe78 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  33ebbe:	9914      	ldr	r1, [sp, #80]
  33ebc0:	9811      	ldr	r0, [sp, #68]
  33ebc2:	f740 eae4 	blx	27f18c <_stack+0x1ff18c>
  33ebc6:	6879      	ldr	r1, [r7, #4]
  33ebc8:	4680      	mov	r8, r0
  33ebca:	6870      	ldr	r0, [r6, #4]
  33ebcc:	f740 eade 	blx	27f18c <_stack+0x1ff18c>
  33ebd0:	1c01      	adds	r1, r0, #0
  33ebd2:	4640      	mov	r0, r8
  33ebd4:	f740 ea02 	blx	27efdc <_stack+0x1fefdc>
  33ebd8:	68b9      	ldr	r1, [r7, #8]
  33ebda:	4680      	mov	r8, r0
  33ebdc:	68b0      	ldr	r0, [r6, #8]
  33ebde:	f740 ead6 	blx	27f18c <_stack+0x1ff18c>
  33ebe2:	1c01      	adds	r1, r0, #0
  33ebe4:	4640      	mov	r0, r8
  33ebe6:	f740 e9fa 	blx	27efdc <_stack+0x1fefdc>
  33ebea:	491a      	ldr	r1, [pc, #104]	(33ec54 <_ZN10Helicopter10stepPhysicEv+0x294>)
  33ebec:	1c06      	adds	r6, r0, #0
  33ebee:	f73f eff8 	blx	27ebe0 <_stack+0x1febe0>
  33ebf2:	2800      	cmp	r0, #0
  33ebf4:	d000      	beq.n	33ebf8 <_ZN10Helicopter10stepPhysicEv+0x238>
  33ebf6:	e114      	b.n	33ee22 <_ZN10Helicopter10stepPhysicEv+0x462>
  33ebf8:	21fe      	movs	r1, #254
  33ebfa:	1c30      	adds	r0, r6, #0
  33ebfc:	0589      	lsls	r1, r1, #22
  33ebfe:	f73f eff0 	blx	27ebe0 <_stack+0x1febe0>
  33ec02:	2800      	cmp	r0, #0
  33ec04:	d101      	bne.n	33ec0a <_ZN10Helicopter10stepPhysicEv+0x24a>
  33ec06:	26fe      	movs	r6, #254
  33ec08:	05b6      	lsls	r6, r6, #22
  33ec0a:	1c30      	adds	r0, r6, #0
  33ec0c:	f73f ee62 	blx	27e8d4 <_stack+0x1fe8d4>
  33ec10:	2100      	movs	r1, #0
  33ec12:	4680      	mov	r8, r0
  33ec14:	9814      	ldr	r0, [sp, #80]
  33ec16:	f740 eaba 	blx	27f18c <_stack+0x1ff18c>
  33ec1a:	2100      	movs	r1, #0
  33ec1c:	1c06      	adds	r6, r0, #0
  33ec1e:	6878      	ldr	r0, [r7, #4]
  33ec20:	f740 eab4 	blx	27f18c <_stack+0x1ff18c>
  33ec24:	1c01      	adds	r1, r0, #0
  33ec26:	1c30      	adds	r0, r6, #0
  33ec28:	f740 e9d8 	blx	27efdc <_stack+0x1fefdc>
  33ec2c:	68b9      	ldr	r1, [r7, #8]
  33ec2e:	f740 e9d6 	blx	27efdc <_stack+0x1fefdc>
  33ec32:	2100      	movs	r1, #0
  33ec34:	f73f efd4 	blx	27ebe0 <_stack+0x1febe0>
  33ec38:	2800      	cmp	r0, #0
  33ec3a:	d004      	beq.n	33ec46 <_ZN10Helicopter10stepPhysicEv+0x286>
  33ec3c:	2280      	movs	r2, #128
  33ec3e:	0612      	lsls	r2, r2, #24
  33ec40:	1c13      	adds	r3, r2, #0
  33ec42:	4443      	add	r3, r8
  33ec44:	4698      	mov	r8, r3
  33ec46:	2700      	movs	r7, #0
  33ec48:	e06b      	b.n	33ed22 <_ZN10Helicopter10stepPhysicEv+0x362>
  33ec4a:	46c0      	nop			(mov r8, r8)
  33ec4c:	003351b2 	.word	0x003351b2
  33ec50:	42c80000 	.word	0x42c80000
  33ec54:	bf800000 	.word	0xbf800000
  33ec58:	2387      	movs	r3, #135
  33ec5a:	00db      	lsls	r3, r3, #3
  33ec5c:	58e0      	ldr	r0, [r4, r3]
  33ec5e:	498e      	ldr	r1, [pc, #568]	(33ee98 <_ZN10Helicopter10stepPhysicEv+0x4d8>)
  33ec60:	f740 ea94 	blx	27f18c <_stack+0x1ff18c>
  33ec64:	6823      	ldr	r3, [r4, #0]
  33ec66:	ae11      	add	r6, sp, #68
  33ec68:	2700      	movs	r7, #0
  33ec6a:	6e9b      	ldr	r3, [r3, #104]
  33ec6c:	1c21      	adds	r1, r4, #0
  33ec6e:	4680      	mov	r8, r0
  33ec70:	1c30      	adds	r0, r6, #0
  33ec72:	4798      	blx	r3
  33ec74:	60b7      	str	r7, [r6, #8]
  33ec76:	1c30      	adds	r0, r6, #0
  33ec78:	f751 f8fe 	bl	28fe78 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  33ec7c:	1c39      	adds	r1, r7, #0
  33ec7e:	9811      	ldr	r0, [sp, #68]
  33ec80:	f740 ea84 	blx	27f18c <_stack+0x1ff18c>
  33ec84:	6871      	ldr	r1, [r6, #4]
  33ec86:	f740 e9aa 	blx	27efdc <_stack+0x1fefdc>
  33ec8a:	1c39      	adds	r1, r7, #0
  33ec8c:	4682      	mov	sl, r0
  33ec8e:	68b0      	ldr	r0, [r6, #8]
  33ec90:	f740 ea7c 	blx	27f18c <_stack+0x1ff18c>
  33ec94:	1c01      	adds	r1, r0, #0
  33ec96:	4650      	mov	r0, sl
  33ec98:	f740 e9a0 	blx	27efdc <_stack+0x1fefdc>
  33ec9c:	497f      	ldr	r1, [pc, #508]	(33ee9c <_ZN10Helicopter10stepPhysicEv+0x4dc>)
  33ec9e:	1c07      	adds	r7, r0, #0
  33eca0:	f73f ef9e 	blx	27ebe0 <_stack+0x1febe0>
  33eca4:	2800      	cmp	r0, #0
  33eca6:	d000      	beq.n	33ecaa <_ZN10Helicopter10stepPhysicEv+0x2ea>
  33eca8:	e0b9      	b.n	33ee1e <_ZN10Helicopter10stepPhysicEv+0x45e>
  33ecaa:	21fe      	movs	r1, #254
  33ecac:	1c38      	adds	r0, r7, #0
  33ecae:	0589      	lsls	r1, r1, #22
  33ecb0:	f73f ef96 	blx	27ebe0 <_stack+0x1febe0>
  33ecb4:	2800      	cmp	r0, #0
  33ecb6:	d101      	bne.n	33ecbc <_ZN10Helicopter10stepPhysicEv+0x2fc>
  33ecb8:	27fe      	movs	r7, #254
  33ecba:	05bf      	lsls	r7, r7, #22
  33ecbc:	1c38      	adds	r0, r7, #0
  33ecbe:	f73f ee0a 	blx	27e8d4 <_stack+0x1fe8d4>
  33ecc2:	2100      	movs	r1, #0
  33ecc4:	1c07      	adds	r7, r0, #0
  33ecc6:	6870      	ldr	r0, [r6, #4]
  33ecc8:	f740 ea60 	blx	27f18c <_stack+0x1ff18c>
  33eccc:	9911      	ldr	r1, [sp, #68]
  33ecce:	f740 e986 	blx	27efdc <_stack+0x1fefdc>
  33ecd2:	2100      	movs	r1, #0
  33ecd4:	4682      	mov	sl, r0
  33ecd6:	68b0      	ldr	r0, [r6, #8]
  33ecd8:	f740 ea58 	blx	27f18c <_stack+0x1ff18c>
  33ecdc:	1c01      	adds	r1, r0, #0
  33ecde:	4650      	mov	r0, sl
  33ece0:	f740 e97c 	blx	27efdc <_stack+0x1fefdc>
  33ece4:	2100      	movs	r1, #0
  33ece6:	f73f ef7c 	blx	27ebe0 <_stack+0x1febe0>
  33ecea:	2800      	cmp	r0, #0
  33ecec:	d003      	beq.n	33ecf6 <_ZN10Helicopter10stepPhysicEv+0x336>
  33ecee:	2280      	movs	r2, #128
  33ecf0:	0612      	lsls	r2, r2, #24
  33ecf2:	18ba      	adds	r2, r7, r2
  33ecf4:	1c17      	adds	r7, r2, #0
  33ecf6:	4b6a      	ldr	r3, [pc, #424]	(33eea0 <_ZN10Helicopter10stepPhysicEv+0x4e0>)
  33ecf8:	1c38      	adds	r0, r7, #0
  33ecfa:	58e1      	ldr	r1, [r4, r3]
  33ecfc:	f73f edd2 	blx	27e8a4 <_stack+0x1fe8a4>
  33ed00:	4968      	ldr	r1, [pc, #416]	(33eea4 <_ZN10Helicopter10stepPhysicEv+0x4e4>)
  33ed02:	f740 e96c 	blx	27efdc <_stack+0x1fefdc>
  33ed06:	1c06      	adds	r6, r0, #0
  33ed08:	f740 e908 	blx	27ef1c <_stack+0x1fef1c>
  33ed0c:	4641      	mov	r1, r8
  33ed0e:	f740 ea3e 	blx	27f18c <_stack+0x1ff18c>
  33ed12:	1c07      	adds	r7, r0, #0
  33ed14:	1c30      	adds	r0, r6, #0
  33ed16:	f73f ef70 	blx	27ebf8 <_stack+0x1febf8>
  33ed1a:	4641      	mov	r1, r8
  33ed1c:	f740 ea36 	blx	27f18c <_stack+0x1ff18c>
  33ed20:	4680      	mov	r8, r0
  33ed22:	2680      	movs	r6, #128
  33ed24:	59a3      	ldr	r3, [r4, r6]
  33ed26:	6fe1      	ldr	r1, [r4, #124]
  33ed28:	1c38      	adds	r0, r7, #0
  33ed2a:	469a      	mov	sl, r3
  33ed2c:	f73f edba 	blx	27e8a4 <_stack+0x1fe8a4>
  33ed30:	21fd      	movs	r1, #253
  33ed32:	0589      	lsls	r1, r1, #22
  33ed34:	f740 e9be 	blx	27f0b4 <_stack+0x1ff0b4>
  33ed38:	4f5b      	ldr	r7, [pc, #364]	(33eea8 <_ZN10Helicopter10stepPhysicEv+0x4e8>)
  33ed3a:	4681      	mov	r9, r0
  33ed3c:	4651      	mov	r1, sl
  33ed3e:	4640      	mov	r0, r8
  33ed40:	f73f edb0 	blx	27e8a4 <_stack+0x1fe8a4>
  33ed44:	21fd      	movs	r1, #253
  33ed46:	0589      	lsls	r1, r1, #22
  33ed48:	f740 e9b4 	blx	27f0b4 <_stack+0x1ff0b4>
  33ed4c:	59e1      	ldr	r1, [r4, r7]
  33ed4e:	f740 ea1e 	blx	27f18c <_stack+0x1ff18c>
  33ed52:	1c01      	adds	r1, r0, #0
  33ed54:	4650      	mov	r0, sl
  33ed56:	f740 e942 	blx	27efdc <_stack+0x1fefdc>
  33ed5a:	59e1      	ldr	r1, [r4, r7]
  33ed5c:	4680      	mov	r8, r0
  33ed5e:	51a0      	str	r0, [r4, r6]
  33ed60:	4648      	mov	r0, r9
  33ed62:	f740 ea14 	blx	27f18c <_stack+0x1ff18c>
  33ed66:	6fe1      	ldr	r1, [r4, #124]
  33ed68:	f740 e938 	blx	27efdc <_stack+0x1fefdc>
  33ed6c:	2600      	movs	r6, #0
  33ed6e:	aa0a      	add	r2, sp, #40
  33ed70:	1c01      	adds	r1, r0, #0
  33ed72:	1c33      	adds	r3, r6, #0
  33ed74:	67e0      	str	r0, [r4, #124]
  33ed76:	4692      	mov	sl, r2
  33ed78:	1c10      	adds	r0, r2, #0
  33ed7a:	27fe      	movs	r7, #254
  33ed7c:	4642      	mov	r2, r8
  33ed7e:	f760 fdd3 	bl	29f928 <_ZN6glitch4core10quaternion3setEfff>
  33ed82:	05bf      	lsls	r7, r7, #22
  33ed84:	ab06      	add	r3, sp, #24
  33ed86:	605e      	str	r6, [r3, #4]
  33ed88:	609e      	str	r6, [r3, #8]
  33ed8a:	60df      	str	r7, [r3, #12]
  33ed8c:	6fa0      	ldr	r0, [r4, #120]
  33ed8e:	4947      	ldr	r1, [pc, #284]	(33eeac <_ZN10Helicopter10stepPhysicEv+0x4ec>)
  33ed90:	4698      	mov	r8, r3
  33ed92:	9606      	str	r6, [sp, #24]
  33ed94:	f740 e9fa 	blx	27f18c <_stack+0x1ff18c>
  33ed98:	aa0e      	add	r2, sp, #56
  33ed9a:	1c01      	adds	r1, r0, #0
  33ed9c:	6056      	str	r6, [r2, #4]
  33ed9e:	6097      	str	r7, [r2, #8]
  33eda0:	4640      	mov	r0, r8
  33eda2:	960e      	str	r6, [sp, #56]
  33eda4:	f766 f96e 	bl	2a5084 <_ZN6glitch4core10quaternion13fromAngleAxisEfRKNS0_8vector3dIfEE>
  33eda8:	6927      	ldr	r7, [r4, #16]
  33edaa:	239c      	movs	r3, #156
  33edac:	ae02      	add	r6, sp, #8
  33edae:	683a      	ldr	r2, [r7, #0]
  33edb0:	1c30      	adds	r0, r6, #0
  33edb2:	4651      	mov	r1, sl
  33edb4:	58d3      	ldr	r3, [r2, r3]
  33edb6:	4642      	mov	r2, r8
  33edb8:	4699      	mov	r9, r3
  33edba:	f7cd f831 	bl	30be20 <_ZNK6glitch4core10quaternionmlERKS1_>
  33edbe:	1c31      	adds	r1, r6, #0
  33edc0:	1c38      	adds	r0, r7, #0
  33edc2:	47c8      	blx	r9
  33edc4:	6920      	ldr	r0, [r4, #16]
  33edc6:	23a4      	movs	r3, #164
  33edc8:	1c29      	adds	r1, r5, #0
  33edca:	6802      	ldr	r2, [r0, #0]
  33edcc:	58d3      	ldr	r3, [r2, r3]
  33edce:	4798      	blx	r3
  33edd0:	6920      	ldr	r0, [r4, #16]
  33edd2:	23b8      	movs	r3, #184
  33edd4:	2100      	movs	r1, #0
  33edd6:	6802      	ldr	r2, [r0, #0]
  33edd8:	58d3      	ldr	r3, [r2, r3]
  33edda:	4798      	blx	r3
  33eddc:	23a0      	movs	r3, #160
  33edde:	009b      	lsls	r3, r3, #2
  33ede0:	9a00      	ldr	r2, [sp, #0]
  33ede2:	58e1      	ldr	r1, [r4, r3]
  33ede4:	4b32      	ldr	r3, [pc, #200]	(33eeb0 <_ZN10Helicopter10stepPhysicEv+0x4f0>)
  33ede6:	58d6      	ldr	r6, [r2, r3]
  33ede8:	6832      	ldr	r2, [r6, #0]
  33edea:	1d13      	adds	r3, r2, #4
  33edec:	1e50      	subs	r0, r2, #1
  33edee:	4182      	sbcs	r2, r0
  33edf0:	4252      	negs	r2, r2
  33edf2:	4013      	ands	r3, r2
  33edf4:	428b      	cmp	r3, r1
  33edf6:	d016      	beq.n	33ee26 <_ZN10Helicopter10stepPhysicEv+0x466>
  33edf8:	9a17      	ldr	r2, [sp, #92]
  33edfa:	2384      	movs	r3, #132
  33edfc:	009b      	lsls	r3, r3, #2
  33edfe:	50e2      	str	r2, [r4, r3]
  33ee00:	686a      	ldr	r2, [r5, #4]
  33ee02:	2385      	movs	r3, #133
  33ee04:	009b      	lsls	r3, r3, #2
  33ee06:	50e2      	str	r2, [r4, r3]
  33ee08:	68aa      	ldr	r2, [r5, #8]
  33ee0a:	2386      	movs	r3, #134
  33ee0c:	009b      	lsls	r3, r3, #2
  33ee0e:	b01b      	add	sp, #108
  33ee10:	50e2      	str	r2, [r4, r3]
  33ee12:	bc3c      	pop	{r2, r3, r4, r5}
  33ee14:	4690      	mov	r8, r2
  33ee16:	4699      	mov	r9, r3
  33ee18:	46a2      	mov	sl, r4
  33ee1a:	46ab      	mov	fp, r5
  33ee1c:	bdf0      	pop	{r4, r5, r6, r7, pc}
  33ee1e:	4f1f      	ldr	r7, [pc, #124]	(33ee9c <_ZN10Helicopter10stepPhysicEv+0x4dc>)
  33ee20:	e74c      	b.n	33ecbc <_ZN10Helicopter10stepPhysicEv+0x2fc>
  33ee22:	4e1e      	ldr	r6, [pc, #120]	(33ee9c <_ZN10Helicopter10stepPhysicEv+0x4dc>)
  33ee24:	e6f1      	b.n	33ec0a <_ZN10Helicopter10stepPhysicEv+0x24a>
  33ee26:	2384      	movs	r3, #132
  33ee28:	009b      	lsls	r3, r3, #2
  33ee2a:	58e1      	ldr	r1, [r4, r3]
  33ee2c:	9817      	ldr	r0, [sp, #92]
  33ee2e:	f73f ed3a 	blx	27e8a4 <_stack+0x1fe8a4>
  33ee32:	2385      	movs	r3, #133
  33ee34:	009b      	lsls	r3, r3, #2
  33ee36:	58e1      	ldr	r1, [r4, r3]
  33ee38:	1c07      	adds	r7, r0, #0
  33ee3a:	6868      	ldr	r0, [r5, #4]
  33ee3c:	f73f ed32 	blx	27e8a4 <_stack+0x1fe8a4>
  33ee40:	2386      	movs	r3, #134
  33ee42:	009b      	lsls	r3, r3, #2
  33ee44:	58e1      	ldr	r1, [r4, r3]
  33ee46:	4680      	mov	r8, r0
  33ee48:	68a8      	ldr	r0, [r5, #8]
  33ee4a:	f73f ed2c 	blx	27e8a4 <_stack+0x1fe8a4>
  33ee4e:	1c39      	adds	r1, r7, #0
  33ee50:	4682      	mov	sl, r0
  33ee52:	1c38      	adds	r0, r7, #0
  33ee54:	f740 e99a 	blx	27f18c <_stack+0x1ff18c>
  33ee58:	4641      	mov	r1, r8
  33ee5a:	1c07      	adds	r7, r0, #0
  33ee5c:	4640      	mov	r0, r8
  33ee5e:	f740 e996 	blx	27f18c <_stack+0x1ff18c>
  33ee62:	1c01      	adds	r1, r0, #0
  33ee64:	1c38      	adds	r0, r7, #0
  33ee66:	f740 e8ba 	blx	27efdc <_stack+0x1fefdc>
  33ee6a:	4651      	mov	r1, sl
  33ee6c:	1c07      	adds	r7, r0, #0
  33ee6e:	4650      	mov	r0, sl
  33ee70:	f740 e98c 	blx	27f18c <_stack+0x1ff18c>
  33ee74:	1c01      	adds	r1, r0, #0
  33ee76:	1c38      	adds	r0, r7, #0
  33ee78:	f740 e8b0 	blx	27efdc <_stack+0x1fefdc>
  33ee7c:	f73f ef2e 	blx	27ecdc <_stack+0x1fecdc>
  33ee80:	f73f ec56 	blx	27e730 <_stack+0x1fe730>
  33ee84:	f73f ee8e 	blx	27eba4 <_stack+0x1feba4>
  33ee88:	6836      	ldr	r6, [r6, #0]
  33ee8a:	1c01      	adds	r1, r0, #0
  33ee8c:	2202      	movs	r2, #2
  33ee8e:	1c30      	adds	r0, r6, #0
  33ee90:	f7e9 f984 	bl	32819c <_ZN6Player20addDistanceTravelledEfi>
  33ee94:	e7b0      	b.n	33edf8 <_ZN10Helicopter10stepPhysicEv+0x438>
  33ee96:	46c0      	nop			(mov r8, r8)
  33ee98:	3f1c61aa 	.word	0x3f1c61aa
  33ee9c:	bf800000 	.word	0xbf800000
  33eea0:	00000434 	.word	0x00000434
  33eea4:	3fc90fdb 	.word	0x3fc90fdb
  33eea8:	0000041c 	.word	0x0000041c
  33eeac:	3c8efa35 	.word	0x3c8efa35
  33eeb0:	00002844 	.word	0x00002844
