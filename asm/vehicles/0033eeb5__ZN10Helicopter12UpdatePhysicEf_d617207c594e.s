/* _ZN10Helicopter12UpdatePhysicEf
 * Helicopter::UpdatePhysic(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59079
 * Address: 0x0033eeb5  Size: 0x1090
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Helicopter
 * Source file candidate: Helicopter.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59079
 * Status: analysis listing
 */

0033eeb4 <_ZN10Helicopter12UpdatePhysicEf>:
  33eeb4:	b5f0      	push	{r4, r5, r6, r7, lr}
  33eeb6:	465f      	mov	r7, fp
  33eeb8:	4656      	mov	r6, sl
  33eeba:	464d      	mov	r5, r9
  33eebc:	4644      	mov	r4, r8
  33eebe:	b4f0      	push	{r4, r5, r6, r7}
  33eec0:	4af2      	ldr	r2, [pc, #968]	(33f28c <_ZN10Helicopter12UpdatePhysicEf+0x3d8>)
  33eec2:	4bf3      	ldr	r3, [pc, #972]	(33f290 <_ZN10Helicopter12UpdatePhysicEf+0x3dc>)
  33eec4:	b0b9      	sub	sp, #228
  33eec6:	447a      	add	r2, pc
  33eec8:	920a      	str	r2, [sp, #40]
  33eeca:	9105      	str	r1, [sp, #20]
  33eecc:	50c1      	str	r1, [r0, r3]
  33eece:	23a8      	movs	r3, #168
  33eed0:	009b      	lsls	r3, r3, #2
  33eed2:	58c3      	ldr	r3, [r0, r3]
  33eed4:	2592      	movs	r5, #146
  33eed6:	006d      	lsls	r5, r5, #1
  33eed8:	9303      	str	r3, [sp, #12]
  33eeda:	2300      	movs	r3, #0
  33eedc:	5543      	strb	r3, [r0, r5]
  33eede:	6983      	ldr	r3, [r0, #24]
  33eee0:	1c04      	adds	r4, r0, #0
  33eee2:	980a      	ldr	r0, [sp, #40]
  33eee4:	6b1b      	ldr	r3, [r3, #48]
  33eee6:	881a      	ldrh	r2, [r3, #0]
  33eee8:	4bea      	ldr	r3, [pc, #936]	(33f294 <_ZN10Helicopter12UpdatePhysicEf+0x3e0>)
  33eeea:	930f      	str	r3, [sp, #60]
  33eeec:	58c3      	ldr	r3, [r0, r3]
  33eeee:	681b      	ldr	r3, [r3, #0]
  33eef0:	429a      	cmp	r2, r3
  33eef2:	d101      	bne.n	33eef8 <_ZN10Helicopter12UpdatePhysicEf+0x44>
  33eef4:	f000 ff54 	bl	33fda0 <_ZN10Helicopter12UpdatePhysicEf+0xeec>
  33eef8:	2100      	movs	r1, #0
  33eefa:	2200      	movs	r2, #0
  33eefc:	9107      	str	r1, [sp, #28]
  33eefe:	9206      	str	r2, [sp, #24]
  33ef00:	23bc      	movs	r3, #188
  33ef02:	5ce3      	ldrb	r3, [r4, r3]
  33ef04:	2b00      	cmp	r3, #0
  33ef06:	d167      	bne.n	33efd8 <_ZN10Helicopter12UpdatePhysicEf+0x124>
  33ef08:	23f9      	movs	r3, #249
  33ef0a:	009b      	lsls	r3, r3, #2
  33ef0c:	58e1      	ldr	r1, [r4, r3]
  33ef0e:	2380      	movs	r3, #128
  33ef10:	061b      	lsls	r3, r3, #24
  33ef12:	18c9      	adds	r1, r1, r3
  33ef14:	23fa      	movs	r3, #250
  33ef16:	009b      	lsls	r3, r3, #2
  33ef18:	58e7      	ldr	r7, [r4, r3]
  33ef1a:	2600      	movs	r6, #0
  33ef1c:	ad1b      	add	r5, sp, #108
  33ef1e:	606f      	str	r7, [r5, #4]
  33ef20:	1c08      	adds	r0, r1, #0
  33ef22:	60ae      	str	r6, [r5, #8]
  33ef24:	911b      	str	r1, [sp, #108]
  33ef26:	f740 e932 	blx	27f18c <_stack+0x1ff18c>
  33ef2a:	1c39      	adds	r1, r7, #0
  33ef2c:	4680      	mov	r8, r0
  33ef2e:	1c38      	adds	r0, r7, #0
  33ef30:	f740 e92c 	blx	27f18c <_stack+0x1ff18c>
  33ef34:	1c01      	adds	r1, r0, #0
  33ef36:	4640      	mov	r0, r8
  33ef38:	f740 e850 	blx	27efdc <_stack+0x1fefdc>
  33ef3c:	1c31      	adds	r1, r6, #0
  33ef3e:	f740 e84e 	blx	27efdc <_stack+0x1fefdc>
  33ef42:	f73f eecc 	blx	27ecdc <_stack+0x1fecdc>
  33ef46:	f73f ebf4 	blx	27e730 <_stack+0x1fe730>
  33ef4a:	f73f ee2c 	blx	27eba4 <_stack+0x1feba4>
  33ef4e:	1c31      	adds	r1, r6, #0
  33ef50:	1c07      	adds	r7, r0, #0
  33ef52:	f73f ee46 	blx	27ebe0 <_stack+0x1febe0>
  33ef56:	2800      	cmp	r0, #0
  33ef58:	d001      	beq.n	33ef5e <_ZN10Helicopter12UpdatePhysicEf+0xaa>
  33ef5a:	f000 fd39 	bl	33f9d0 <_ZN10Helicopter12UpdatePhysicEf+0xb1c>
  33ef5e:	21fe      	movs	r1, #254
  33ef60:	1c38      	adds	r0, r7, #0
  33ef62:	0589      	lsls	r1, r1, #22
  33ef64:	f73f ee3c 	blx	27ebe0 <_stack+0x1febe0>
  33ef68:	2800      	cmp	r0, #0
  33ef6a:	d101      	bne.n	33ef70 <_ZN10Helicopter12UpdatePhysicEf+0xbc>
  33ef6c:	27fe      	movs	r7, #254
  33ef6e:	05bf      	lsls	r7, r7, #22
  33ef70:	20fe      	movs	r0, #254
  33ef72:	9906      	ldr	r1, [sp, #24]
  33ef74:	0580      	lsls	r0, r0, #22
  33ef76:	f73f ec96 	blx	27e8a4 <_stack+0x1fe8a4>
  33ef7a:	49c7      	ldr	r1, [pc, #796]	(33f298 <_ZN10Helicopter12UpdatePhysicEf+0x3e4>)
  33ef7c:	f740 e906 	blx	27f18c <_stack+0x1ff18c>
  33ef80:	49c6      	ldr	r1, [pc, #792]	(33f29c <_ZN10Helicopter12UpdatePhysicEf+0x3e8>)
  33ef82:	f740 e82c 	blx	27efdc <_stack+0x1fefdc>
  33ef86:	1c39      	adds	r1, r7, #0
  33ef88:	f740 e900 	blx	27f18c <_stack+0x1ff18c>
  33ef8c:	2687      	movs	r6, #135
  33ef8e:	00f6      	lsls	r6, r6, #3
  33ef90:	51a0      	str	r0, [r4, r6]
  33ef92:	991b      	ldr	r1, [sp, #108]
  33ef94:	68a8      	ldr	r0, [r5, #8]
  33ef96:	686e      	ldr	r6, [r5, #4]
  33ef98:	4680      	mov	r8, r0
  33ef9a:	1c08      	adds	r0, r1, #0
  33ef9c:	f740 e8f6 	blx	27f18c <_stack+0x1ff18c>
  33efa0:	1c31      	adds	r1, r6, #0
  33efa2:	1c07      	adds	r7, r0, #0
  33efa4:	1c30      	adds	r0, r6, #0
  33efa6:	f740 e8f2 	blx	27f18c <_stack+0x1ff18c>
  33efaa:	1c01      	adds	r1, r0, #0
  33efac:	1c38      	adds	r0, r7, #0
  33efae:	f740 e816 	blx	27efdc <_stack+0x1fefdc>
  33efb2:	4641      	mov	r1, r8
  33efb4:	1c06      	adds	r6, r0, #0
  33efb6:	4640      	mov	r0, r8
  33efb8:	f740 e8e8 	blx	27f18c <_stack+0x1ff18c>
  33efbc:	1c01      	adds	r1, r0, #0
  33efbe:	1c30      	adds	r0, r6, #0
  33efc0:	2600      	movs	r6, #0
  33efc2:	f740 e80c 	blx	27efdc <_stack+0x1fefdc>
  33efc6:	1c31      	adds	r1, r6, #0
  33efc8:	f73f eada 	blx	27e580 <_stack+0x1fe580>
  33efcc:	2800      	cmp	r0, #0
  33efce:	d101      	bne.n	33efd4 <_ZN10Helicopter12UpdatePhysicEf+0x120>
  33efd0:	f000 fe10 	bl	33fbf4 <_ZN10Helicopter12UpdatePhysicEf+0xd40>
  33efd4:	4bb2      	ldr	r3, [pc, #712]	(33f2a0 <_ZN10Helicopter12UpdatePhysicEf+0x3ec>)
  33efd6:	50e6      	str	r6, [r4, r3]
  33efd8:	2388      	movs	r3, #136
  33efda:	00db      	lsls	r3, r3, #3
  33efdc:	58e3      	ldr	r3, [r4, r3]
  33efde:	2b03      	cmp	r3, #3
  33efe0:	d101      	bne.n	33efe6 <_ZN10Helicopter12UpdatePhysicEf+0x132>
  33efe2:	f000 fde3 	bl	33fbac <_ZN10Helicopter12UpdatePhysicEf+0xcf8>
  33efe6:	2b01      	cmp	r3, #1
  33efe8:	d101      	bne.n	33efee <_ZN10Helicopter12UpdatePhysicEf+0x13a>
  33efea:	f000 fdf7 	bl	33fbdc <_ZN10Helicopter12UpdatePhysicEf+0xd28>
  33efee:	1c20      	adds	r0, r4, #0
  33eff0:	f007 fa92 	bl	346518 <_ZNK7Vehicle10isAirborneEv>
  33eff4:	2800      	cmp	r0, #0
  33eff6:	d101      	bne.n	33effc <_ZN10Helicopter12UpdatePhysicEf+0x148>
  33eff8:	f000 fcce 	bl	33f998 <_ZN10Helicopter12UpdatePhysicEf+0xae4>
  33effc:	2387      	movs	r3, #135
  33effe:	00db      	lsls	r3, r3, #3
  33f000:	58e5      	ldr	r5, [r4, r3]
  33f002:	4ba8      	ldr	r3, [pc, #672]	(33f2a4 <_ZN10Helicopter12UpdatePhysicEf+0x3f0>)
  33f004:	49a8      	ldr	r1, [pc, #672]	(33f2a8 <_ZN10Helicopter12UpdatePhysicEf+0x3f4>)
  33f006:	2600      	movs	r6, #0
  33f008:	50e5      	str	r5, [r4, r3]
  33f00a:	25ff      	movs	r5, #255
  33f00c:	00ad      	lsls	r5, r5, #2
  33f00e:	9805      	ldr	r0, [sp, #20]
  33f010:	f740 e8bc 	blx	27f18c <_stack+0x1ff18c>
  33f014:	5961      	ldr	r1, [r4, r5]
  33f016:	f73f efe2 	blx	27efdc <_stack+0x1fefdc>
  33f01a:	1c31      	adds	r1, r6, #0
  33f01c:	5160      	str	r0, [r4, r5]
  33f01e:	f73f ede0 	blx	27ebe0 <_stack+0x1febe0>
  33f022:	2800      	cmp	r0, #0
  33f024:	d000      	beq.n	33f028 <_ZN10Helicopter12UpdatePhysicEf+0x174>
  33f026:	5166      	str	r6, [r4, r5]
  33f028:	2384      	movs	r3, #132
  33f02a:	58e3      	ldr	r3, [r4, r3]
  33f02c:	2b00      	cmp	r3, #0
  33f02e:	dd64      	ble.n	33f0fa <_ZN10Helicopter12UpdatePhysicEf+0x246>
  33f030:	2700      	movs	r7, #0
  33f032:	2288      	movs	r2, #136
  33f034:	2384      	movs	r3, #132
  33f036:	46b8      	mov	r8, r7
  33f038:	4691      	mov	r9, r2
  33f03a:	469b      	mov	fp, r3
  33f03c:	1c26      	adds	r6, r4, #0
  33f03e:	6930      	ldr	r0, [r6, #16]
  33f040:	6803      	ldr	r3, [r0, #0]
  33f042:	6b9b      	ldr	r3, [r3, #56]
  33f044:	4798      	blx	r3
  33f046:	1c04      	adds	r4, r0, #0
  33f048:	4648      	mov	r0, r9
  33f04a:	5835      	ldr	r5, [r6, r0]
  33f04c:	6821      	ldr	r1, [r4, #0]
  33f04e:	19ed      	adds	r5, r5, r7
  33f050:	69a8      	ldr	r0, [r5, #24]
  33f052:	f740 e89c 	blx	27f18c <_stack+0x1ff18c>
  33f056:	6921      	ldr	r1, [r4, #16]
  33f058:	4682      	mov	sl, r0
  33f05a:	69e8      	ldr	r0, [r5, #28]
  33f05c:	f740 e896 	blx	27f18c <_stack+0x1ff18c>
  33f060:	1c01      	adds	r1, r0, #0
  33f062:	4650      	mov	r0, sl
  33f064:	f73f efba 	blx	27efdc <_stack+0x1fefdc>
  33f068:	6a21      	ldr	r1, [r4, #32]
  33f06a:	4682      	mov	sl, r0
  33f06c:	6a28      	ldr	r0, [r5, #32]
  33f06e:	f740 e88e 	blx	27f18c <_stack+0x1ff18c>
  33f072:	1c01      	adds	r1, r0, #0
  33f074:	4650      	mov	r0, sl
  33f076:	f73f efb2 	blx	27efdc <_stack+0x1fefdc>
  33f07a:	6b21      	ldr	r1, [r4, #48]
  33f07c:	f73f efae 	blx	27efdc <_stack+0x1fefdc>
  33f080:	60e8      	str	r0, [r5, #12]
  33f082:	6861      	ldr	r1, [r4, #4]
  33f084:	69a8      	ldr	r0, [r5, #24]
  33f086:	f740 e882 	blx	27f18c <_stack+0x1ff18c>
  33f08a:	6961      	ldr	r1, [r4, #20]
  33f08c:	4682      	mov	sl, r0
  33f08e:	69e8      	ldr	r0, [r5, #28]
  33f090:	f740 e87c 	blx	27f18c <_stack+0x1ff18c>
  33f094:	1c01      	adds	r1, r0, #0
  33f096:	4650      	mov	r0, sl
  33f098:	f73f efa0 	blx	27efdc <_stack+0x1fefdc>
  33f09c:	6a61      	ldr	r1, [r4, #36]
  33f09e:	4682      	mov	sl, r0
  33f0a0:	6a28      	ldr	r0, [r5, #32]
  33f0a2:	f740 e874 	blx	27f18c <_stack+0x1ff18c>
  33f0a6:	1c01      	adds	r1, r0, #0
  33f0a8:	4650      	mov	r0, sl
  33f0aa:	f73f ef98 	blx	27efdc <_stack+0x1fefdc>
  33f0ae:	6b61      	ldr	r1, [r4, #52]
  33f0b0:	f73f ef94 	blx	27efdc <_stack+0x1fefdc>
  33f0b4:	6128      	str	r0, [r5, #16]
  33f0b6:	68a1      	ldr	r1, [r4, #8]
  33f0b8:	69a8      	ldr	r0, [r5, #24]
  33f0ba:	f740 e868 	blx	27f18c <_stack+0x1ff18c>
  33f0be:	69a1      	ldr	r1, [r4, #24]
  33f0c0:	4682      	mov	sl, r0
  33f0c2:	69e8      	ldr	r0, [r5, #28]
  33f0c4:	f740 e862 	blx	27f18c <_stack+0x1ff18c>
  33f0c8:	1c01      	adds	r1, r0, #0
  33f0ca:	4650      	mov	r0, sl
  33f0cc:	f73f ef86 	blx	27efdc <_stack+0x1fefdc>
  33f0d0:	6aa1      	ldr	r1, [r4, #40]
  33f0d2:	4682      	mov	sl, r0
  33f0d4:	6a28      	ldr	r0, [r5, #32]
  33f0d6:	f740 e85a 	blx	27f18c <_stack+0x1ff18c>
  33f0da:	1c01      	adds	r1, r0, #0
  33f0dc:	4650      	mov	r0, sl
  33f0de:	f73f ef7e 	blx	27efdc <_stack+0x1fefdc>
  33f0e2:	6ba1      	ldr	r1, [r4, #56]
  33f0e4:	f73f ef7a 	blx	27efdc <_stack+0x1fefdc>
  33f0e8:	465a      	mov	r2, fp
  33f0ea:	6168      	str	r0, [r5, #20]
  33f0ec:	58b3      	ldr	r3, [r6, r2]
  33f0ee:	2101      	movs	r1, #1
  33f0f0:	4488      	add	r8, r1
  33f0f2:	3748      	adds	r7, #72
  33f0f4:	4543      	cmp	r3, r8
  33f0f6:	dca2      	bgt.n	33f03e <_ZN10Helicopter12UpdatePhysicEf+0x18a>
  33f0f8:	1c34      	adds	r4, r6, #0
  33f0fa:	23fe      	movs	r3, #254
  33f0fc:	ae30      	add	r6, sp, #192
  33f0fe:	059b      	lsls	r3, r3, #22
  33f100:	2500      	movs	r5, #0
  33f102:	60b3      	str	r3, [r6, #8]
  33f104:	2387      	movs	r3, #135
  33f106:	00db      	lsls	r3, r3, #3
  33f108:	9530      	str	r5, [sp, #192]
  33f10a:	6075      	str	r5, [r6, #4]
  33f10c:	58e0      	ldr	r0, [r4, r3]
  33f10e:	2180      	movs	r1, #128
  33f110:	0609      	lsls	r1, r1, #24
  33f112:	1840      	adds	r0, r0, r1
  33f114:	4965      	ldr	r1, [pc, #404]	(33f2ac <_ZN10Helicopter12UpdatePhysicEf+0x3f8>)
  33f116:	f740 e83a 	blx	27f18c <_stack+0x1ff18c>
  33f11a:	f73f ede0 	blx	27ecdc <_stack+0x1fecdc>
  33f11e:	1c0b      	adds	r3, r1, #0
  33f120:	a92d      	add	r1, sp, #180
  33f122:	1c02      	adds	r2, r0, #0
  33f124:	604d      	str	r5, [r1, #4]
  33f126:	608d      	str	r5, [r1, #8]
  33f128:	1c30      	adds	r0, r6, #0
  33f12a:	9100      	str	r1, [sp, #0]
  33f12c:	952d      	str	r5, [sp, #180]
  33f12e:	f7ff fa63 	bl	33e5f8 <_ZN6glitch4core8vector3dIfE10rotateYZByEdRKS2_>
  33f132:	aa14      	add	r2, sp, #80
  33f134:	4690      	mov	r8, r2
  33f136:	2380      	movs	r3, #128
  33f138:	58e2      	ldr	r2, [r4, r3]
  33f13a:	6fe1      	ldr	r1, [r4, #124]
  33f13c:	4640      	mov	r0, r8
  33f13e:	1c2b      	adds	r3, r5, #0
  33f140:	f760 fbf2 	bl	29f928 <_ZN6glitch4core10quaternion3setEfff>
  33f144:	23fe      	movs	r3, #254
  33f146:	059b      	lsls	r3, r3, #22
  33f148:	aa27      	add	r2, sp, #156
  33f14a:	af2a      	add	r7, sp, #168
  33f14c:	6093      	str	r3, [r2, #8]
  33f14e:	4641      	mov	r1, r8
  33f150:	6055      	str	r5, [r2, #4]
  33f152:	1c38      	adds	r0, r7, #0
  33f154:	9527      	str	r5, [sp, #156]
  33f156:	f74f f9f5 	bl	28e544 <_ZNK6glitch4core10quaternionmlERKNS0_8vector3dIfEE>
  33f15a:	60bd      	str	r5, [r7, #8]
  33f15c:	1c38      	adds	r0, r7, #0
  33f15e:	f750 fe8b 	bl	28fe78 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  33f162:	982a      	ldr	r0, [sp, #168]
  33f164:	6879      	ldr	r1, [r7, #4]
  33f166:	68ba      	ldr	r2, [r7, #8]
  33f168:	4682      	mov	sl, r0
  33f16a:	4688      	mov	r8, r1
  33f16c:	1c01      	adds	r1, r0, #0
  33f16e:	4691      	mov	r9, r2
  33f170:	f740 e80c 	blx	27f18c <_stack+0x1ff18c>
  33f174:	4641      	mov	r1, r8
  33f176:	4683      	mov	fp, r0
  33f178:	4640      	mov	r0, r8
  33f17a:	f740 e808 	blx	27f18c <_stack+0x1ff18c>
  33f17e:	1c01      	adds	r1, r0, #0
  33f180:	4658      	mov	r0, fp
  33f182:	f73f ef2c 	blx	27efdc <_stack+0x1fefdc>
  33f186:	4649      	mov	r1, r9
  33f188:	4683      	mov	fp, r0
  33f18a:	4648      	mov	r0, r9
  33f18c:	f73f effe 	blx	27f18c <_stack+0x1ff18c>
  33f190:	1c01      	adds	r1, r0, #0
  33f192:	4658      	mov	r0, fp
  33f194:	f73f ef22 	blx	27efdc <_stack+0x1fefdc>
  33f198:	1c29      	adds	r1, r5, #0
  33f19a:	f73f eb4e 	blx	27e838 <_stack+0x1fe838>
  33f19e:	46ab      	mov	fp, r5
  33f1a0:	2800      	cmp	r0, #0
  33f1a2:	d02d      	beq.n	33f200 <_ZN10Helicopter12UpdatePhysicEf+0x34c>
  33f1a4:	1c29      	adds	r1, r5, #0
  33f1a6:	4650      	mov	r0, sl
  33f1a8:	f73f eff0 	blx	27f18c <_stack+0x1ff18c>
  33f1ac:	2380      	movs	r3, #128
  33f1ae:	061b      	lsls	r3, r3, #24
  33f1b0:	1c19      	adds	r1, r3, #0
  33f1b2:	4441      	add	r1, r8
  33f1b4:	f73f ef12 	blx	27efdc <_stack+0x1fefdc>
  33f1b8:	1c29      	adds	r1, r5, #0
  33f1ba:	4680      	mov	r8, r0
  33f1bc:	4648      	mov	r0, r9
  33f1be:	f73f efe6 	blx	27f18c <_stack+0x1ff18c>
  33f1c2:	1c01      	adds	r1, r0, #0
  33f1c4:	4640      	mov	r0, r8
  33f1c6:	f73f ef0a 	blx	27efdc <_stack+0x1fefdc>
  33f1ca:	4939      	ldr	r1, [pc, #228]	(33f2b0 <_ZN10Helicopter12UpdatePhysicEf+0x3fc>)
  33f1cc:	1c05      	adds	r5, r0, #0
  33f1ce:	f73f ed08 	blx	27ebe0 <_stack+0x1febe0>
  33f1d2:	2800      	cmp	r0, #0
  33f1d4:	d001      	beq.n	33f1da <_ZN10Helicopter12UpdatePhysicEf+0x326>
  33f1d6:	f000 fbf9 	bl	33f9cc <_ZN10Helicopter12UpdatePhysicEf+0xb18>
  33f1da:	21fe      	movs	r1, #254
  33f1dc:	1c28      	adds	r0, r5, #0
  33f1de:	0589      	lsls	r1, r1, #22
  33f1e0:	f73f ecfe 	blx	27ebe0 <_stack+0x1febe0>
  33f1e4:	2800      	cmp	r0, #0
  33f1e6:	d101      	bne.n	33f1ec <_ZN10Helicopter12UpdatePhysicEf+0x338>
  33f1e8:	25fe      	movs	r5, #254
  33f1ea:	05ad      	lsls	r5, r5, #22
  33f1ec:	1c28      	adds	r0, r5, #0
  33f1ee:	f73f eb72 	blx	27e8d4 <_stack+0x1fe8d4>
  33f1f2:	6879      	ldr	r1, [r7, #4]
  33f1f4:	4683      	mov	fp, r0
  33f1f6:	68ba      	ldr	r2, [r7, #8]
  33f1f8:	982a      	ldr	r0, [sp, #168]
  33f1fa:	4688      	mov	r8, r1
  33f1fc:	4691      	mov	r9, r2
  33f1fe:	4682      	mov	sl, r0
  33f200:	2100      	movs	r1, #0
  33f202:	4640      	mov	r0, r8
  33f204:	f73f efc2 	blx	27f18c <_stack+0x1ff18c>
  33f208:	4651      	mov	r1, sl
  33f20a:	f73f eee8 	blx	27efdc <_stack+0x1fefdc>
  33f20e:	2100      	movs	r1, #0
  33f210:	1c05      	adds	r5, r0, #0
  33f212:	4648      	mov	r0, r9
  33f214:	f73f efba 	blx	27f18c <_stack+0x1ff18c>
  33f218:	1c01      	adds	r1, r0, #0
  33f21a:	1c28      	adds	r0, r5, #0
  33f21c:	f73f eede 	blx	27efdc <_stack+0x1fefdc>
  33f220:	2100      	movs	r1, #0
  33f222:	f73f eb0a 	blx	27e838 <_stack+0x1fe838>
  33f226:	2800      	cmp	r0, #0
  33f228:	d004      	beq.n	33f234 <_ZN10Helicopter12UpdatePhysicEf+0x380>
  33f22a:	2080      	movs	r0, #128
  33f22c:	0600      	lsls	r0, r0, #24
  33f22e:	1c03      	adds	r3, r0, #0
  33f230:	445b      	add	r3, fp
  33f232:	469b      	mov	fp, r3
  33f234:	491f      	ldr	r1, [pc, #124]	(33f2b4 <_ZN10Helicopter12UpdatePhysicEf+0x400>)
  33f236:	4658      	mov	r0, fp
  33f238:	f73f efa8 	blx	27f18c <_stack+0x1ff18c>
  33f23c:	f73f ed4e 	blx	27ecdc <_stack+0x1fecdc>
  33f240:	2500      	movs	r5, #0
  33f242:	1c0b      	adds	r3, r1, #0
  33f244:	a924      	add	r1, sp, #144
  33f246:	1c02      	adds	r2, r0, #0
  33f248:	604d      	str	r5, [r1, #4]
  33f24a:	608d      	str	r5, [r1, #8]
  33f24c:	1c30      	adds	r0, r6, #0
  33f24e:	9100      	str	r1, [sp, #0]
  33f250:	9524      	str	r5, [sp, #144]
  33f252:	f7e6 fbc1 	bl	3259d8 <_ZN6glitch4core8vector3dIfE10rotateXYByEdRKS2_>
  33f256:	1c30      	adds	r0, r6, #0
  33f258:	f750 fe0e 	bl	28fe78 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  33f25c:	687a      	ldr	r2, [r7, #4]
  33f25e:	992a      	ldr	r1, [sp, #168]
  33f260:	68bf      	ldr	r7, [r7, #8]
  33f262:	23a0      	movs	r3, #160
  33f264:	910e      	str	r1, [sp, #56]
  33f266:	9210      	str	r2, [sp, #64]
  33f268:	970b      	str	r7, [sp, #44]
  33f26a:	009b      	lsls	r3, r3, #2
  33f26c:	58e3      	ldr	r3, [r4, r3]
  33f26e:	2b00      	cmp	r3, #0
  33f270:	d101      	bne.n	33f276 <_ZN10Helicopter12UpdatePhysicEf+0x3c2>
  33f272:	f000 fcbb 	bl	33fbec <_ZN10Helicopter12UpdatePhysicEf+0xd38>
  33f276:	23c8      	movs	r3, #200
  33f278:	005b      	lsls	r3, r3, #1
  33f27a:	58e7      	ldr	r7, [r4, r3]
  33f27c:	1c29      	adds	r1, r5, #0
  33f27e:	1c38      	adds	r0, r7, #0
  33f280:	f73f eada 	blx	27e838 <_stack+0x1fe838>
  33f284:	2800      	cmp	r0, #0
  33f286:	d000      	beq.n	33f28a <_ZN10Helicopter12UpdatePhysicEf+0x3d6>
  33f288:	e394      	b.n	33f9b4 <_ZN10Helicopter12UpdatePhysicEf+0xb00>
  33f28a:	e015      	b.n	33f2b8 <_ZN10Helicopter12UpdatePhysicEf+0x404>
  33f28c:	00334cbe 	.word	0x00334cbe
  33f290:	0000041c 	.word	0x0000041c
  33f294:	000033a4 	.word	0x000033a4
  33f298:	3f733333 	.word	0x3f733333
  33f29c:	3d4ccccd 	.word	0x3d4ccccd
  33f2a0:	00000434 	.word	0x00000434
  33f2a4:	0000043c 	.word	0x0000043c
  33f2a8:	c47a0000 	.word	0xc47a0000
  33f2ac:	420c0000 	.word	0x420c0000
  33f2b0:	bf800000 	.word	0xbf800000
  33f2b4:	42652ee0 	.word	0x42652ee0
  33f2b8:	23c6      	movs	r3, #198
  33f2ba:	005b      	lsls	r3, r3, #1
  33f2bc:	58e7      	ldr	r7, [r4, r3]
  33f2be:	1c29      	adds	r1, r5, #0
  33f2c0:	1c38      	adds	r0, r7, #0
  33f2c2:	f73f eaba 	blx	27e838 <_stack+0x1fe838>
  33f2c6:	2800      	cmp	r0, #0
  33f2c8:	d001      	beq.n	33f2ce <_ZN10Helicopter12UpdatePhysicEf+0x41a>
  33f2ca:	f000 fc60 	bl	33fb8e <_ZN10Helicopter12UpdatePhysicEf+0xcda>
  33f2ce:	20fe      	movs	r0, #254
  33f2d0:	0580      	lsls	r0, r0, #22
  33f2d2:	49f5      	ldr	r1, [pc, #980]	(33f6a8 <_ZN10Helicopter12UpdatePhysicEf+0x7f4>)
  33f2d4:	f73f ef5a 	blx	27f18c <_stack+0x1ff18c>
  33f2d8:	23ac      	movs	r3, #172
  33f2da:	58e1      	ldr	r1, [r4, r3]
  33f2dc:	1c07      	adds	r7, r0, #0
  33f2de:	f73f ee7e 	blx	27efdc <_stack+0x1fefdc>
  33f2e2:	9930      	ldr	r1, [sp, #192]
  33f2e4:	1c05      	adds	r5, r0, #0
  33f2e6:	f73f ef52 	blx	27f18c <_stack+0x1ff18c>
  33f2ea:	6871      	ldr	r1, [r6, #4]
  33f2ec:	4680      	mov	r8, r0
  33f2ee:	9030      	str	r0, [sp, #192]
  33f2f0:	1c28      	adds	r0, r5, #0
  33f2f2:	f73f ef4c 	blx	27f18c <_stack+0x1ff18c>
  33f2f6:	68b1      	ldr	r1, [r6, #8]
  33f2f8:	1c05      	adds	r5, r0, #0
  33f2fa:	6070      	str	r0, [r6, #4]
  33f2fc:	1c38      	adds	r0, r7, #0
  33f2fe:	f73f ef46 	blx	27f18c <_stack+0x1ff18c>
  33f302:	2380      	movs	r3, #128
  33f304:	061b      	lsls	r3, r3, #24
  33f306:	900d      	str	r0, [sp, #52]
  33f308:	60b0      	str	r0, [r6, #8]
  33f30a:	49e8      	ldr	r1, [pc, #928]	(33f6ac <_ZN10Helicopter12UpdatePhysicEf+0x7f8>)
  33f30c:	4640      	mov	r0, r8
  33f30e:	18ed      	adds	r5, r5, r3
  33f310:	f73f ef3c 	blx	27f18c <_stack+0x1ff18c>
  33f314:	49e5      	ldr	r1, [pc, #916]	(33f6ac <_ZN10Helicopter12UpdatePhysicEf+0x7f8>)
  33f316:	9008      	str	r0, [sp, #32]
  33f318:	1c28      	adds	r0, r5, #0
  33f31a:	f73f ef38 	blx	27f18c <_stack+0x1ff18c>
  33f31e:	9009      	str	r0, [sp, #36]
  33f320:	9807      	ldr	r0, [sp, #28]
  33f322:	2800      	cmp	r0, #0
  33f324:	d001      	beq.n	33f32a <_ZN10Helicopter12UpdatePhysicEf+0x476>
  33f326:	2100      	movs	r1, #0
  33f328:	910d      	str	r1, [sp, #52]
  33f32a:	69a3      	ldr	r3, [r4, #24]
  33f32c:	ad21      	add	r5, sp, #132
  33f32e:	6b1f      	ldr	r7, [r3, #48]
  33f330:	1c3e      	adds	r6, r7, #0
  33f332:	37a1      	adds	r7, #161
  33f334:	36d0      	adds	r6, #208
  33f336:	37ff      	adds	r7, #255
  33f338:	6af9      	ldr	r1, [r7, #44]
  33f33a:	6af0      	ldr	r0, [r6, #44]
  33f33c:	f73f ee4e 	blx	27efdc <_stack+0x1fefdc>
  33f340:	21fc      	movs	r1, #252
  33f342:	0589      	lsls	r1, r1, #22
  33f344:	f73f ef22 	blx	27f18c <_stack+0x1ff18c>
  33f348:	6b39      	ldr	r1, [r7, #48]
  33f34a:	4680      	mov	r8, r0
  33f34c:	6b30      	ldr	r0, [r6, #48]
  33f34e:	f73f ee46 	blx	27efdc <_stack+0x1fefdc>
  33f352:	21fc      	movs	r1, #252
  33f354:	0589      	lsls	r1, r1, #22
  33f356:	f73f ef1a 	blx	27f18c <_stack+0x1ff18c>
  33f35a:	6ab9      	ldr	r1, [r7, #40]
  33f35c:	4682      	mov	sl, r0
  33f35e:	6ab0      	ldr	r0, [r6, #40]
  33f360:	f73f ee3c 	blx	27efdc <_stack+0x1fefdc>
  33f364:	21fc      	movs	r1, #252
  33f366:	0589      	lsls	r1, r1, #22
  33f368:	f73f ef10 	blx	27f18c <_stack+0x1ff18c>
  33f36c:	4642      	mov	r2, r8
  33f36e:	4653      	mov	r3, sl
  33f370:	606a      	str	r2, [r5, #4]
  33f372:	60ab      	str	r3, [r5, #8]
  33f374:	9021      	str	r0, [sp, #132]
  33f376:	1c28      	adds	r0, r5, #0
  33f378:	f750 fd7e 	bl	28fe78 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  33f37c:	2398      	movs	r3, #152
  33f37e:	58e0      	ldr	r0, [r4, r3]
  33f380:	f73f ea4e 	blx	27e820 <_stack+0x1fe820>
  33f384:	49ca      	ldr	r1, [pc, #808]	(33f6b0 <_ZN10Helicopter12UpdatePhysicEf+0x7fc>)
  33f386:	f73f ef02 	blx	27f18c <_stack+0x1ff18c>
  33f38a:	6869      	ldr	r1, [r5, #4]
  33f38c:	68aa      	ldr	r2, [r5, #8]
  33f38e:	1c07      	adds	r7, r0, #0
  33f390:	9821      	ldr	r0, [sp, #132]
  33f392:	468a      	mov	sl, r1
  33f394:	2100      	movs	r1, #0
  33f396:	4691      	mov	r9, r2
  33f398:	4680      	mov	r8, r0
  33f39a:	f73f eef8 	blx	27f18c <_stack+0x1ff18c>
  33f39e:	2100      	movs	r1, #0
  33f3a0:	1c06      	adds	r6, r0, #0
  33f3a2:	4650      	mov	r0, sl
  33f3a4:	f73f eef2 	blx	27f18c <_stack+0x1ff18c>
  33f3a8:	1c01      	adds	r1, r0, #0
  33f3aa:	1c30      	adds	r0, r6, #0
  33f3ac:	f73f ee16 	blx	27efdc <_stack+0x1fefdc>
  33f3b0:	4649      	mov	r1, r9
  33f3b2:	1c06      	adds	r6, r0, #0
  33f3b4:	1c38      	adds	r0, r7, #0
  33f3b6:	f73f eeea 	blx	27f18c <_stack+0x1ff18c>
  33f3ba:	1c01      	adds	r1, r0, #0
  33f3bc:	1c30      	adds	r0, r6, #0
  33f3be:	f73f ee0e 	blx	27efdc <_stack+0x1fefdc>
  33f3c2:	1c06      	adds	r6, r0, #0
  33f3c4:	1c31      	adds	r1, r6, #0
  33f3c6:	4640      	mov	r0, r8
  33f3c8:	f73f eee0 	blx	27f18c <_stack+0x1ff18c>
  33f3cc:	1c31      	adds	r1, r6, #0
  33f3ce:	9021      	str	r0, [sp, #132]
  33f3d0:	4650      	mov	r0, sl
  33f3d2:	f73f eedc 	blx	27f18c <_stack+0x1ff18c>
  33f3d6:	1c31      	adds	r1, r6, #0
  33f3d8:	6068      	str	r0, [r5, #4]
  33f3da:	4648      	mov	r0, r9
  33f3dc:	f73f eed6 	blx	27f18c <_stack+0x1ff18c>
  33f3e0:	60a8      	str	r0, [r5, #8]
  33f3e2:	6823      	ldr	r3, [r4, #0]
  33f3e4:	ad1e      	add	r5, sp, #120
  33f3e6:	1c21      	adds	r1, r4, #0
  33f3e8:	6ddb      	ldr	r3, [r3, #92]
  33f3ea:	1c28      	adds	r0, r5, #0
  33f3ec:	69a6      	ldr	r6, [r4, #24]
  33f3ee:	4798      	blx	r3
  33f3f0:	6822      	ldr	r2, [r4, #0]
  33f3f2:	239c      	movs	r3, #156
  33f3f4:	1c20      	adds	r0, r4, #0
  33f3f6:	58d3      	ldr	r3, [r2, r3]
  33f3f8:	4798      	blx	r3
  33f3fa:	1c03      	adds	r3, r0, #0
  33f3fc:	6899      	ldr	r1, [r3, #8]
  33f3fe:	6940      	ldr	r0, [r0, #20]
  33f400:	f73f ea50 	blx	27e8a4 <_stack+0x1fe8a4>
  33f404:	2300      	movs	r3, #0
  33f406:	1c02      	adds	r2, r0, #0
  33f408:	1c29      	adds	r1, r5, #0
  33f40a:	1c30      	adds	r0, r6, #0
  33f40c:	9300      	str	r3, [sp, #0]
  33f40e:	f76f fb11 	bl	2aea34 <_ZN16PhysicAttributes9GetHeightERKN6glitch4core8vector3dIfEEfib>
  33f412:	239b      	movs	r3, #155
  33f414:	009b      	lsls	r3, r3, #2
  33f416:	50e0      	str	r0, [r4, r3]
  33f418:	23f5      	movs	r3, #245
  33f41a:	009b      	lsls	r3, r3, #2
  33f41c:	58e0      	ldr	r0, [r4, r3]
  33f41e:	49a5      	ldr	r1, [pc, #660]	(33f6b4 <_ZN10Helicopter12UpdatePhysicEf+0x800>)
  33f420:	f73f ea0a 	blx	27e838 <_stack+0x1fe838>
  33f424:	2800      	cmp	r0, #0
  33f426:	d100      	bne.n	33f42a <_ZN10Helicopter12UpdatePhysicEf+0x576>
  33f428:	e393      	b.n	33fb52 <_ZN10Helicopter12UpdatePhysicEf+0xc9e>
  33f42a:	2394      	movs	r3, #148
  33f42c:	009b      	lsls	r3, r3, #2
  33f42e:	58e3      	ldr	r3, [r4, r3]
  33f430:	ad36      	add	r5, sp, #216
  33f432:	6c1a      	ldr	r2, [r3, #64]
  33f434:	9236      	str	r2, [sp, #216]
  33f436:	6c5b      	ldr	r3, [r3, #68]
  33f438:	9f36      	ldr	r7, [sp, #216]
  33f43a:	606b      	str	r3, [r5, #4]
  33f43c:	686e      	ldr	r6, [r5, #4]
  33f43e:	1c28      	adds	r0, r5, #0
  33f440:	f75d fd60 	bl	29cf04 <_ZN6b2Vec29NormalizeEv>
  33f444:	1c39      	adds	r1, r7, #0
  33f446:	1c38      	adds	r0, r7, #0
  33f448:	f73f eea0 	blx	27f18c <_stack+0x1ff18c>
  33f44c:	1c31      	adds	r1, r6, #0
  33f44e:	1c07      	adds	r7, r0, #0
  33f450:	1c30      	adds	r0, r6, #0
  33f452:	f73f ee9c 	blx	27f18c <_stack+0x1ff18c>
  33f456:	1c01      	adds	r1, r0, #0
  33f458:	1c38      	adds	r0, r7, #0
  33f45a:	f73f edc0 	blx	27efdc <_stack+0x1fefdc>
  33f45e:	4996      	ldr	r1, [pc, #600]	(33f6b8 <_ZN10Helicopter12UpdatePhysicEf+0x804>)
  33f460:	f73f ee94 	blx	27f18c <_stack+0x1ff18c>
  33f464:	4991      	ldr	r1, [pc, #580]	(33f6ac <_ZN10Helicopter12UpdatePhysicEf+0x7f8>)
  33f466:	f73f ee92 	blx	27f18c <_stack+0x1ff18c>
  33f46a:	4994      	ldr	r1, [pc, #592]	(33f6bc <_ZN10Helicopter12UpdatePhysicEf+0x808>)
  33f46c:	f73f ee8e 	blx	27f18c <_stack+0x1ff18c>
  33f470:	9b36      	ldr	r3, [sp, #216]
  33f472:	1c06      	adds	r6, r0, #0
  33f474:	2700      	movs	r7, #0
  33f476:	1c19      	adds	r1, r3, #0
  33f478:	469a      	mov	sl, r3
  33f47a:	f73f ee88 	blx	27f18c <_stack+0x1ff18c>
  33f47e:	686d      	ldr	r5, [r5, #4]
  33f480:	9004      	str	r0, [sp, #16]
  33f482:	1c30      	adds	r0, r6, #0
  33f484:	1c29      	adds	r1, r5, #0
  33f486:	f73f ee82 	blx	27f18c <_stack+0x1ff18c>
  33f48a:	2384      	movs	r3, #132
  33f48c:	58e3      	ldr	r3, [r4, r3]
  33f48e:	46a9      	mov	r9, r5
  33f490:	4683      	mov	fp, r0
  33f492:	4698      	mov	r8, r3
  33f494:	2b00      	cmp	r3, #0
  33f496:	dd14      	ble.n	33f4c2 <_ZN10Helicopter12UpdatePhysicEf+0x60e>
  33f498:	2388      	movs	r3, #136
  33f49a:	58e6      	ldr	r6, [r4, r3]
  33f49c:	2700      	movs	r7, #0
  33f49e:	1c23      	adds	r3, r4, #0
  33f4a0:	3634      	adds	r6, #52
  33f4a2:	4644      	mov	r4, r8
  33f4a4:	2500      	movs	r5, #0
  33f4a6:	1c38      	adds	r0, r7, #0
  33f4a8:	4698      	mov	r8, r3
  33f4aa:	7833      	ldrb	r3, [r6, #0]
  33f4ac:	2b00      	cmp	r3, #0
  33f4ae:	d002      	beq.n	33f4b6 <_ZN10Helicopter12UpdatePhysicEf+0x602>
  33f4b0:	4983      	ldr	r1, [pc, #524]	(33f6c0 <_ZN10Helicopter12UpdatePhysicEf+0x80c>)
  33f4b2:	f73f ed94 	blx	27efdc <_stack+0x1fefdc>
  33f4b6:	3501      	adds	r5, #1
  33f4b8:	3648      	adds	r6, #72
  33f4ba:	42a5      	cmp	r5, r4
  33f4bc:	d1f5      	bne.n	33f4aa <_ZN10Helicopter12UpdatePhysicEf+0x5f6>
  33f4be:	1c07      	adds	r7, r0, #0
  33f4c0:	4644      	mov	r4, r8
  33f4c2:	23ac      	movs	r3, #172
  33f4c4:	58e6      	ldr	r6, [r4, r3]
  33f4c6:	2387      	movs	r3, #135
  33f4c8:	00db      	lsls	r3, r3, #3
  33f4ca:	58e5      	ldr	r5, [r4, r3]
  33f4cc:	2100      	movs	r1, #0
  33f4ce:	1c28      	adds	r0, r5, #0
  33f4d0:	f73f e9b2 	blx	27e838 <_stack+0x1fe838>
  33f4d4:	2800      	cmp	r0, #0
  33f4d6:	d000      	beq.n	33f4da <_ZN10Helicopter12UpdatePhysicEf+0x626>
  33f4d8:	e332      	b.n	33fb40 <_ZN10Helicopter12UpdatePhysicEf+0xc8c>
  33f4da:	21fe      	movs	r1, #254
  33f4dc:	0589      	lsls	r1, r1, #22
  33f4de:	1c30      	adds	r0, r6, #0
  33f4e0:	f73f ee54 	blx	27f18c <_stack+0x1ff18c>
  33f4e4:	1c39      	adds	r1, r7, #0
  33f4e6:	f73f ed7a 	blx	27efdc <_stack+0x1fefdc>
  33f4ea:	4651      	mov	r1, sl
  33f4ec:	1c05      	adds	r5, r0, #0
  33f4ee:	f73f ee4e 	blx	27f18c <_stack+0x1ff18c>
  33f4f2:	4649      	mov	r1, r9
  33f4f4:	1c06      	adds	r6, r0, #0
  33f4f6:	1c28      	adds	r0, r5, #0
  33f4f8:	f73f ee48 	blx	27f18c <_stack+0x1ff18c>
  33f4fc:	1c31      	adds	r1, r6, #0
  33f4fe:	1c07      	adds	r7, r0, #0
  33f500:	9804      	ldr	r0, [sp, #16]
  33f502:	f73f ed6c 	blx	27efdc <_stack+0x1fefdc>
  33f506:	1c39      	adds	r1, r7, #0
  33f508:	1c05      	adds	r5, r0, #0
  33f50a:	4658      	mov	r0, fp
  33f50c:	f73f ed66 	blx	27efdc <_stack+0x1fefdc>
  33f510:	1c06      	adds	r6, r0, #0
  33f512:	20fe      	movs	r0, #254
  33f514:	9906      	ldr	r1, [sp, #24]
  33f516:	0580      	lsls	r0, r0, #22
  33f518:	f73f e9c4 	blx	27e8a4 <_stack+0x1fe8a4>
  33f51c:	1c29      	adds	r1, r5, #0
  33f51e:	900c      	str	r0, [sp, #48]
  33f520:	9808      	ldr	r0, [sp, #32]
  33f522:	f73f e9c0 	blx	27e8a4 <_stack+0x1fe8a4>
  33f526:	1c31      	adds	r1, r6, #0
  33f528:	1c05      	adds	r5, r0, #0
  33f52a:	9809      	ldr	r0, [sp, #36]
  33f52c:	f73f e9ba 	blx	27e8a4 <_stack+0x1fe8a4>
  33f530:	1c29      	adds	r1, r5, #0
  33f532:	1c06      	adds	r6, r0, #0
  33f534:	980c      	ldr	r0, [sp, #48]
  33f536:	f73f ee2a 	blx	27f18c <_stack+0x1ff18c>
  33f53a:	1c31      	adds	r1, r6, #0
  33f53c:	1c07      	adds	r7, r0, #0
  33f53e:	980c      	ldr	r0, [sp, #48]
  33f540:	f73f ee24 	blx	27f18c <_stack+0x1ff18c>
  33f544:	2394      	movs	r3, #148
  33f546:	009b      	lsls	r3, r3, #2
  33f548:	58e5      	ldr	r5, [r4, r3]
  33f54a:	2208      	movs	r2, #8
  33f54c:	1c06      	adds	r6, r0, #0
  33f54e:	882b      	ldrh	r3, [r5, #0]
  33f550:	4213      	tst	r3, r2
  33f552:	d004      	beq.n	33f55e <_ZN10Helicopter12UpdatePhysicEf+0x6aa>
  33f554:	4393      	bics	r3, r2
  33f556:	802b      	strh	r3, [r5, #0]
  33f558:	2200      	movs	r2, #0
  33f55a:	238c      	movs	r3, #140
  33f55c:	50ea      	str	r2, [r5, r3]
  33f55e:	6ce8      	ldr	r0, [r5, #76]
  33f560:	1c39      	adds	r1, r7, #0
  33f562:	f73f ed3c 	blx	27efdc <_stack+0x1fefdc>
  33f566:	1c31      	adds	r1, r6, #0
  33f568:	64e8      	str	r0, [r5, #76]
  33f56a:	6d28      	ldr	r0, [r5, #80]
  33f56c:	f73f ed36 	blx	27efdc <_stack+0x1fefdc>
  33f570:	6528      	str	r0, [r5, #80]
  33f572:	6d68      	ldr	r0, [r5, #84]
  33f574:	6ae9      	ldr	r1, [r5, #44]
  33f576:	4680      	mov	r8, r0
  33f578:	6868      	ldr	r0, [r5, #4]
  33f57a:	f73f e994 	blx	27e8a4 <_stack+0x1fe8a4>
  33f57e:	1c01      	adds	r1, r0, #0
  33f580:	1c30      	adds	r0, r6, #0
  33f582:	f73f ee04 	blx	27f18c <_stack+0x1ff18c>
  33f586:	6b29      	ldr	r1, [r5, #48]
  33f588:	1c06      	adds	r6, r0, #0
  33f58a:	68a8      	ldr	r0, [r5, #8]
  33f58c:	f73f e98a 	blx	27e8a4 <_stack+0x1fe8a4>
  33f590:	1c01      	adds	r1, r0, #0
  33f592:	1c38      	adds	r0, r7, #0
  33f594:	f73f edfa 	blx	27f18c <_stack+0x1ff18c>
  33f598:	1c01      	adds	r1, r0, #0
  33f59a:	1c30      	adds	r0, r6, #0
  33f59c:	f73f e982 	blx	27e8a4 <_stack+0x1fe8a4>
  33f5a0:	1c01      	adds	r1, r0, #0
  33f5a2:	4640      	mov	r0, r8
  33f5a4:	f73f ed1a 	blx	27efdc <_stack+0x1fefdc>
  33f5a8:	6568      	str	r0, [r5, #84]
  33f5aa:	2594      	movs	r5, #148
  33f5ac:	00ad      	lsls	r5, r5, #2
  33f5ae:	5966      	ldr	r6, [r4, r5]
  33f5b0:	9803      	ldr	r0, [sp, #12]
  33f5b2:	6c71      	ldr	r1, [r6, #68]
  33f5b4:	6c37      	ldr	r7, [r6, #64]
  33f5b6:	4688      	mov	r8, r1
  33f5b8:	1c01      	adds	r1, r0, #0
  33f5ba:	f73f ede8 	blx	27f18c <_stack+0x1ff18c>
  33f5be:	1c39      	adds	r1, r7, #0
  33f5c0:	4682      	mov	sl, r0
  33f5c2:	1c38      	adds	r0, r7, #0
  33f5c4:	f73f ede2 	blx	27f18c <_stack+0x1ff18c>
  33f5c8:	4641      	mov	r1, r8
  33f5ca:	1c07      	adds	r7, r0, #0
  33f5cc:	4640      	mov	r0, r8
  33f5ce:	f73f edde 	blx	27f18c <_stack+0x1ff18c>
  33f5d2:	1c01      	adds	r1, r0, #0
  33f5d4:	1c38      	adds	r0, r7, #0
  33f5d6:	f73f ed02 	blx	27efdc <_stack+0x1fefdc>
  33f5da:	1c01      	adds	r1, r0, #0
  33f5dc:	4650      	mov	r0, sl
  33f5de:	f73f eb00 	blx	27ebe0 <_stack+0x1febe0>
  33f5e2:	2800      	cmp	r0, #0
  33f5e4:	d000      	beq.n	33f5e8 <_ZN10Helicopter12UpdatePhysicEf+0x734>
  33f5e6:	e2ba      	b.n	33fb5e <_ZN10Helicopter12UpdatePhysicEf+0xcaa>
  33f5e8:	23bc      	movs	r3, #188
  33f5ea:	005b      	lsls	r3, r3, #1
  33f5ec:	58e6      	ldr	r6, [r4, r3]
  33f5ee:	2500      	movs	r5, #0
  33f5f0:	1c29      	adds	r1, r5, #0
  33f5f2:	1c30      	adds	r0, r6, #0
  33f5f4:	f73f e920 	blx	27e838 <_stack+0x1fe838>
  33f5f8:	2800      	cmp	r0, #0
  33f5fa:	d100      	bne.n	33f5fe <_ZN10Helicopter12UpdatePhysicEf+0x74a>
  33f5fc:	e295      	b.n	33fb2a <_ZN10Helicopter12UpdatePhysicEf+0xc76>
  33f5fe:	9b07      	ldr	r3, [sp, #28]
  33f600:	1c2a      	adds	r2, r5, #0
  33f602:	2b00      	cmp	r3, #0
  33f604:	d115      	bne.n	33f632 <_ZN10Helicopter12UpdatePhysicEf+0x77e>
  33f606:	23ba      	movs	r3, #186
  33f608:	005b      	lsls	r3, r3, #1
  33f60a:	5ce3      	ldrb	r3, [r4, r3]
  33f60c:	2b00      	cmp	r3, #0
  33f60e:	d000      	beq.n	33f612 <_ZN10Helicopter12UpdatePhysicEf+0x75e>
  33f610:	e2ca      	b.n	33fba8 <_ZN10Helicopter12UpdatePhysicEf+0xcf4>
  33f612:	20fe      	movs	r0, #254
  33f614:	0580      	lsls	r0, r0, #22
  33f616:	1c31      	adds	r1, r6, #0
  33f618:	f73f edb8 	blx	27f18c <_stack+0x1ff18c>
  33f61c:	1c01      	adds	r1, r0, #0
  33f61e:	980c      	ldr	r0, [sp, #48]
  33f620:	f73f edb4 	blx	27f18c <_stack+0x1ff18c>
  33f624:	4927      	ldr	r1, [pc, #156]	(33f6c4 <_ZN10Helicopter12UpdatePhysicEf+0x810>)
  33f626:	f73f edb2 	blx	27f18c <_stack+0x1ff18c>
  33f62a:	4927      	ldr	r1, [pc, #156]	(33f6c8 <_ZN10Helicopter12UpdatePhysicEf+0x814>)
  33f62c:	f73f ed42 	blx	27f0b4 <_stack+0x1ff0b4>
  33f630:	1c02      	adds	r2, r0, #0
  33f632:	2394      	movs	r3, #148
  33f634:	009b      	lsls	r3, r3, #2
  33f636:	58e6      	ldr	r6, [r4, r3]
  33f638:	9805      	ldr	r0, [sp, #20]
  33f63a:	4b1c      	ldr	r3, [pc, #112]	(33f6ac <_ZN10Helicopter12UpdatePhysicEf+0x7f8>)
  33f63c:	6cb1      	ldr	r1, [r6, #72]
  33f63e:	9000      	str	r0, [sp, #0]
  33f640:	1c20      	adds	r0, r4, #0
  33f642:	f007 f9ad 	bl	3469a0 <_ZNK7Vehicle19_accelerateVelocityEffff>
  33f646:	64b0      	str	r0, [r6, #72]
  33f648:	229a      	movs	r2, #154
  33f64a:	2394      	movs	r3, #148
  33f64c:	0052      	lsls	r2, r2, #1
  33f64e:	005b      	lsls	r3, r3, #1
  33f650:	58e1      	ldr	r1, [r4, r3]
  33f652:	58a0      	ldr	r0, [r4, r2]
  33f654:	f73f e926 	blx	27e8a4 <_stack+0x1fe8a4>
  33f658:	229c      	movs	r2, #156
  33f65a:	2396      	movs	r3, #150
  33f65c:	9010      	str	r0, [sp, #64]
  33f65e:	0052      	lsls	r2, r2, #1
  33f660:	005b      	lsls	r3, r3, #1
  33f662:	58e1      	ldr	r1, [r4, r3]
  33f664:	58a0      	ldr	r0, [r4, r2]
  33f666:	f73f e91e 	blx	27e8a4 <_stack+0x1fe8a4>
  33f66a:	229e      	movs	r2, #158
  33f66c:	2398      	movs	r3, #152
  33f66e:	9011      	str	r0, [sp, #68]
  33f670:	005b      	lsls	r3, r3, #1
  33f672:	0052      	lsls	r2, r2, #1
  33f674:	58e1      	ldr	r1, [r4, r3]
  33f676:	58a0      	ldr	r0, [r4, r2]
  33f678:	f73f e914 	blx	27e8a4 <_stack+0x1fe8a4>
  33f67c:	2384      	movs	r3, #132
  33f67e:	9012      	str	r0, [sp, #72]
  33f680:	58e3      	ldr	r3, [r4, r3]
  33f682:	2b00      	cmp	r3, #0
  33f684:	dc00      	bgt.n	33f688 <_ZN10Helicopter12UpdatePhysicEf+0x7d4>
  33f686:	e207      	b.n	33fa98 <_ZN10Helicopter12UpdatePhysicEf+0xbe4>
  33f688:	4910      	ldr	r1, [pc, #64]	(33f6cc <_ZN10Helicopter12UpdatePhysicEf+0x818>)
  33f68a:	9805      	ldr	r0, [sp, #20]
  33f68c:	f73f ed7e 	blx	27f18c <_stack+0x1ff18c>
  33f690:	21d0      	movs	r1, #208
  33f692:	900e      	str	r0, [sp, #56]
  33f694:	2201      	movs	r2, #1
  33f696:	2000      	movs	r0, #0
  33f698:	2300      	movs	r3, #0
  33f69a:	4689      	mov	r9, r1
  33f69c:	4690      	mov	r8, r2
  33f69e:	9303      	str	r3, [sp, #12]
  33f6a0:	900b      	str	r0, [sp, #44]
  33f6a2:	9009      	str	r0, [sp, #36]
  33f6a4:	e014      	b.n	33f6d0 <_ZN10Helicopter12UpdatePhysicEf+0x81c>
  33f6a6:	46c0      	nop			(mov r8, r8)
  33f6a8:	44f52a8f 	.word	0x44f52a8f
  33f6ac:	40400000 	.word	0x40400000
  33f6b0:	411ccccd 	.word	0x411ccccd
  33f6b4:	3d4ccccd 	.word	0x3d4ccccd
  33f6b8:	40c00000 	.word	0x40c00000
  33f6bc:	3ee66666 	.word	0x3ee66666
  33f6c0:	45bb8000 	.word	0x45bb8000
  33f6c4:	43480000 	.word	0x43480000
  33f6c8:	42c80000 	.word	0x42c80000
  33f6cc:	c4f52a8f 	.word	0xc4f52a8f
  33f6d0:	e0fe      	b.n	33f8d0 <_ZN10Helicopter12UpdatePhysicEf+0xa1c>
  33f6d2:	2902      	cmp	r1, #2
  33f6d4:	d100      	bne.n	33f6d8 <_ZN10Helicopter12UpdatePhysicEf+0x824>
  33f6d6:	e13b      	b.n	33f950 <_ZN10Helicopter12UpdatePhysicEf+0xa9c>
  33f6d8:	1c2b      	adds	r3, r5, #0
  33f6da:	330c      	adds	r3, #12
  33f6dc:	1c19      	adds	r1, r3, #0
  33f6de:	1c38      	adds	r0, r7, #0
  33f6e0:	9306      	str	r3, [sp, #24]
  33f6e2:	f766 f8f1 	bl	2a58c8 <_ZN16PhysicAttributes14GetWaterHeightERKN6glitch4core8vector3dIfEE>
  33f6e6:	49e1      	ldr	r1, [pc, #900]	(33fa6c <_ZN10Helicopter12UpdatePhysicEf+0xbb8>)
  33f6e8:	f73f e8dc 	blx	27e8a4 <_stack+0x1fe8a4>
  33f6ec:	4682      	mov	sl, r0
  33f6ee:	4651      	mov	r1, sl
  33f6f0:	4658      	mov	r0, fp
  33f6f2:	f73f ea76 	blx	27ebe0 <_stack+0x1febe0>
  33f6f6:	2800      	cmp	r0, #0
  33f6f8:	d000      	beq.n	33f6fc <_ZN10Helicopter12UpdatePhysicEf+0x848>
  33f6fa:	e13b      	b.n	33f974 <_ZN10Helicopter12UpdatePhysicEf+0xac0>
  33f6fc:	2388      	movs	r3, #136
  33f6fe:	58e6      	ldr	r6, [r4, r3]
  33f700:	9803      	ldr	r0, [sp, #12]
  33f702:	2100      	movs	r1, #0
  33f704:	1836      	adds	r6, r6, r0
  33f706:	6b37      	ldr	r7, [r6, #48]
  33f708:	9108      	str	r1, [sp, #32]
  33f70a:	9804      	ldr	r0, [sp, #16]
  33f70c:	9908      	ldr	r1, [sp, #32]
  33f70e:	f73f ec66 	blx	27efdc <_stack+0x1fefdc>
  33f712:	990c      	ldr	r1, [sp, #48]
  33f714:	9004      	str	r0, [sp, #16]
  33f716:	980d      	ldr	r0, [sp, #52]
  33f718:	f73f ed38 	blx	27f18c <_stack+0x1ff18c>
  33f71c:	9905      	ldr	r1, [sp, #20]
  33f71e:	f73f ed36 	blx	27f18c <_stack+0x1ff18c>
  33f722:	1c01      	adds	r1, r0, #0
  33f724:	9804      	ldr	r0, [sp, #16]
  33f726:	f73f ec5a 	blx	27efdc <_stack+0x1fefdc>
  33f72a:	1c39      	adds	r1, r7, #0
  33f72c:	f73f ec56 	blx	27efdc <_stack+0x1fefdc>
  33f730:	6330      	str	r0, [r6, #48]
  33f732:	6b2f      	ldr	r7, [r5, #48]
  33f734:	49ce      	ldr	r1, [pc, #824]	(33fa70 <_ZN10Helicopter12UpdatePhysicEf+0xbbc>)
  33f736:	1c38      	adds	r0, r7, #0
  33f738:	f73f ea52 	blx	27ebe0 <_stack+0x1febe0>
  33f73c:	2800      	cmp	r0, #0
  33f73e:	d100      	bne.n	33f742 <_ZN10Helicopter12UpdatePhysicEf+0x88e>
  33f740:	e18a      	b.n	33fa58 <_ZN10Helicopter12UpdatePhysicEf+0xba4>
  33f742:	4fcb      	ldr	r7, [pc, #812]	(33fa70 <_ZN10Helicopter12UpdatePhysicEf+0xbbc>)
  33f744:	632f      	str	r7, [r5, #48]
  33f746:	4658      	mov	r0, fp
  33f748:	4651      	mov	r1, sl
  33f74a:	f73f e876 	blx	27e838 <_stack+0x1fe838>
  33f74e:	2800      	cmp	r0, #0
  33f750:	d100      	bne.n	33f754 <_ZN10Helicopter12UpdatePhysicEf+0x8a0>
  33f752:	e176      	b.n	33fa42 <_ZN10Helicopter12UpdatePhysicEf+0xb8e>
  33f754:	9a05      	ldr	r2, [sp, #20]
  33f756:	1c20      	adds	r0, r4, #0
  33f758:	1c39      	adds	r1, r7, #0
  33f75a:	9200      	str	r2, [sp, #0]
  33f75c:	4bc5      	ldr	r3, [pc, #788]	(33fa74 <_ZN10Helicopter12UpdatePhysicEf+0xbc0>)
  33f75e:	2200      	movs	r2, #0
  33f760:	f007 f91e 	bl	3469a0 <_ZNK7Vehicle19_accelerateVelocityEffff>
  33f764:	6328      	str	r0, [r5, #48]
  33f766:	69a6      	ldr	r6, [r4, #24]
  33f768:	2334      	movs	r3, #52
  33f76a:	5ceb      	ldrb	r3, [r5, r3]
  33f76c:	2b00      	cmp	r3, #0
  33f76e:	d100      	bne.n	33f772 <_ZN10Helicopter12UpdatePhysicEf+0x8be>
  33f770:	e154      	b.n	33fa1c <_ZN10Helicopter12UpdatePhysicEf+0xb68>
  33f772:	6b33      	ldr	r3, [r6, #48]
  33f774:	444b      	add	r3, r9
  33f776:	885a      	ldrh	r2, [r3, #2]
  33f778:	4bbf      	ldr	r3, [pc, #764]	(33fa78 <_ZN10Helicopter12UpdatePhysicEf+0xbc4>)
  33f77a:	429a      	cmp	r2, r3
  33f77c:	d100      	bne.n	33f780 <_ZN10Helicopter12UpdatePhysicEf+0x8cc>
  33f77e:	e14d      	b.n	33fa1c <_ZN10Helicopter12UpdatePhysicEf+0xb68>
  33f780:	6822      	ldr	r2, [r4, #0]
  33f782:	239c      	movs	r3, #156
  33f784:	1c20      	adds	r0, r4, #0
  33f786:	58d3      	ldr	r3, [r2, r3]
  33f788:	4798      	blx	r3
  33f78a:	1c03      	adds	r3, r0, #0
  33f78c:	6899      	ldr	r1, [r3, #8]
  33f78e:	6940      	ldr	r0, [r0, #20]
  33f790:	f73f e888 	blx	27e8a4 <_stack+0x1fe8a4>
  33f794:	2300      	movs	r3, #0
  33f796:	1c02      	adds	r2, r0, #0
  33f798:	9300      	str	r3, [sp, #0]
  33f79a:	1c30      	adds	r0, r6, #0
  33f79c:	9906      	ldr	r1, [sp, #24]
  33f79e:	4643      	mov	r3, r8
  33f7a0:	f76f f948 	bl	2aea34 <_ZN16PhysicAttributes9GetHeightERKN6glitch4core8vector3dIfEEfib>
  33f7a4:	6969      	ldr	r1, [r5, #20]
  33f7a6:	6268      	str	r0, [r5, #36]
  33f7a8:	f73f e87c 	blx	27e8a4 <_stack+0x1fe8a4>
  33f7ac:	69a3      	ldr	r3, [r4, #24]
  33f7ae:	6b1b      	ldr	r3, [r3, #48]
  33f7b0:	444b      	add	r3, r9
  33f7b2:	6b19      	ldr	r1, [r3, #48]
  33f7b4:	f73f ecea 	blx	27f18c <_stack+0x1ff18c>
  33f7b8:	23f4      	movs	r3, #244
  33f7ba:	62a8      	str	r0, [r5, #40]
  33f7bc:	58e7      	ldr	r7, [r4, r3]
  33f7be:	1c06      	adds	r6, r0, #0
  33f7c0:	2080      	movs	r0, #128
  33f7c2:	0600      	lsls	r0, r0, #24
  33f7c4:	1838      	adds	r0, r7, r0
  33f7c6:	1c07      	adds	r7, r0, #0
  33f7c8:	1c39      	adds	r1, r7, #0
  33f7ca:	1c30      	adds	r0, r6, #0
  33f7cc:	f73f ea08 	blx	27ebe0 <_stack+0x1febe0>
  33f7d0:	2800      	cmp	r0, #0
  33f7d2:	d000      	beq.n	33f7d6 <_ZN10Helicopter12UpdatePhysicEf+0x922>
  33f7d4:	1c3e      	adds	r6, r7, #0
  33f7d6:	23f0      	movs	r3, #240
  33f7d8:	58e7      	ldr	r7, [r4, r3]
  33f7da:	1c30      	adds	r0, r6, #0
  33f7dc:	1c39      	adds	r1, r7, #0
  33f7de:	f73f ea00 	blx	27ebe0 <_stack+0x1febe0>
  33f7e2:	2800      	cmp	r0, #0
  33f7e4:	d100      	bne.n	33f7e8 <_ZN10Helicopter12UpdatePhysicEf+0x934>
  33f7e6:	1c3e      	adds	r6, r7, #0
  33f7e8:	62ae      	str	r6, [r5, #40]
  33f7ea:	696e      	ldr	r6, [r5, #20]
  33f7ec:	49a3      	ldr	r1, [pc, #652]	(33fa7c <_ZN10Helicopter12UpdatePhysicEf+0xbc8>)
  33f7ee:	1c30      	adds	r0, r6, #0
  33f7f0:	f73f e9f6 	blx	27ebe0 <_stack+0x1febe0>
  33f7f4:	2800      	cmp	r0, #0
  33f7f6:	d100      	bne.n	33f7fa <_ZN10Helicopter12UpdatePhysicEf+0x946>
  33f7f8:	e0f0      	b.n	33f9dc <_ZN10Helicopter12UpdatePhysicEf+0xb28>
  33f7fa:	69a3      	ldr	r3, [r4, #24]
  33f7fc:	1c30      	adds	r0, r6, #0
  33f7fe:	6b1b      	ldr	r3, [r3, #48]
  33f800:	444b      	add	r3, r9
  33f802:	3394      	adds	r3, #148
  33f804:	6819      	ldr	r1, [r3, #0]
  33f806:	f73f e9ec 	blx	27ebe0 <_stack+0x1febe0>
  33f80a:	2800      	cmp	r0, #0
  33f80c:	d100      	bne.n	33f810 <_ZN10Helicopter12UpdatePhysicEf+0x95c>
  33f80e:	e0e5      	b.n	33f9dc <_ZN10Helicopter12UpdatePhysicEf+0xb28>
  33f810:	6b2f      	ldr	r7, [r5, #48]
  33f812:	9805      	ldr	r0, [sp, #20]
  33f814:	1c39      	adds	r1, r7, #0
  33f816:	f73f ecba 	blx	27f18c <_stack+0x1ff18c>
  33f81a:	1c01      	adds	r1, r0, #0
  33f81c:	1c30      	adds	r0, r6, #0
  33f81e:	f73f ebde 	blx	27efdc <_stack+0x1fefdc>
  33f822:	1c06      	adds	r6, r0, #0
  33f824:	6168      	str	r0, [r5, #20]
  33f826:	6a6f      	ldr	r7, [r5, #36]
  33f828:	1c31      	adds	r1, r6, #0
  33f82a:	1c38      	adds	r0, r7, #0
  33f82c:	f73f e804 	blx	27e838 <_stack+0x1fe838>
  33f830:	2800      	cmp	r0, #0
  33f832:	d02f      	beq.n	33f894 <_ZN10Helicopter12UpdatePhysicEf+0x9e0>
  33f834:	616f      	str	r7, [r5, #20]
  33f836:	69a3      	ldr	r3, [r4, #24]
  33f838:	2b00      	cmp	r3, #0
  33f83a:	d029      	beq.n	33f890 <_ZN10Helicopter12UpdatePhysicEf+0x9dc>
  33f83c:	6b1e      	ldr	r6, [r3, #48]
  33f83e:	2380      	movs	r3, #128
  33f840:	061b      	lsls	r3, r3, #24
  33f842:	6ab0      	ldr	r0, [r6, #40]
  33f844:	18c0      	adds	r0, r0, r3
  33f846:	239a      	movs	r3, #154
  33f848:	005b      	lsls	r3, r3, #1
  33f84a:	58e1      	ldr	r1, [r4, r3]
  33f84c:	f73f ec9e 	blx	27f18c <_stack+0x1ff18c>
  33f850:	1c07      	adds	r7, r0, #0
  33f852:	6af0      	ldr	r0, [r6, #44]
  33f854:	2180      	movs	r1, #128
  33f856:	239c      	movs	r3, #156
  33f858:	005b      	lsls	r3, r3, #1
  33f85a:	0609      	lsls	r1, r1, #24
  33f85c:	1840      	adds	r0, r0, r1
  33f85e:	58e1      	ldr	r1, [r4, r3]
  33f860:	f73f ec94 	blx	27f18c <_stack+0x1ff18c>
  33f864:	1c01      	adds	r1, r0, #0
  33f866:	1c38      	adds	r0, r7, #0
  33f868:	f73f ebb8 	blx	27efdc <_stack+0x1fefdc>
  33f86c:	1c07      	adds	r7, r0, #0
  33f86e:	6b30      	ldr	r0, [r6, #48]
  33f870:	2280      	movs	r2, #128
  33f872:	239e      	movs	r3, #158
  33f874:	0612      	lsls	r2, r2, #24
  33f876:	005b      	lsls	r3, r3, #1
  33f878:	58e1      	ldr	r1, [r4, r3]
  33f87a:	1880      	adds	r0, r0, r2
  33f87c:	f73f ec86 	blx	27f18c <_stack+0x1ff18c>
  33f880:	1c01      	adds	r1, r0, #0
  33f882:	1c38      	adds	r0, r7, #0
  33f884:	f73f ebaa 	blx	27efdc <_stack+0x1fefdc>
  33f888:	497a      	ldr	r1, [pc, #488]	(33fa74 <_ZN10Helicopter12UpdatePhysicEf+0xbc0>)
  33f88a:	f73f ec80 	blx	27f18c <_stack+0x1ff18c>
  33f88e:	900b      	str	r0, [sp, #44]
  33f890:	9b0b      	ldr	r3, [sp, #44]
  33f892:	632b      	str	r3, [r5, #48]
  33f894:	2300      	movs	r3, #0
  33f896:	2634      	movs	r6, #52
  33f898:	4979      	ldr	r1, [pc, #484]	(33fa80 <_ZN10Helicopter12UpdatePhysicEf+0xbcc>)
  33f89a:	55ab      	strb	r3, [r5, r6]
  33f89c:	6a68      	ldr	r0, [r5, #36]
  33f89e:	f73f eb9e 	blx	27efdc <_stack+0x1fefdc>
  33f8a2:	1c01      	adds	r1, r0, #0
  33f8a4:	6968      	ldr	r0, [r5, #20]
  33f8a6:	f73f ea92 	blx	27edcc <_stack+0x1fedcc>
  33f8aa:	2800      	cmp	r0, #0
  33f8ac:	d001      	beq.n	33f8b2 <_ZN10Helicopter12UpdatePhysicEf+0x9fe>
  33f8ae:	2301      	movs	r3, #1
  33f8b0:	55ab      	strb	r3, [r5, r6]
  33f8b2:	6aab      	ldr	r3, [r5, #40]
  33f8b4:	2101      	movs	r1, #1
  33f8b6:	22d0      	movs	r2, #208
  33f8b8:	62eb      	str	r3, [r5, #44]
  33f8ba:	9803      	ldr	r0, [sp, #12]
  33f8bc:	2384      	movs	r3, #132
  33f8be:	4488      	add	r8, r1
  33f8c0:	3048      	adds	r0, #72
  33f8c2:	9003      	str	r0, [sp, #12]
  33f8c4:	58e3      	ldr	r3, [r4, r3]
  33f8c6:	9807      	ldr	r0, [sp, #28]
  33f8c8:	4491      	add	r9, r2
  33f8ca:	4298      	cmp	r0, r3
  33f8cc:	db00      	blt.n	33f8d0 <_ZN10Helicopter12UpdatePhysicEf+0xa1c>
  33f8ce:	e0e3      	b.n	33fa98 <_ZN10Helicopter12UpdatePhysicEf+0xbe4>
  33f8d0:	2388      	movs	r3, #136
  33f8d2:	58e5      	ldr	r5, [r4, r3]
  33f8d4:	2101      	movs	r1, #1
  33f8d6:	9a03      	ldr	r2, [sp, #12]
  33f8d8:	69a7      	ldr	r7, [r4, #24]
  33f8da:	4249      	negs	r1, r1
  33f8dc:	468a      	mov	sl, r1
  33f8de:	4643      	mov	r3, r8
  33f8e0:	44c2      	add	sl, r8
  33f8e2:	18ad      	adds	r5, r5, r2
  33f8e4:	9307      	str	r3, [sp, #28]
  33f8e6:	2f00      	cmp	r7, #0
  33f8e8:	d027      	beq.n	33f93a <_ZN10Helicopter12UpdatePhysicEf+0xa86>
  33f8ea:	6b3e      	ldr	r6, [r7, #48]
  33f8ec:	2080      	movs	r0, #128
  33f8ee:	0600      	lsls	r0, r0, #24
  33f8f0:	444e      	add	r6, r9
  33f8f2:	6ab1      	ldr	r1, [r6, #40]
  33f8f4:	1809      	adds	r1, r1, r0
  33f8f6:	9810      	ldr	r0, [sp, #64]
  33f8f8:	f73f ec48 	blx	27f18c <_stack+0x1ff18c>
  33f8fc:	6af1      	ldr	r1, [r6, #44]
  33f8fe:	2280      	movs	r2, #128
  33f900:	0612      	lsls	r2, r2, #24
  33f902:	1889      	adds	r1, r1, r2
  33f904:	4683      	mov	fp, r0
  33f906:	9811      	ldr	r0, [sp, #68]
  33f908:	f73f ec40 	blx	27f18c <_stack+0x1ff18c>
  33f90c:	1c01      	adds	r1, r0, #0
  33f90e:	4658      	mov	r0, fp
  33f910:	f73f eb64 	blx	27efdc <_stack+0x1fefdc>
  33f914:	6b31      	ldr	r1, [r6, #48]
  33f916:	2380      	movs	r3, #128
  33f918:	061b      	lsls	r3, r3, #24
  33f91a:	18c9      	adds	r1, r1, r3
  33f91c:	4683      	mov	fp, r0
  33f91e:	9812      	ldr	r0, [sp, #72]
  33f920:	f73f ec34 	blx	27f18c <_stack+0x1ff18c>
  33f924:	1c01      	adds	r1, r0, #0
  33f926:	4658      	mov	r0, fp
  33f928:	f73f eb58 	blx	27efdc <_stack+0x1fefdc>
  33f92c:	4951      	ldr	r1, [pc, #324]	(33fa74 <_ZN10Helicopter12UpdatePhysicEf+0xbc0>)
  33f92e:	f73f ec2e 	blx	27f18c <_stack+0x1ff18c>
  33f932:	9905      	ldr	r1, [sp, #20]
  33f934:	f73f ec2a 	blx	27f18c <_stack+0x1ff18c>
  33f938:	9009      	str	r0, [sp, #36]
  33f93a:	9909      	ldr	r1, [sp, #36]
  33f93c:	980e      	ldr	r0, [sp, #56]
  33f93e:	f73f eb4e 	blx	27efdc <_stack+0x1fefdc>
  33f942:	9004      	str	r0, [sp, #16]
  33f944:	6968      	ldr	r0, [r5, #20]
  33f946:	4651      	mov	r1, sl
  33f948:	4683      	mov	fp, r0
  33f94a:	2900      	cmp	r1, #0
  33f94c:	d000      	beq.n	33f950 <_ZN10Helicopter12UpdatePhysicEf+0xa9c>
  33f94e:	e6c0      	b.n	33f6d2 <_ZN10Helicopter12UpdatePhysicEf+0x81e>
  33f950:	1c2a      	adds	r2, r5, #0
  33f952:	320c      	adds	r2, #12
  33f954:	1c11      	adds	r1, r2, #0
  33f956:	1c38      	adds	r0, r7, #0
  33f958:	9206      	str	r2, [sp, #24]
  33f95a:	f765 ffb5 	bl	2a58c8 <_ZN16PhysicAttributes14GetWaterHeightERKN6glitch4core8vector3dIfEE>
  33f95e:	4943      	ldr	r1, [pc, #268]	(33fa6c <_ZN10Helicopter12UpdatePhysicEf+0xbb8>)
  33f960:	f73f eb3c 	blx	27efdc <_stack+0x1fefdc>
  33f964:	4682      	mov	sl, r0
  33f966:	4651      	mov	r1, sl
  33f968:	4658      	mov	r0, fp
  33f96a:	f73f e93a 	blx	27ebe0 <_stack+0x1febe0>
  33f96e:	2800      	cmp	r0, #0
  33f970:	d100      	bne.n	33f974 <_ZN10Helicopter12UpdatePhysicEf+0xac0>
  33f972:	e6c3      	b.n	33f6fc <_ZN10Helicopter12UpdatePhysicEf+0x848>
  33f974:	69a3      	ldr	r3, [r4, #24]
  33f976:	980a      	ldr	r0, [sp, #40]
  33f978:	990f      	ldr	r1, [sp, #60]
  33f97a:	6b1b      	ldr	r3, [r3, #48]
  33f97c:	881a      	ldrh	r2, [r3, #0]
  33f97e:	5843      	ldr	r3, [r0, r1]
  33f980:	681b      	ldr	r3, [r3, #0]
  33f982:	429a      	cmp	r2, r3
  33f984:	d100      	bne.n	33f988 <_ZN10Helicopter12UpdatePhysicEf+0xad4>
  33f986:	e08e      	b.n	33faa6 <_ZN10Helicopter12UpdatePhysicEf+0xbf2>
  33f988:	2388      	movs	r3, #136
  33f98a:	58e6      	ldr	r6, [r4, r3]
  33f98c:	9a03      	ldr	r2, [sp, #12]
  33f98e:	2300      	movs	r3, #0
  33f990:	18b6      	adds	r6, r6, r2
  33f992:	6b37      	ldr	r7, [r6, #48]
  33f994:	9308      	str	r3, [sp, #32]
  33f996:	e6b8      	b.n	33f70a <_ZN10Helicopter12UpdatePhysicEf+0x856>
  33f998:	4b3a      	ldr	r3, [pc, #232]	(33fa84 <_ZN10Helicopter12UpdatePhysicEf+0xbd0>)
  33f99a:	2687      	movs	r6, #135
  33f99c:	00f6      	lsls	r6, r6, #3
  33f99e:	59a7      	ldr	r7, [r4, r6]
  33f9a0:	58e5      	ldr	r5, [r4, r3]
  33f9a2:	1c38      	adds	r0, r7, #0
  33f9a4:	1c29      	adds	r1, r5, #0
  33f9a6:	f73e ef48 	blx	27e838 <_stack+0x1fe838>
  33f9aa:	2800      	cmp	r0, #0
  33f9ac:	d013      	beq.n	33f9d6 <_ZN10Helicopter12UpdatePhysicEf+0xb22>
  33f9ae:	51a5      	str	r5, [r4, r6]
  33f9b0:	f7ff fb27 	bl	33f002 <_ZN10Helicopter12UpdatePhysicEf+0x14e>
  33f9b4:	20fe      	movs	r0, #254
  33f9b6:	1c39      	adds	r1, r7, #0
  33f9b8:	0580      	lsls	r0, r0, #22
  33f9ba:	f73e ef74 	blx	27e8a4 <_stack+0x1fe8a4>
  33f9be:	4932      	ldr	r1, [pc, #200]	(33fa88 <_ZN10Helicopter12UpdatePhysicEf+0xbd4>)
  33f9c0:	f73f ebe4 	blx	27f18c <_stack+0x1ff18c>
  33f9c4:	4931      	ldr	r1, [pc, #196]	(33fa8c <_ZN10Helicopter12UpdatePhysicEf+0xbd8>)
  33f9c6:	f73f eb0a 	blx	27efdc <_stack+0x1fefdc>
  33f9ca:	e482      	b.n	33f2d2 <_ZN10Helicopter12UpdatePhysicEf+0x41e>
  33f9cc:	4d30      	ldr	r5, [pc, #192]	(33fa90 <_ZN10Helicopter12UpdatePhysicEf+0xbdc>)
  33f9ce:	e40d      	b.n	33f1ec <_ZN10Helicopter12UpdatePhysicEf+0x338>
  33f9d0:	1c37      	adds	r7, r6, #0
  33f9d2:	f7ff facd 	bl	33ef70 <_ZN10Helicopter12UpdatePhysicEf+0xbc>
  33f9d6:	1c3d      	adds	r5, r7, #0
  33f9d8:	f7ff fb13 	bl	33f002 <_ZN10Helicopter12UpdatePhysicEf+0x14e>
  33f9dc:	6b2f      	ldr	r7, [r5, #48]
  33f9de:	2100      	movs	r1, #0
  33f9e0:	1c38      	adds	r0, r7, #0
  33f9e2:	f73f e8fe 	blx	27ebe0 <_stack+0x1febe0>
  33f9e6:	2800      	cmp	r0, #0
  33f9e8:	d000      	beq.n	33f9ec <_ZN10Helicopter12UpdatePhysicEf+0xb38>
  33f9ea:	e712      	b.n	33f812 <_ZN10Helicopter12UpdatePhysicEf+0x95e>
  33f9ec:	1c38      	adds	r0, r7, #0
  33f9ee:	2100      	movs	r1, #0
  33f9f0:	f73e ef22 	blx	27e838 <_stack+0x1fe838>
  33f9f4:	2800      	cmp	r0, #0
  33f9f6:	d100      	bne.n	33f9fa <_ZN10Helicopter12UpdatePhysicEf+0xb46>
  33f9f8:	e715      	b.n	33f826 <_ZN10Helicopter12UpdatePhysicEf+0x972>
  33f9fa:	69a3      	ldr	r3, [r4, #24]
  33f9fc:	1c30      	adds	r0, r6, #0
  33f9fe:	6b1b      	ldr	r3, [r3, #48]
  33fa00:	444b      	add	r3, r9
  33fa02:	3394      	adds	r3, #148
  33fa04:	681f      	ldr	r7, [r3, #0]
  33fa06:	1c39      	adds	r1, r7, #0
  33fa08:	f73e efb8 	blx	27e97c <_stack+0x1fe97c>
  33fa0c:	2800      	cmp	r0, #0
  33fa0e:	d100      	bne.n	33fa12 <_ZN10Helicopter12UpdatePhysicEf+0xb5e>
  33fa10:	e07d      	b.n	33fb0e <_ZN10Helicopter12UpdatePhysicEf+0xc5a>
  33fa12:	616f      	str	r7, [r5, #20]
  33fa14:	2200      	movs	r2, #0
  33fa16:	632a      	str	r2, [r5, #48]
  33fa18:	696e      	ldr	r6, [r5, #20]
  33fa1a:	e704      	b.n	33f826 <_ZN10Helicopter12UpdatePhysicEf+0x972>
  33fa1c:	6822      	ldr	r2, [r4, #0]
  33fa1e:	239c      	movs	r3, #156
  33fa20:	1c20      	adds	r0, r4, #0
  33fa22:	58d3      	ldr	r3, [r2, r3]
  33fa24:	4798      	blx	r3
  33fa26:	1c03      	adds	r3, r0, #0
  33fa28:	6899      	ldr	r1, [r3, #8]
  33fa2a:	6940      	ldr	r0, [r0, #20]
  33fa2c:	f73e ef3a 	blx	27e8a4 <_stack+0x1fe8a4>
  33fa30:	4643      	mov	r3, r8
  33fa32:	1c02      	adds	r2, r0, #0
  33fa34:	9300      	str	r3, [sp, #0]
  33fa36:	1c30      	adds	r0, r6, #0
  33fa38:	2100      	movs	r1, #0
  33fa3a:	9b06      	ldr	r3, [sp, #24]
  33fa3c:	f76f f968 	bl	2aed10 <_ZN16PhysicAttributes13GetHeightFromEifRKN6glitch4core8vector3dIfEEi>
  33fa40:	e6b0      	b.n	33f7a4 <_ZN10Helicopter12UpdatePhysicEf+0x8f0>
  33fa42:	69a6      	ldr	r6, [r4, #24]
  33fa44:	980a      	ldr	r0, [sp, #40]
  33fa46:	990f      	ldr	r1, [sp, #60]
  33fa48:	6b33      	ldr	r3, [r6, #48]
  33fa4a:	881a      	ldrh	r2, [r3, #0]
  33fa4c:	5843      	ldr	r3, [r0, r1]
  33fa4e:	681b      	ldr	r3, [r3, #0]
  33fa50:	429a      	cmp	r2, r3
  33fa52:	d000      	beq.n	33fa56 <_ZN10Helicopter12UpdatePhysicEf+0xba2>
  33fa54:	e67e      	b.n	33f754 <_ZN10Helicopter12UpdatePhysicEf+0x8a0>
  33fa56:	e687      	b.n	33f768 <_ZN10Helicopter12UpdatePhysicEf+0x8b4>
  33fa58:	1c38      	adds	r0, r7, #0
  33fa5a:	490e      	ldr	r1, [pc, #56]	(33fa94 <_ZN10Helicopter12UpdatePhysicEf+0xbe0>)
  33fa5c:	f73f e8c0 	blx	27ebe0 <_stack+0x1febe0>
  33fa60:	2800      	cmp	r0, #0
  33fa62:	d000      	beq.n	33fa66 <_ZN10Helicopter12UpdatePhysicEf+0xbb2>
  33fa64:	e66e      	b.n	33f744 <_ZN10Helicopter12UpdatePhysicEf+0x890>
  33fa66:	4f0b      	ldr	r7, [pc, #44]	(33fa94 <_ZN10Helicopter12UpdatePhysicEf+0xbe0>)
  33fa68:	e66c      	b.n	33f744 <_ZN10Helicopter12UpdatePhysicEf+0x890>
  33fa6a:	46c0      	nop			(mov r8, r8)
  33fa6c:	42480000 	.word	0x42480000
  33fa70:	c47a0000 	.word	0xc47a0000
  33fa74:	42c80000 	.word	0x42c80000
  33fa78:	00005ffd 	.word	0x00005ffd
  33fa7c:	461c4000 	.word	0x461c4000
  33fa80:	40a00000 	.word	0x40a00000
  33fa84:	0000043c 	.word	0x0000043c
  33fa88:	3f19999a 	.word	0x3f19999a
  33fa8c:	3ecccccd 	.word	0x3ecccccd
  33fa90:	bf800000 	.word	0xbf800000
  33fa94:	447a0000 	.word	0x447a0000
  33fa98:	b039      	add	sp, #228
  33fa9a:	bc3c      	pop	{r2, r3, r4, r5}
  33fa9c:	4690      	mov	r8, r2
  33fa9e:	4699      	mov	r9, r3
  33faa0:	46a2      	mov	sl, r4
  33faa2:	46ab      	mov	fp, r5
  33faa4:	bdf0      	pop	{r4, r5, r6, r7, pc}
  33faa6:	9804      	ldr	r0, [sp, #16]
  33faa8:	2180      	movs	r1, #128
  33faaa:	0609      	lsls	r1, r1, #24
  33faac:	1846      	adds	r6, r0, r1
  33faae:	4651      	mov	r1, sl
  33fab0:	4658      	mov	r0, fp
  33fab2:	f73e eef8 	blx	27e8a4 <_stack+0x1fe8a4>
  33fab6:	1c01      	adds	r1, r0, #0
  33fab8:	1c30      	adds	r0, r6, #0
  33faba:	f73f eb68 	blx	27f18c <_stack+0x1ff18c>
  33fabe:	23b8      	movs	r3, #184
  33fac0:	58e1      	ldr	r1, [r4, r3]
  33fac2:	f73f eaf8 	blx	27f0b4 <_stack+0x1ff0b4>
  33fac6:	2288      	movs	r2, #136
  33fac8:	9008      	str	r0, [sp, #32]
  33faca:	58a6      	ldr	r6, [r4, r2]
  33facc:	9b03      	ldr	r3, [sp, #12]
  33face:	48eb      	ldr	r0, [pc, #940]	(33fe7c <_ZN10Helicopter12UpdatePhysicEf+0xfc8>)
  33fad0:	2100      	movs	r1, #0
  33fad2:	18f6      	adds	r6, r6, r3
  33fad4:	6b37      	ldr	r7, [r6, #48]
  33fad6:	4038      	ands	r0, r7
  33fad8:	f73e eeae 	blx	27e838 <_stack+0x1fe838>
  33fadc:	2800      	cmp	r0, #0
  33fade:	d100      	bne.n	33fae2 <_ZN10Helicopter12UpdatePhysicEf+0xc2e>
  33fae0:	e613      	b.n	33f70a <_ZN10Helicopter12UpdatePhysicEf+0x856>
  33fae2:	49e7      	ldr	r1, [pc, #924]	(33fe80 <_ZN10Helicopter12UpdatePhysicEf+0xfcc>)
  33fae4:	9805      	ldr	r0, [sp, #20]
  33fae6:	f73f eb52 	blx	27f18c <_stack+0x1ff18c>
  33faea:	2100      	movs	r1, #0
  33faec:	9013      	str	r0, [sp, #76]
  33faee:	1c38      	adds	r0, r7, #0
  33faf0:	f73e eea2 	blx	27e838 <_stack+0x1fe838>
  33faf4:	2800      	cmp	r0, #0
  33faf6:	d00d      	beq.n	33fb14 <_ZN10Helicopter12UpdatePhysicEf+0xc60>
  33faf8:	9913      	ldr	r1, [sp, #76]
  33fafa:	1c38      	adds	r0, r7, #0
  33fafc:	f73e eed2 	blx	27e8a4 <_stack+0x1fe8a4>
  33fb00:	6330      	str	r0, [r6, #48]
  33fb02:	2088      	movs	r0, #136
  33fb04:	5826      	ldr	r6, [r4, r0]
  33fb06:	9903      	ldr	r1, [sp, #12]
  33fb08:	1876      	adds	r6, r6, r1
  33fb0a:	6b37      	ldr	r7, [r6, #48]
  33fb0c:	e5fd      	b.n	33f70a <_ZN10Helicopter12UpdatePhysicEf+0x856>
  33fb0e:	49dd      	ldr	r1, [pc, #884]	(33fe84 <_ZN10Helicopter12UpdatePhysicEf+0xfd0>)
  33fb10:	6169      	str	r1, [r5, #20]
  33fb12:	e77f      	b.n	33fa14 <_ZN10Helicopter12UpdatePhysicEf+0xb60>
  33fb14:	1c38      	adds	r0, r7, #0
  33fb16:	9913      	ldr	r1, [sp, #76]
  33fb18:	f73f ea60 	blx	27efdc <_stack+0x1fefdc>
  33fb1c:	2288      	movs	r2, #136
  33fb1e:	6330      	str	r0, [r6, #48]
  33fb20:	58a6      	ldr	r6, [r4, r2]
  33fb22:	9b03      	ldr	r3, [sp, #12]
  33fb24:	18f6      	adds	r6, r6, r3
  33fb26:	6b37      	ldr	r7, [r6, #48]
  33fb28:	e5ef      	b.n	33f70a <_ZN10Helicopter12UpdatePhysicEf+0x856>
  33fb2a:	2392      	movs	r3, #146
  33fb2c:	005b      	lsls	r3, r3, #1
  33fb2e:	5ce3      	ldrb	r3, [r4, r3]
  33fb30:	2b00      	cmp	r3, #0
  33fb32:	d100      	bne.n	33fb36 <_ZN10Helicopter12UpdatePhysicEf+0xc82>
  33fb34:	e09c      	b.n	33fc70 <_ZN10Helicopter12UpdatePhysicEf+0xdbc>
  33fb36:	2394      	movs	r3, #148
  33fb38:	009b      	lsls	r3, r3, #2
  33fb3a:	58e3      	ldr	r3, [r4, r3]
  33fb3c:	649d      	str	r5, [r3, #72]
  33fb3e:	e583      	b.n	33f648 <_ZN10Helicopter12UpdatePhysicEf+0x794>
  33fb40:	49d1      	ldr	r1, [pc, #836]	(33fe88 <_ZN10Helicopter12UpdatePhysicEf+0xfd4>)
  33fb42:	1c28      	adds	r0, r5, #0
  33fb44:	f73f eb22 	blx	27f18c <_stack+0x1ff18c>
  33fb48:	49d0      	ldr	r1, [pc, #832]	(33fe8c <_ZN10Helicopter12UpdatePhysicEf+0xfd8>)
  33fb4a:	f73f eab4 	blx	27f0b4 <_stack+0x1ff0b4>
  33fb4e:	1c01      	adds	r1, r0, #0
  33fb50:	e4c5      	b.n	33f4de <_ZN10Helicopter12UpdatePhysicEf+0x62a>
  33fb52:	2600      	movs	r6, #0
  33fb54:	ad36      	add	r5, sp, #216
  33fb56:	9636      	str	r6, [sp, #216]
  33fb58:	606e      	str	r6, [r5, #4]
  33fb5a:	1c37      	adds	r7, r6, #0
  33fb5c:	e46f      	b.n	33f43e <_ZN10Helicopter12UpdatePhysicEf+0x58a>
  33fb5e:	6c33      	ldr	r3, [r6, #64]
  33fb60:	af1b      	add	r7, sp, #108
  33fb62:	1c38      	adds	r0, r7, #0
  33fb64:	931b      	str	r3, [sp, #108]
  33fb66:	6c73      	ldr	r3, [r6, #68]
  33fb68:	607b      	str	r3, [r7, #4]
  33fb6a:	f75d f9cb 	bl	29cf04 <_ZN6b2Vec29NormalizeEv>
  33fb6e:	991b      	ldr	r1, [sp, #108]
  33fb70:	9803      	ldr	r0, [sp, #12]
  33fb72:	f73f eb0c 	blx	27f18c <_stack+0x1ff18c>
  33fb76:	6879      	ldr	r1, [r7, #4]
  33fb78:	901b      	str	r0, [sp, #108]
  33fb7a:	9803      	ldr	r0, [sp, #12]
  33fb7c:	f73f eb06 	blx	27f18c <_stack+0x1ff18c>
  33fb80:	6078      	str	r0, [r7, #4]
  33fb82:	9a1b      	ldr	r2, [sp, #108]
  33fb84:	5963      	ldr	r3, [r4, r5]
  33fb86:	641a      	str	r2, [r3, #64]
  33fb88:	687a      	ldr	r2, [r7, #4]
  33fb8a:	645a      	str	r2, [r3, #68]
  33fb8c:	e52c      	b.n	33f5e8 <_ZN10Helicopter12UpdatePhysicEf+0x734>
  33fb8e:	1c38      	adds	r0, r7, #0
  33fb90:	49bf      	ldr	r1, [pc, #764]	(33fe90 <_ZN10Helicopter12UpdatePhysicEf+0xfdc>)
  33fb92:	f73f eafc 	blx	27f18c <_stack+0x1ff18c>
  33fb96:	49be      	ldr	r1, [pc, #760]	(33fe90 <_ZN10Helicopter12UpdatePhysicEf+0xfdc>)
  33fb98:	f73f ea8c 	blx	27f0b4 <_stack+0x1ff0b4>
  33fb9c:	21fe      	movs	r1, #254
  33fb9e:	0589      	lsls	r1, r1, #22
  33fba0:	f73f ea1c 	blx	27efdc <_stack+0x1fefdc>
  33fba4:	f7ff fb95 	bl	33f2d2 <_ZN10Helicopter12UpdatePhysicEf+0x41e>
  33fba8:	48ba      	ldr	r0, [pc, #744]	(33fe94 <_ZN10Helicopter12UpdatePhysicEf+0xfe0>)
  33fbaa:	e534      	b.n	33f616 <_ZN10Helicopter12UpdatePhysicEf+0x762>
  33fbac:	2600      	movs	r6, #0
  33fbae:	25bc      	movs	r5, #188
  33fbb0:	006d      	lsls	r5, r5, #1
  33fbb2:	5960      	ldr	r0, [r4, r5]
  33fbb4:	1c31      	adds	r1, r6, #0
  33fbb6:	f73f eaea 	blx	27f18c <_stack+0x1ff18c>
  33fbba:	5160      	str	r0, [r4, r5]
  33fbbc:	2587      	movs	r5, #135
  33fbbe:	00ed      	lsls	r5, r5, #3
  33fbc0:	5960      	ldr	r0, [r4, r5]
  33fbc2:	1c31      	adds	r1, r6, #0
  33fbc4:	f73f eae2 	blx	27f18c <_stack+0x1ff18c>
  33fbc8:	5160      	str	r0, [r4, r5]
  33fbca:	25c6      	movs	r5, #198
  33fbcc:	006d      	lsls	r5, r5, #1
  33fbce:	5960      	ldr	r0, [r4, r5]
  33fbd0:	1c31      	adds	r1, r6, #0
  33fbd2:	f73f eadc 	blx	27f18c <_stack+0x1ff18c>
  33fbd6:	5160      	str	r0, [r4, r5]
  33fbd8:	f7ff fa09 	bl	33efee <_ZN10Helicopter12UpdatePhysicEf+0x13a>
  33fbdc:	4bae      	ldr	r3, [pc, #696]	(33fe98 <_ZN10Helicopter12UpdatePhysicEf+0xfe4>)
  33fbde:	58e0      	ldr	r0, [r4, r3]
  33fbe0:	3310      	adds	r3, #16
  33fbe2:	58e1      	ldr	r1, [r4, r3]
  33fbe4:	f73f ea66 	blx	27f0b4 <_stack+0x1ff0b4>
  33fbe8:	1c06      	adds	r6, r0, #0
  33fbea:	e7e0      	b.n	33fbae <_ZN10Helicopter12UpdatePhysicEf+0xcfa>
  33fbec:	20fd      	movs	r0, #253
  33fbee:	0580      	lsls	r0, r0, #22
  33fbf0:	f7ff fb6f 	bl	33f2d2 <_ZN10Helicopter12UpdatePhysicEf+0x41e>
  33fbf4:	1c28      	adds	r0, r5, #0
  33fbf6:	f750 f93f 	bl	28fe78 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  33fbfa:	1c31      	adds	r1, r6, #0
  33fbfc:	981b      	ldr	r0, [sp, #108]
  33fbfe:	f73f eac6 	blx	27f18c <_stack+0x1ff18c>
  33fc02:	6869      	ldr	r1, [r5, #4]
  33fc04:	f73f e9ea 	blx	27efdc <_stack+0x1fefdc>
  33fc08:	1c31      	adds	r1, r6, #0
  33fc0a:	1c07      	adds	r7, r0, #0
  33fc0c:	68a8      	ldr	r0, [r5, #8]
  33fc0e:	f73f eabe 	blx	27f18c <_stack+0x1ff18c>
  33fc12:	1c01      	adds	r1, r0, #0
  33fc14:	1c38      	adds	r0, r7, #0
  33fc16:	f73f e9e2 	blx	27efdc <_stack+0x1fefdc>
  33fc1a:	499e      	ldr	r1, [pc, #632]	(33fe94 <_ZN10Helicopter12UpdatePhysicEf+0xfe0>)
  33fc1c:	1c06      	adds	r6, r0, #0
  33fc1e:	f73e efe0 	blx	27ebe0 <_stack+0x1febe0>
  33fc22:	2800      	cmp	r0, #0
  33fc24:	d100      	bne.n	33fc28 <_ZN10Helicopter12UpdatePhysicEf+0xd74>
  33fc26:	e10c      	b.n	33fe42 <_ZN10Helicopter12UpdatePhysicEf+0xf8e>
  33fc28:	4e9a      	ldr	r6, [pc, #616]	(33fe94 <_ZN10Helicopter12UpdatePhysicEf+0xfe0>)
  33fc2a:	1c30      	adds	r0, r6, #0
  33fc2c:	f73e ee52 	blx	27e8d4 <_stack+0x1fe8d4>
  33fc30:	4f9a      	ldr	r7, [pc, #616]	(33fe9c <_ZN10Helicopter12UpdatePhysicEf+0xfe8>)
  33fc32:	2100      	movs	r1, #0
  33fc34:	1c06      	adds	r6, r0, #0
  33fc36:	51e0      	str	r0, [r4, r7]
  33fc38:	6868      	ldr	r0, [r5, #4]
  33fc3a:	f73f eaa8 	blx	27f18c <_stack+0x1ff18c>
  33fc3e:	991b      	ldr	r1, [sp, #108]
  33fc40:	f73f e9cc 	blx	27efdc <_stack+0x1fefdc>
  33fc44:	2100      	movs	r1, #0
  33fc46:	4680      	mov	r8, r0
  33fc48:	68a8      	ldr	r0, [r5, #8]
  33fc4a:	f73f eaa0 	blx	27f18c <_stack+0x1ff18c>
  33fc4e:	1c01      	adds	r1, r0, #0
  33fc50:	4640      	mov	r0, r8
  33fc52:	f73f e9c4 	blx	27efdc <_stack+0x1fefdc>
  33fc56:	2100      	movs	r1, #0
  33fc58:	f73e efc2 	blx	27ebe0 <_stack+0x1febe0>
  33fc5c:	2800      	cmp	r0, #0
  33fc5e:	d101      	bne.n	33fc64 <_ZN10Helicopter12UpdatePhysicEf+0xdb0>
  33fc60:	f7ff f9ba 	bl	33efd8 <_ZN10Helicopter12UpdatePhysicEf+0x124>
  33fc64:	2180      	movs	r1, #128
  33fc66:	0609      	lsls	r1, r1, #24
  33fc68:	1876      	adds	r6, r6, r1
  33fc6a:	51e6      	str	r6, [r4, r7]
  33fc6c:	f7ff f9b4 	bl	33efd8 <_ZN10Helicopter12UpdatePhysicEf+0x124>
  33fc70:	6823      	ldr	r3, [r4, #0]
  33fc72:	af1b      	add	r7, sp, #108
  33fc74:	1c21      	adds	r1, r4, #0
  33fc76:	6e9b      	ldr	r3, [r3, #104]
  33fc78:	1c38      	adds	r0, r7, #0
  33fc7a:	4798      	blx	r3
  33fc7c:	60bd      	str	r5, [r7, #8]
  33fc7e:	1c38      	adds	r0, r7, #0
  33fc80:	f750 f8fa 	bl	28fe78 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  33fc84:	6823      	ldr	r3, [r4, #0]
  33fc86:	ae18      	add	r6, sp, #96
  33fc88:	1c21      	adds	r1, r4, #0
  33fc8a:	6e5b      	ldr	r3, [r3, #100]
  33fc8c:	1c30      	adds	r0, r6, #0
  33fc8e:	4798      	blx	r3
  33fc90:	60b5      	str	r5, [r6, #8]
  33fc92:	1c30      	adds	r0, r6, #0
  33fc94:	f750 f8f0 	bl	28fe78 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  33fc98:	980e      	ldr	r0, [sp, #56]
  33fc9a:	1c01      	adds	r1, r0, #0
  33fc9c:	f73f ea76 	blx	27f18c <_stack+0x1ff18c>
  33fca0:	4680      	mov	r8, r0
  33fca2:	9810      	ldr	r0, [sp, #64]
  33fca4:	1c01      	adds	r1, r0, #0
  33fca6:	f73f ea72 	blx	27f18c <_stack+0x1ff18c>
  33fcaa:	1c01      	adds	r1, r0, #0
  33fcac:	4640      	mov	r0, r8
  33fcae:	f73f e996 	blx	27efdc <_stack+0x1fefdc>
  33fcb2:	4680      	mov	r8, r0
  33fcb4:	980b      	ldr	r0, [sp, #44]
  33fcb6:	1c01      	adds	r1, r0, #0
  33fcb8:	f73f ea68 	blx	27f18c <_stack+0x1ff18c>
  33fcbc:	1c01      	adds	r1, r0, #0
  33fcbe:	4640      	mov	r0, r8
  33fcc0:	f73f e98c 	blx	27efdc <_stack+0x1fefdc>
  33fcc4:	1c29      	adds	r1, r5, #0
  33fcc6:	f73e edb8 	blx	27e838 <_stack+0x1fe838>
  33fcca:	2800      	cmp	r0, #0
  33fccc:	d007      	beq.n	33fcde <_ZN10Helicopter12UpdatePhysicEf+0xe2a>
  33fcce:	21fe      	movs	r1, #254
  33fcd0:	980b      	ldr	r0, [sp, #44]
  33fcd2:	0589      	lsls	r1, r1, #22
  33fcd4:	f73e ec54 	blx	27e580 <_stack+0x1fe580>
  33fcd8:	2800      	cmp	r0, #0
  33fcda:	d100      	bne.n	33fcde <_ZN10Helicopter12UpdatePhysicEf+0xe2a>
  33fcdc:	e0ec      	b.n	33feb8 <_ZN10Helicopter12UpdatePhysicEf+0x1004>
  33fcde:	2500      	movs	r5, #0
  33fce0:	9918      	ldr	r1, [sp, #96]
  33fce2:	980e      	ldr	r0, [sp, #56]
  33fce4:	f73f ea52 	blx	27f18c <_stack+0x1ff18c>
  33fce8:	6871      	ldr	r1, [r6, #4]
  33fcea:	1c07      	adds	r7, r0, #0
  33fcec:	9810      	ldr	r0, [sp, #64]
  33fcee:	f73f ea4e 	blx	27f18c <_stack+0x1ff18c>
  33fcf2:	1c01      	adds	r1, r0, #0
  33fcf4:	1c38      	adds	r0, r7, #0
  33fcf6:	f73f e972 	blx	27efdc <_stack+0x1fefdc>
  33fcfa:	68b1      	ldr	r1, [r6, #8]
  33fcfc:	1c07      	adds	r7, r0, #0
  33fcfe:	980b      	ldr	r0, [sp, #44]
  33fd00:	f73f ea44 	blx	27f18c <_stack+0x1ff18c>
  33fd04:	1c01      	adds	r1, r0, #0
  33fd06:	1c38      	adds	r0, r7, #0
  33fd08:	f73f e968 	blx	27efdc <_stack+0x1fefdc>
  33fd0c:	2100      	movs	r1, #0
  33fd0e:	f73e ef68 	blx	27ebe0 <_stack+0x1febe0>
  33fd12:	2800      	cmp	r0, #0
  33fd14:	d002      	beq.n	33fd1c <_ZN10Helicopter12UpdatePhysicEf+0xe68>
  33fd16:	2180      	movs	r1, #128
  33fd18:	0609      	lsls	r1, r1, #24
  33fd1a:	186d      	adds	r5, r5, r1
  33fd1c:	1c28      	adds	r0, r5, #0
  33fd1e:	4960      	ldr	r1, [pc, #384]	(33fea0 <_ZN10Helicopter12UpdatePhysicEf+0xfec>)
  33fd20:	f73e ef5e 	blx	27ebe0 <_stack+0x1febe0>
  33fd24:	2800      	cmp	r0, #0
  33fd26:	d006      	beq.n	33fd36 <_ZN10Helicopter12UpdatePhysicEf+0xe82>
  33fd28:	1c28      	adds	r0, r5, #0
  33fd2a:	495e      	ldr	r1, [pc, #376]	(33fea4 <_ZN10Helicopter12UpdatePhysicEf+0xff0>)
  33fd2c:	f73e ed84 	blx	27e838 <_stack+0x1fe838>
  33fd30:	2800      	cmp	r0, #0
  33fd32:	d000      	beq.n	33fd36 <_ZN10Helicopter12UpdatePhysicEf+0xe82>
  33fd34:	e09c      	b.n	33fe70 <_ZN10Helicopter12UpdatePhysicEf+0xfbc>
  33fd36:	1c28      	adds	r0, r5, #0
  33fd38:	2100      	movs	r1, #0
  33fd3a:	f73e ed7e 	blx	27e838 <_stack+0x1fe838>
  33fd3e:	2800      	cmp	r0, #0
  33fd40:	d100      	bne.n	33fd44 <_ZN10Helicopter12UpdatePhysicEf+0xe90>
  33fd42:	e089      	b.n	33fe58 <_ZN10Helicopter12UpdatePhysicEf+0xfa4>
  33fd44:	4956      	ldr	r1, [pc, #344]	(33fea0 <_ZN10Helicopter12UpdatePhysicEf+0xfec>)
  33fd46:	1c28      	adds	r0, r5, #0
  33fd48:	f73e edac 	blx	27e8a4 <_stack+0x1fe8a4>
  33fd4c:	4955      	ldr	r1, [pc, #340]	(33fea4 <_ZN10Helicopter12UpdatePhysicEf+0xff0>)
  33fd4e:	f73f e9b2 	blx	27f0b4 <_stack+0x1ff0b4>
  33fd52:	21fe      	movs	r1, #254
  33fd54:	0589      	lsls	r1, r1, #22
  33fd56:	f73f e942 	blx	27efdc <_stack+0x1fefdc>
  33fd5a:	2280      	movs	r2, #128
  33fd5c:	0612      	lsls	r2, r2, #24
  33fd5e:	1880      	adds	r0, r0, r2
  33fd60:	2394      	movs	r3, #148
  33fd62:	009b      	lsls	r3, r3, #2
  33fd64:	58e5      	ldr	r5, [r4, r3]
  33fd66:	2380      	movs	r3, #128
  33fd68:	061b      	lsls	r3, r3, #24
  33fd6a:	18c0      	adds	r0, r0, r3
  33fd6c:	2387      	movs	r3, #135
  33fd6e:	00db      	lsls	r3, r3, #3
  33fd70:	58e1      	ldr	r1, [r4, r3]
  33fd72:	f73f ea0c 	blx	27f18c <_stack+0x1ff18c>
  33fd76:	1c01      	adds	r1, r0, #0
  33fd78:	980c      	ldr	r0, [sp, #48]
  33fd7a:	f73f ea08 	blx	27f18c <_stack+0x1ff18c>
  33fd7e:	4944      	ldr	r1, [pc, #272]	(33fe90 <_ZN10Helicopter12UpdatePhysicEf+0xfdc>)
  33fd80:	f73f ea04 	blx	27f18c <_stack+0x1ff18c>
  33fd84:	4942      	ldr	r1, [pc, #264]	(33fe90 <_ZN10Helicopter12UpdatePhysicEf+0xfdc>)
  33fd86:	f73f e996 	blx	27f0b4 <_stack+0x1ff0b4>
  33fd8a:	6cae      	ldr	r6, [r5, #72]
  33fd8c:	1c02      	adds	r2, r0, #0
  33fd8e:	9805      	ldr	r0, [sp, #20]
  33fd90:	1c31      	adds	r1, r6, #0
  33fd92:	4b45      	ldr	r3, [pc, #276]	(33fea8 <_ZN10Helicopter12UpdatePhysicEf+0xff4>)
  33fd94:	9000      	str	r0, [sp, #0]
  33fd96:	1c20      	adds	r0, r4, #0
  33fd98:	f006 fe02 	bl	3469a0 <_ZNK7Vehicle19_accelerateVelocityEffff>
  33fd9c:	64a8      	str	r0, [r5, #72]
  33fd9e:	e453      	b.n	33f648 <_ZN10Helicopter12UpdatePhysicEf+0x794>
  33fda0:	6823      	ldr	r3, [r4, #0]
  33fda2:	ae1b      	add	r6, sp, #108
  33fda4:	1c30      	adds	r0, r6, #0
  33fda6:	6ddb      	ldr	r3, [r3, #92]
  33fda8:	1c21      	adds	r1, r4, #0
  33fdaa:	4798      	blx	r3
  33fdac:	1c31      	adds	r1, r6, #0
  33fdae:	69a0      	ldr	r0, [r4, #24]
  33fdb0:	f765 fd8a 	bl	2a58c8 <_ZN16PhysicAttributes14GetWaterHeightERKN6glitch4core8vector3dIfEE>
  33fdb4:	6823      	ldr	r3, [r4, #0]
  33fdb6:	af33      	add	r7, sp, #204
  33fdb8:	4680      	mov	r8, r0
  33fdba:	1c21      	adds	r1, r4, #0
  33fdbc:	1c38      	adds	r0, r7, #0
  33fdbe:	6ddb      	ldr	r3, [r3, #92]
  33fdc0:	4798      	blx	r3
  33fdc2:	4640      	mov	r0, r8
  33fdc4:	68b1      	ldr	r1, [r6, #8]
  33fdc6:	68bf      	ldr	r7, [r7, #8]
  33fdc8:	f73e ed36 	blx	27e838 <_stack+0x1fe838>
  33fdcc:	2800      	cmp	r0, #0
  33fdce:	d101      	bne.n	33fdd4 <_ZN10Helicopter12UpdatePhysicEf+0xf20>
  33fdd0:	f7ff f892 	bl	33eef8 <_ZN10Helicopter12UpdatePhysicEf+0x44>
  33fdd4:	1c38      	adds	r0, r7, #0
  33fdd6:	4641      	mov	r1, r8
  33fdd8:	f73e ed64 	blx	27e8a4 <_stack+0x1fe8a4>
  33fddc:	2701      	movs	r7, #1
  33fdde:	5567      	strb	r7, [r4, r5]
  33fde0:	4932      	ldr	r1, [pc, #200]	(33feac <_ZN10Helicopter12UpdatePhysicEf+0xff8>)
  33fde2:	1c06      	adds	r6, r0, #0
  33fde4:	f73e eefc 	blx	27ebe0 <_stack+0x1febe0>
  33fde8:	2800      	cmp	r0, #0
  33fdea:	d000      	beq.n	33fdee <_ZN10Helicopter12UpdatePhysicEf+0xf3a>
  33fdec:	e086      	b.n	33fefc <_ZN10Helicopter12UpdatePhysicEf+0x1048>
  33fdee:	2388      	movs	r3, #136
  33fdf0:	00db      	lsls	r3, r3, #3
  33fdf2:	58e2      	ldr	r2, [r4, r3]
  33fdf4:	3a01      	subs	r2, #1
  33fdf6:	2a01      	cmp	r2, #1
  33fdf8:	d800      	bhi.n	33fdfc <_ZN10Helicopter12UpdatePhysicEf+0xf48>
  33fdfa:	e09c      	b.n	33ff36 <_ZN10Helicopter12UpdatePhysicEf+0x1082>
  33fdfc:	22a0      	movs	r2, #160
  33fdfe:	0092      	lsls	r2, r2, #2
  33fe00:	58a2      	ldr	r2, [r4, r2]
  33fe02:	2a00      	cmp	r2, #0
  33fe04:	d100      	bne.n	33fe08 <_ZN10Helicopter12UpdatePhysicEf+0xf54>
  33fe06:	e096      	b.n	33ff36 <_ZN10Helicopter12UpdatePhysicEf+0x1082>
  33fe08:	4a29      	ldr	r2, [pc, #164]	(33feb0 <_ZN10Helicopter12UpdatePhysicEf+0xffc>)
  33fe0a:	5ca2      	ldrb	r2, [r4, r2]
  33fe0c:	2a00      	cmp	r2, #0
  33fe0e:	d000      	beq.n	33fe12 <_ZN10Helicopter12UpdatePhysicEf+0xf5e>
  33fe10:	e091      	b.n	33ff36 <_ZN10Helicopter12UpdatePhysicEf+0x1082>
  33fe12:	50e7      	str	r7, [r4, r3]
  33fe14:	9207      	str	r2, [sp, #28]
  33fe16:	1c30      	adds	r0, r6, #0
  33fe18:	4926      	ldr	r1, [pc, #152]	(33feb4 <_ZN10Helicopter12UpdatePhysicEf+0x1000>)
  33fe1a:	f73e eee2 	blx	27ebe0 <_stack+0x1febe0>
  33fe1e:	2800      	cmp	r0, #0
  33fe20:	d100      	bne.n	33fe24 <_ZN10Helicopter12UpdatePhysicEf+0xf70>
  33fe22:	e082      	b.n	33ff2a <_ZN10Helicopter12UpdatePhysicEf+0x1076>
  33fe24:	20fe      	movs	r0, #254
  33fe26:	0580      	lsls	r0, r0, #22
  33fe28:	9006      	str	r0, [sp, #24]
  33fe2a:	20fe      	movs	r0, #254
  33fe2c:	9906      	ldr	r1, [sp, #24]
  33fe2e:	0580      	lsls	r0, r0, #22
  33fe30:	f73e ed38 	blx	27e8a4 <_stack+0x1fe8a4>
  33fe34:	1c01      	adds	r1, r0, #0
  33fe36:	9803      	ldr	r0, [sp, #12]
  33fe38:	f73f e9a8 	blx	27f18c <_stack+0x1ff18c>
  33fe3c:	9003      	str	r0, [sp, #12]
  33fe3e:	f7ff f85f 	bl	33ef00 <_ZN10Helicopter12UpdatePhysicEf+0x4c>
  33fe42:	21fe      	movs	r1, #254
  33fe44:	1c30      	adds	r0, r6, #0
  33fe46:	0589      	lsls	r1, r1, #22
  33fe48:	f73e eeca 	blx	27ebe0 <_stack+0x1febe0>
  33fe4c:	2800      	cmp	r0, #0
  33fe4e:	d000      	beq.n	33fe52 <_ZN10Helicopter12UpdatePhysicEf+0xf9e>
  33fe50:	e6eb      	b.n	33fc2a <_ZN10Helicopter12UpdatePhysicEf+0xd76>
  33fe52:	26fe      	movs	r6, #254
  33fe54:	05b6      	lsls	r6, r6, #22
  33fe56:	e6e8      	b.n	33fc2a <_ZN10Helicopter12UpdatePhysicEf+0xd76>
  33fe58:	1c28      	adds	r0, r5, #0
  33fe5a:	4911      	ldr	r1, [pc, #68]	(33fea0 <_ZN10Helicopter12UpdatePhysicEf+0xfec>)
  33fe5c:	f73f e8be 	blx	27efdc <_stack+0x1fefdc>
  33fe60:	490f      	ldr	r1, [pc, #60]	(33fea0 <_ZN10Helicopter12UpdatePhysicEf+0xfec>)
  33fe62:	f73f e928 	blx	27f0b4 <_stack+0x1ff0b4>
  33fe66:	21fe      	movs	r1, #254
  33fe68:	0589      	lsls	r1, r1, #22
  33fe6a:	f73f e8b8 	blx	27efdc <_stack+0x1fefdc>
  33fe6e:	e777      	b.n	33fd60 <_ZN10Helicopter12UpdatePhysicEf+0xeac>
  33fe70:	1c28      	adds	r0, r5, #0
  33fe72:	490b      	ldr	r1, [pc, #44]	(33fea0 <_ZN10Helicopter12UpdatePhysicEf+0xfec>)
  33fe74:	f73f e91e 	blx	27f0b4 <_stack+0x1ff0b4>
  33fe78:	e772      	b.n	33fd60 <_ZN10Helicopter12UpdatePhysicEf+0xeac>
  33fe7a:	46c0      	nop			(mov r8, r8)
  33fe7c:	7fffffff 	.word	0x7fffffff
  33fe80:	44160000 	.word	0x44160000
  33fe84:	461c4000 	.word	0x461c4000
  33fe88:	420c0000 	.word	0x420c0000
  33fe8c:	42b40000 	.word	0x42b40000
  33fe90:	42c80000 	.word	0x42c80000
  33fe94:	bf800000 	.word	0xbf800000
  33fe98:	00000444 	.word	0x00000444
  33fe9c:	00000434 	.word	0x00000434
  33fea0:	3fc90fdb 	.word	0x3fc90fdb
  33fea4:	bfc90fdb 	.word	0xbfc90fdb
  33fea8:	40400000 	.word	0x40400000
  33feac:	c2160000 	.word	0xc2160000
  33feb0:	000003fb 	.word	0x000003fb
  33feb4:	c3160000 	.word	0xc3160000
  33feb8:	6839      	ldr	r1, [r7, #0]
  33feba:	980e      	ldr	r0, [sp, #56]
  33febc:	f73f e966 	blx	27f18c <_stack+0x1ff18c>
  33fec0:	6879      	ldr	r1, [r7, #4]
  33fec2:	1c05      	adds	r5, r0, #0
  33fec4:	9810      	ldr	r0, [sp, #64]
  33fec6:	f73f e962 	blx	27f18c <_stack+0x1ff18c>
  33feca:	1c01      	adds	r1, r0, #0
  33fecc:	1c28      	adds	r0, r5, #0
  33fece:	f73f e886 	blx	27efdc <_stack+0x1fefdc>
  33fed2:	68b9      	ldr	r1, [r7, #8]
  33fed4:	1c05      	adds	r5, r0, #0
  33fed6:	980b      	ldr	r0, [sp, #44]
  33fed8:	f73f e958 	blx	27f18c <_stack+0x1ff18c>
  33fedc:	1c01      	adds	r1, r0, #0
  33fede:	1c28      	adds	r0, r5, #0
  33fee0:	f73f e87c 	blx	27efdc <_stack+0x1fefdc>
  33fee4:	4915      	ldr	r1, [pc, #84]	(33ff3c <_ZN10Helicopter12UpdatePhysicEf+0x1088>)
  33fee6:	1c05      	adds	r5, r0, #0
  33fee8:	f73e ee7a 	blx	27ebe0 <_stack+0x1febe0>
  33feec:	2800      	cmp	r0, #0
  33feee:	d012      	beq.n	33ff16 <_ZN10Helicopter12UpdatePhysicEf+0x1062>
  33fef0:	4d12      	ldr	r5, [pc, #72]	(33ff3c <_ZN10Helicopter12UpdatePhysicEf+0x1088>)
  33fef2:	1c28      	adds	r0, r5, #0
  33fef4:	f73e ecee 	blx	27e8d4 <_stack+0x1fe8d4>
  33fef8:	1c05      	adds	r5, r0, #0
  33fefa:	e6f1      	b.n	33fce0 <_ZN10Helicopter12UpdatePhysicEf+0xe2c>
  33fefc:	2388      	movs	r3, #136
  33fefe:	00db      	lsls	r3, r3, #3
  33ff00:	58e2      	ldr	r2, [r4, r3]
  33ff02:	2001      	movs	r0, #1
  33ff04:	9007      	str	r0, [sp, #28]
  33ff06:	3a01      	subs	r2, #1
  33ff08:	2a01      	cmp	r2, #1
  33ff0a:	d884      	bhi.n	33fe16 <_ZN10Helicopter12UpdatePhysicEf+0xf62>
  33ff0c:	2203      	movs	r2, #3
  33ff0e:	2101      	movs	r1, #1
  33ff10:	50e2      	str	r2, [r4, r3]
  33ff12:	9107      	str	r1, [sp, #28]
  33ff14:	e77f      	b.n	33fe16 <_ZN10Helicopter12UpdatePhysicEf+0xf62>
  33ff16:	21fe      	movs	r1, #254
  33ff18:	1c28      	adds	r0, r5, #0
  33ff1a:	0589      	lsls	r1, r1, #22
  33ff1c:	f73e ee60 	blx	27ebe0 <_stack+0x1febe0>
  33ff20:	2800      	cmp	r0, #0
  33ff22:	d1e6      	bne.n	33fef2 <_ZN10Helicopter12UpdatePhysicEf+0x103e>
  33ff24:	25fe      	movs	r5, #254
  33ff26:	05ad      	lsls	r5, r5, #22
  33ff28:	e7e3      	b.n	33fef2 <_ZN10Helicopter12UpdatePhysicEf+0x103e>
  33ff2a:	1c30      	adds	r0, r6, #0
  33ff2c:	4904      	ldr	r1, [pc, #16]	(33ff40 <_ZN10Helicopter12UpdatePhysicEf+0x108c>)
  33ff2e:	f73f e8c2 	blx	27f0b4 <_stack+0x1ff0b4>
  33ff32:	9006      	str	r0, [sp, #24]
  33ff34:	e779      	b.n	33fe2a <_ZN10Helicopter12UpdatePhysicEf+0xf76>
  33ff36:	2300      	movs	r3, #0
  33ff38:	9307      	str	r3, [sp, #28]
  33ff3a:	e76c      	b.n	33fe16 <_ZN10Helicopter12UpdatePhysicEf+0xf62>
  33ff3c:	bf800000 	.word	0xbf800000
  33ff40:	c3160000 	.word	0xc3160000
