/* _ZN3Car10stepPhysicEv
 * Car::stepPhysic()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64117
 * Address: 0x0033aef5  Size: 0x64c
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Car
 * Source file candidate: Car.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64117
 * Status: analysis listing
 */

0033aef4 <_ZN3Car10stepPhysicEv>:
  33aef4:	b5f0      	push	{r4, r5, r6, r7, lr}
  33aef6:	465f      	mov	r7, fp
  33aef8:	4656      	mov	r6, sl
  33aefa:	464d      	mov	r5, r9
  33aefc:	4644      	mov	r4, r8
  33aefe:	b4f0      	push	{r4, r5, r6, r7}
  33af00:	49f9      	ldr	r1, [pc, #996]	(33b2e8 <_ZN3Car10stepPhysicEv+0x3f4>)
  33af02:	b0b5      	sub	sp, #212
  33af04:	2288      	movs	r2, #136
  33af06:	4479      	add	r1, pc
  33af08:	9103      	str	r1, [sp, #12]
  33af0a:	5887      	ldr	r7, [r0, r2]
  33af0c:	1c04      	adds	r4, r0, #0
  33af0e:	6900      	ldr	r0, [r0, #16]
  33af10:	2348      	movs	r3, #72
  33af12:	19db      	adds	r3, r3, r7
  33af14:	4698      	mov	r8, r3
  33af16:	6803      	ldr	r3, [r0, #0]
  33af18:	2190      	movs	r1, #144
  33af1a:	22d8      	movs	r2, #216
  33af1c:	19d2      	adds	r2, r2, r7
  33af1e:	19c9      	adds	r1, r1, r7
  33af20:	6b9b      	ldr	r3, [r3, #56]
  33af22:	4692      	mov	sl, r2
  33af24:	4689      	mov	r9, r1
  33af26:	4798      	blx	r3
  33af28:	2391      	movs	r3, #145
  33af2a:	009b      	lsls	r3, r3, #2
  33af2c:	268e      	movs	r6, #142
  33af2e:	1c05      	adds	r5, r0, #0
  33af30:	9301      	str	r3, [sp, #4]
  33af32:	00b6      	lsls	r6, r6, #2
  33af34:	6829      	ldr	r1, [r5, #0]
  33af36:	59a0      	ldr	r0, [r4, r6]
  33af38:	f744 e928 	blx	27f18c <_stack+0x1ff18c>
  33af3c:	218f      	movs	r1, #143
  33af3e:	008a      	lsls	r2, r1, #2
  33af40:	9000      	str	r0, [sp, #0]
  33af42:	6929      	ldr	r1, [r5, #16]
  33af44:	58a0      	ldr	r0, [r4, r2]
  33af46:	4693      	mov	fp, r2
  33af48:	f744 e920 	blx	27f18c <_stack+0x1ff18c>
  33af4c:	1c01      	adds	r1, r0, #0
  33af4e:	9800      	ldr	r0, [sp, #0]
  33af50:	f744 e844 	blx	27efdc <_stack+0x1fefdc>
  33af54:	2390      	movs	r3, #144
  33af56:	009b      	lsls	r3, r3, #2
  33af58:	9300      	str	r3, [sp, #0]
  33af5a:	9002      	str	r0, [sp, #8]
  33af5c:	6a29      	ldr	r1, [r5, #32]
  33af5e:	58e0      	ldr	r0, [r4, r3]
  33af60:	f744 e914 	blx	27f18c <_stack+0x1ff18c>
  33af64:	1c01      	adds	r1, r0, #0
  33af66:	9802      	ldr	r0, [sp, #8]
  33af68:	f744 e838 	blx	27efdc <_stack+0x1fefdc>
  33af6c:	9901      	ldr	r1, [sp, #4]
  33af6e:	2292      	movs	r2, #146
  33af70:	0092      	lsls	r2, r2, #2
  33af72:	9201      	str	r2, [sp, #4]
  33af74:	5060      	str	r0, [r4, r1]
  33af76:	6869      	ldr	r1, [r5, #4]
  33af78:	59a0      	ldr	r0, [r4, r6]
  33af7a:	f744 e908 	blx	27f18c <_stack+0x1ff18c>
  33af7e:	465b      	mov	r3, fp
  33af80:	9002      	str	r0, [sp, #8]
  33af82:	6969      	ldr	r1, [r5, #20]
  33af84:	58e0      	ldr	r0, [r4, r3]
  33af86:	f744 e902 	blx	27f18c <_stack+0x1ff18c>
  33af8a:	1c01      	adds	r1, r0, #0
  33af8c:	9802      	ldr	r0, [sp, #8]
  33af8e:	f744 e826 	blx	27efdc <_stack+0x1fefdc>
  33af92:	9900      	ldr	r1, [sp, #0]
  33af94:	9002      	str	r0, [sp, #8]
  33af96:	5860      	ldr	r0, [r4, r1]
  33af98:	6a69      	ldr	r1, [r5, #36]
  33af9a:	f744 e8f8 	blx	27f18c <_stack+0x1ff18c>
  33af9e:	1c01      	adds	r1, r0, #0
  33afa0:	9802      	ldr	r0, [sp, #8]
  33afa2:	f744 e81c 	blx	27efdc <_stack+0x1fefdc>
  33afa6:	9a01      	ldr	r2, [sp, #4]
  33afa8:	50a0      	str	r0, [r4, r2]
  33afaa:	68a9      	ldr	r1, [r5, #8]
  33afac:	59a0      	ldr	r0, [r4, r6]
  33afae:	f744 e8ee 	blx	27f18c <_stack+0x1ff18c>
  33afb2:	465b      	mov	r3, fp
  33afb4:	69a9      	ldr	r1, [r5, #24]
  33afb6:	1c06      	adds	r6, r0, #0
  33afb8:	58e0      	ldr	r0, [r4, r3]
  33afba:	f744 e8e8 	blx	27f18c <_stack+0x1ff18c>
  33afbe:	1c01      	adds	r1, r0, #0
  33afc0:	1c30      	adds	r0, r6, #0
  33afc2:	f744 e80c 	blx	27efdc <_stack+0x1fefdc>
  33afc6:	9900      	ldr	r1, [sp, #0]
  33afc8:	1c06      	adds	r6, r0, #0
  33afca:	5860      	ldr	r0, [r4, r1]
  33afcc:	6aa9      	ldr	r1, [r5, #40]
  33afce:	f744 e8de 	blx	27f18c <_stack+0x1ff18c>
  33afd2:	1c01      	adds	r1, r0, #0
  33afd4:	1c30      	adds	r0, r6, #0
  33afd6:	f744 e802 	blx	27efdc <_stack+0x1fefdc>
  33afda:	2393      	movs	r3, #147
  33afdc:	009b      	lsls	r3, r3, #2
  33afde:	50e0      	str	r0, [r4, r3]
  33afe0:	2394      	movs	r3, #148
  33afe2:	009b      	lsls	r3, r3, #2
  33afe4:	58e6      	ldr	r6, [r4, r3]
  33afe6:	1c05      	adds	r5, r0, #0
  33afe8:	49c0      	ldr	r1, [pc, #768]	(33b2ec <_ZN3Car10stepPhysicEv+0x3f8>)
  33afea:	68b0      	ldr	r0, [r6, #8]
  33afec:	f744 e8ce 	blx	27f18c <_stack+0x1ff18c>
  33aff0:	4642      	mov	r2, r8
  33aff2:	9000      	str	r0, [sp, #0]
  33aff4:	6951      	ldr	r1, [r2, #20]
  33aff6:	6978      	ldr	r0, [r7, #20]
  33aff8:	f743 eff0 	blx	27efdc <_stack+0x1fefdc>
  33affc:	464b      	mov	r3, r9
  33affe:	6959      	ldr	r1, [r3, #20]
  33b000:	f743 efec 	blx	27efdc <_stack+0x1fefdc>
  33b004:	4652      	mov	r2, sl
  33b006:	6951      	ldr	r1, [r2, #20]
  33b008:	f743 efe8 	blx	27efdc <_stack+0x1fefdc>
  33b00c:	2384      	movs	r3, #132
  33b00e:	4683      	mov	fp, r0
  33b010:	58e0      	ldr	r0, [r4, r3]
  33b012:	f743 eebe 	blx	27ed90 <_stack+0x1fed90>
  33b016:	1c01      	adds	r1, r0, #0
  33b018:	4658      	mov	r0, fp
  33b01a:	f744 e84c 	blx	27f0b4 <_stack+0x1ff0b4>
  33b01e:	1c29      	adds	r1, r5, #0
  33b020:	f743 ec40 	blx	27e8a4 <_stack+0x1fe8a4>
  33b024:	ab31      	add	r3, sp, #196
  33b026:	1c05      	adds	r5, r0, #0
  33b028:	49b0      	ldr	r1, [pc, #704]	(33b2ec <_ZN3Car10stepPhysicEv+0x3f8>)
  33b02a:	6870      	ldr	r0, [r6, #4]
  33b02c:	469b      	mov	fp, r3
  33b02e:	f744 e8ae 	blx	27f18c <_stack+0x1ff18c>
  33b032:	9a00      	ldr	r2, [sp, #0]
  33b034:	4659      	mov	r1, fp
  33b036:	4643      	mov	r3, r8
  33b038:	604a      	str	r2, [r1, #4]
  33b03a:	608d      	str	r5, [r1, #8]
  33b03c:	9031      	str	r0, [sp, #196]
  33b03e:	6939      	ldr	r1, [r7, #16]
  33b040:	6918      	ldr	r0, [r3, #16]
  33b042:	f743 efcc 	blx	27efdc <_stack+0x1fefdc>
  33b046:	21fc      	movs	r1, #252
  33b048:	0589      	lsls	r1, r1, #22
  33b04a:	f744 e8a0 	blx	27f18c <_stack+0x1ff18c>
  33b04e:	464a      	mov	r2, r9
  33b050:	4651      	mov	r1, sl
  33b052:	1c05      	adds	r5, r0, #0
  33b054:	6908      	ldr	r0, [r1, #16]
  33b056:	6911      	ldr	r1, [r2, #16]
  33b058:	f743 efc0 	blx	27efdc <_stack+0x1fefdc>
  33b05c:	21fc      	movs	r1, #252
  33b05e:	0589      	lsls	r1, r1, #22
  33b060:	f744 e894 	blx	27f18c <_stack+0x1ff18c>
  33b064:	1c01      	adds	r1, r0, #0
  33b066:	1c28      	adds	r0, r5, #0
  33b068:	f743 ec1c 	blx	27e8a4 <_stack+0x1fe8a4>
  33b06c:	4643      	mov	r3, r8
  33b06e:	9000      	str	r0, [sp, #0]
  33b070:	6958      	ldr	r0, [r3, #20]
  33b072:	6979      	ldr	r1, [r7, #20]
  33b074:	f743 efb2 	blx	27efdc <_stack+0x1fefdc>
  33b078:	21fc      	movs	r1, #252
  33b07a:	0589      	lsls	r1, r1, #22
  33b07c:	f744 e886 	blx	27f18c <_stack+0x1ff18c>
  33b080:	464a      	mov	r2, r9
  33b082:	4651      	mov	r1, sl
  33b084:	1c05      	adds	r5, r0, #0
  33b086:	6948      	ldr	r0, [r1, #20]
  33b088:	6951      	ldr	r1, [r2, #20]
  33b08a:	f743 efa8 	blx	27efdc <_stack+0x1fefdc>
  33b08e:	21fc      	movs	r1, #252
  33b090:	0589      	lsls	r1, r1, #22
  33b092:	f744 e87c 	blx	27f18c <_stack+0x1ff18c>
  33b096:	1c01      	adds	r1, r0, #0
  33b098:	1c28      	adds	r0, r5, #0
  33b09a:	f743 ec04 	blx	27e8a4 <_stack+0x1fe8a4>
  33b09e:	4643      	mov	r3, r8
  33b0a0:	9001      	str	r0, [sp, #4]
  33b0a2:	68d8      	ldr	r0, [r3, #12]
  33b0a4:	68f9      	ldr	r1, [r7, #12]
  33b0a6:	f743 ef9a 	blx	27efdc <_stack+0x1fefdc>
  33b0aa:	21fc      	movs	r1, #252
  33b0ac:	0589      	lsls	r1, r1, #22
  33b0ae:	f744 e86e 	blx	27f18c <_stack+0x1ff18c>
  33b0b2:	464a      	mov	r2, r9
  33b0b4:	4651      	mov	r1, sl
  33b0b6:	1c06      	adds	r6, r0, #0
  33b0b8:	68c8      	ldr	r0, [r1, #12]
  33b0ba:	68d1      	ldr	r1, [r2, #12]
  33b0bc:	f743 ef8e 	blx	27efdc <_stack+0x1fefdc>
  33b0c0:	21fc      	movs	r1, #252
  33b0c2:	0589      	lsls	r1, r1, #22
  33b0c4:	f744 e862 	blx	27f18c <_stack+0x1ff18c>
  33b0c8:	1c01      	adds	r1, r0, #0
  33b0ca:	1c30      	adds	r0, r6, #0
  33b0cc:	f743 ebea 	blx	27e8a4 <_stack+0x1fe8a4>
  33b0d0:	9b00      	ldr	r3, [sp, #0]
  33b0d2:	9901      	ldr	r1, [sp, #4]
  33b0d4:	ad2e      	add	r5, sp, #184
  33b0d6:	4642      	mov	r2, r8
  33b0d8:	606b      	str	r3, [r5, #4]
  33b0da:	4653      	mov	r3, sl
  33b0dc:	902e      	str	r0, [sp, #184]
  33b0de:	60a9      	str	r1, [r5, #8]
  33b0e0:	6910      	ldr	r0, [r2, #16]
  33b0e2:	6919      	ldr	r1, [r3, #16]
  33b0e4:	f743 ef7a 	blx	27efdc <_stack+0x1fefdc>
  33b0e8:	21fc      	movs	r1, #252
  33b0ea:	0589      	lsls	r1, r1, #22
  33b0ec:	f744 e84e 	blx	27f18c <_stack+0x1ff18c>
  33b0f0:	464a      	mov	r2, r9
  33b0f2:	6911      	ldr	r1, [r2, #16]
  33b0f4:	1c06      	adds	r6, r0, #0
  33b0f6:	6938      	ldr	r0, [r7, #16]
  33b0f8:	f743 ef70 	blx	27efdc <_stack+0x1fefdc>
  33b0fc:	21fc      	movs	r1, #252
  33b0fe:	0589      	lsls	r1, r1, #22
  33b100:	f744 e844 	blx	27f18c <_stack+0x1ff18c>
  33b104:	1c01      	adds	r1, r0, #0
  33b106:	1c30      	adds	r0, r6, #0
  33b108:	f743 ebcc 	blx	27e8a4 <_stack+0x1fe8a4>
  33b10c:	4652      	mov	r2, sl
  33b10e:	4643      	mov	r3, r8
  33b110:	9000      	str	r0, [sp, #0]
  33b112:	6951      	ldr	r1, [r2, #20]
  33b114:	6958      	ldr	r0, [r3, #20]
  33b116:	f743 ef62 	blx	27efdc <_stack+0x1fefdc>
  33b11a:	21fc      	movs	r1, #252
  33b11c:	0589      	lsls	r1, r1, #22
  33b11e:	f744 e836 	blx	27f18c <_stack+0x1ff18c>
  33b122:	464b      	mov	r3, r9
  33b124:	6959      	ldr	r1, [r3, #20]
  33b126:	1c06      	adds	r6, r0, #0
  33b128:	6978      	ldr	r0, [r7, #20]
  33b12a:	f743 ef58 	blx	27efdc <_stack+0x1fefdc>
  33b12e:	21fc      	movs	r1, #252
  33b130:	0589      	lsls	r1, r1, #22
  33b132:	f744 e82c 	blx	27f18c <_stack+0x1ff18c>
  33b136:	1c01      	adds	r1, r0, #0
  33b138:	1c30      	adds	r0, r6, #0
  33b13a:	f743 ebb4 	blx	27e8a4 <_stack+0x1fe8a4>
  33b13e:	4652      	mov	r2, sl
  33b140:	9001      	str	r0, [sp, #4]
  33b142:	4641      	mov	r1, r8
  33b144:	68c8      	ldr	r0, [r1, #12]
  33b146:	68d1      	ldr	r1, [r2, #12]
  33b148:	f743 ef48 	blx	27efdc <_stack+0x1fefdc>
  33b14c:	21fc      	movs	r1, #252
  33b14e:	0589      	lsls	r1, r1, #22
  33b150:	f744 e81c 	blx	27f18c <_stack+0x1ff18c>
  33b154:	464b      	mov	r3, r9
  33b156:	68d9      	ldr	r1, [r3, #12]
  33b158:	4680      	mov	r8, r0
  33b15a:	68f8      	ldr	r0, [r7, #12]
  33b15c:	f743 ef3e 	blx	27efdc <_stack+0x1fefdc>
  33b160:	21fc      	movs	r1, #252
  33b162:	0589      	lsls	r1, r1, #22
  33b164:	f744 e812 	blx	27f18c <_stack+0x1ff18c>
  33b168:	1c01      	adds	r1, r0, #0
  33b16a:	4640      	mov	r0, r8
  33b16c:	f743 eb9a 	blx	27e8a4 <_stack+0x1fe8a4>
  33b170:	902b      	str	r0, [sp, #172]
  33b172:	9900      	ldr	r1, [sp, #0]
  33b174:	9a01      	ldr	r2, [sp, #4]
  33b176:	ae2b      	add	r6, sp, #172
  33b178:	6071      	str	r1, [r6, #4]
  33b17a:	60b2      	str	r2, [r6, #8]
  33b17c:	1c28      	adds	r0, r5, #0
  33b17e:	f754 fe7b 	bl	28fe78 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  33b182:	1c30      	adds	r0, r6, #0
  33b184:	f754 fe78 	bl	28fe78 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  33b188:	68b3      	ldr	r3, [r6, #8]
  33b18a:	686a      	ldr	r2, [r5, #4]
  33b18c:	68a9      	ldr	r1, [r5, #8]
  33b18e:	4699      	mov	r9, r3
  33b190:	2380      	movs	r3, #128
  33b192:	061b      	lsls	r3, r3, #24
  33b194:	18d0      	adds	r0, r2, r3
  33b196:	468a      	mov	sl, r1
  33b198:	4649      	mov	r1, r9
  33b19a:	f743 eff8 	blx	27f18c <_stack+0x1ff18c>
  33b19e:	6871      	ldr	r1, [r6, #4]
  33b1a0:	4680      	mov	r8, r0
  33b1a2:	4650      	mov	r0, sl
  33b1a4:	f743 eff2 	blx	27f18c <_stack+0x1ff18c>
  33b1a8:	1c01      	adds	r1, r0, #0
  33b1aa:	4640      	mov	r0, r8
  33b1ac:	f743 ef16 	blx	27efdc <_stack+0x1fefdc>
  33b1b0:	2180      	movs	r1, #128
  33b1b2:	0609      	lsls	r1, r1, #24
  33b1b4:	9028      	str	r0, [sp, #160]
  33b1b6:	1c08      	adds	r0, r1, #0
  33b1b8:	4450      	add	r0, sl
  33b1ba:	992b      	ldr	r1, [sp, #172]
  33b1bc:	f743 efe6 	blx	27f18c <_stack+0x1ff18c>
  33b1c0:	992e      	ldr	r1, [sp, #184]
  33b1c2:	4680      	mov	r8, r0
  33b1c4:	4648      	mov	r0, r9
  33b1c6:	f743 efe2 	blx	27f18c <_stack+0x1ff18c>
  33b1ca:	1c01      	adds	r1, r0, #0
  33b1cc:	4640      	mov	r0, r8
  33b1ce:	f743 ef06 	blx	27efdc <_stack+0x1fefdc>
  33b1d2:	9a2e      	ldr	r2, [sp, #184]
  33b1d4:	2380      	movs	r3, #128
  33b1d6:	061b      	lsls	r3, r3, #24
  33b1d8:	af28      	add	r7, sp, #160
  33b1da:	18d1      	adds	r1, r2, r3
  33b1dc:	6078      	str	r0, [r7, #4]
  33b1de:	6870      	ldr	r0, [r6, #4]
  33b1e0:	f743 efd4 	blx	27f18c <_stack+0x1ff18c>
  33b1e4:	992b      	ldr	r1, [sp, #172]
  33b1e6:	4680      	mov	r8, r0
  33b1e8:	6868      	ldr	r0, [r5, #4]
  33b1ea:	f743 efd0 	blx	27f18c <_stack+0x1ff18c>
  33b1ee:	1c01      	adds	r1, r0, #0
  33b1f0:	4640      	mov	r0, r8
  33b1f2:	f743 eef4 	blx	27efdc <_stack+0x1fefdc>
  33b1f6:	60b8      	str	r0, [r7, #8]
  33b1f8:	1c38      	adds	r0, r7, #0
  33b1fa:	f754 fe3d 	bl	28fe78 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  33b1fe:	68ab      	ldr	r3, [r5, #8]
  33b200:	483b      	ldr	r0, [pc, #236]	(33b2f0 <_ZN3Car10stepPhysicEv+0x3fc>)
  33b202:	493c      	ldr	r1, [pc, #240]	(33b2f4 <_ZN3Car10stepPhysicEv+0x400>)
  33b204:	4018      	ands	r0, r3
  33b206:	f743 eb18 	blx	27e838 <_stack+0x1fe838>
  33b20a:	2800      	cmp	r0, #0
  33b20c:	d014      	beq.n	33b238 <_ZN3Car10stepPhysicEv+0x344>
  33b20e:	2288      	movs	r2, #136
  33b210:	58a1      	ldr	r1, [r4, r2]
  33b212:	2300      	movs	r3, #0
  33b214:	2234      	movs	r2, #52
  33b216:	548b      	strb	r3, [r1, r2]
  33b218:	2288      	movs	r2, #136
  33b21a:	58a1      	ldr	r1, [r4, r2]
  33b21c:	227c      	movs	r2, #124
  33b21e:	548b      	strb	r3, [r1, r2]
  33b220:	2188      	movs	r1, #136
  33b222:	5862      	ldr	r2, [r4, r1]
  33b224:	32c4      	adds	r2, #196
  33b226:	7013      	strb	r3, [r2, #0]
  33b228:	5862      	ldr	r2, [r4, r1]
  33b22a:	320d      	adds	r2, #13
  33b22c:	32ff      	adds	r2, #255
  33b22e:	7013      	strb	r3, [r2, #0]
  33b230:	4a31      	ldr	r2, [pc, #196]	(33b2f8 <_ZN3Car10stepPhysicEv+0x404>)
  33b232:	23ff      	movs	r3, #255
  33b234:	009b      	lsls	r3, r3, #2
  33b236:	50e2      	str	r2, [r4, r3]
  33b238:	9b2e      	ldr	r3, [sp, #184]
  33b23a:	af25      	add	r7, sp, #148
  33b23c:	aa22      	add	r2, sp, #136
  33b23e:	9325      	str	r3, [sp, #148]
  33b240:	686b      	ldr	r3, [r5, #4]
  33b242:	4690      	mov	r8, r2
  33b244:	1c38      	adds	r0, r7, #0
  33b246:	607b      	str	r3, [r7, #4]
  33b248:	9b2b      	ldr	r3, [sp, #172]
  33b24a:	9322      	str	r3, [sp, #136]
  33b24c:	6873      	ldr	r3, [r6, #4]
  33b24e:	6053      	str	r3, [r2, #4]
  33b250:	2300      	movs	r3, #0
  33b252:	60bb      	str	r3, [r7, #8]
  33b254:	6093      	str	r3, [r2, #8]
  33b256:	f754 fe0f 	bl	28fe78 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  33b25a:	4640      	mov	r0, r8
  33b25c:	f754 fe0c 	bl	28fe78 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  33b260:	992e      	ldr	r1, [sp, #184]
  33b262:	9825      	ldr	r0, [sp, #148]
  33b264:	f743 ef92 	blx	27f18c <_stack+0x1ff18c>
  33b268:	6869      	ldr	r1, [r5, #4]
  33b26a:	4682      	mov	sl, r0
  33b26c:	6878      	ldr	r0, [r7, #4]
  33b26e:	f743 ef8e 	blx	27f18c <_stack+0x1ff18c>
  33b272:	1c01      	adds	r1, r0, #0
  33b274:	4650      	mov	r0, sl
  33b276:	f743 eeb2 	blx	27efdc <_stack+0x1fefdc>
  33b27a:	68a9      	ldr	r1, [r5, #8]
  33b27c:	4682      	mov	sl, r0
  33b27e:	68b8      	ldr	r0, [r7, #8]
  33b280:	f743 ef84 	blx	27f18c <_stack+0x1ff18c>
  33b284:	1c01      	adds	r1, r0, #0
  33b286:	4650      	mov	r0, sl
  33b288:	f743 eea8 	blx	27efdc <_stack+0x1fefdc>
  33b28c:	491b      	ldr	r1, [pc, #108]	(33b2fc <_ZN3Car10stepPhysicEv+0x408>)
  33b28e:	1c07      	adds	r7, r0, #0
  33b290:	f743 eca6 	blx	27ebe0 <_stack+0x1febe0>
  33b294:	2800      	cmp	r0, #0
  33b296:	d100      	bne.n	33b29a <_ZN3Car10stepPhysicEv+0x3a6>
  33b298:	e0ee      	b.n	33b478 <_ZN3Car10stepPhysicEv+0x584>
  33b29a:	4f18      	ldr	r7, [pc, #96]	(33b2fc <_ZN3Car10stepPhysicEv+0x408>)
  33b29c:	1c38      	adds	r0, r7, #0
  33b29e:	f743 eb1a 	blx	27e8d4 <_stack+0x1fe8d4>
  33b2a2:	992b      	ldr	r1, [sp, #172]
  33b2a4:	9000      	str	r0, [sp, #0]
  33b2a6:	9822      	ldr	r0, [sp, #136]
  33b2a8:	f743 ef70 	blx	27f18c <_stack+0x1ff18c>
  33b2ac:	4643      	mov	r3, r8
  33b2ae:	1c07      	adds	r7, r0, #0
  33b2b0:	6871      	ldr	r1, [r6, #4]
  33b2b2:	6858      	ldr	r0, [r3, #4]
  33b2b4:	f743 ef6a 	blx	27f18c <_stack+0x1ff18c>
  33b2b8:	1c01      	adds	r1, r0, #0
  33b2ba:	1c38      	adds	r0, r7, #0
  33b2bc:	f743 ee8e 	blx	27efdc <_stack+0x1fefdc>
  33b2c0:	4641      	mov	r1, r8
  33b2c2:	1c07      	adds	r7, r0, #0
  33b2c4:	6888      	ldr	r0, [r1, #8]
  33b2c6:	68b1      	ldr	r1, [r6, #8]
  33b2c8:	f743 ef60 	blx	27f18c <_stack+0x1ff18c>
  33b2cc:	1c01      	adds	r1, r0, #0
  33b2ce:	1c38      	adds	r0, r7, #0
  33b2d0:	f743 ee84 	blx	27efdc <_stack+0x1fefdc>
  33b2d4:	4909      	ldr	r1, [pc, #36]	(33b2fc <_ZN3Car10stepPhysicEv+0x408>)
  33b2d6:	1c07      	adds	r7, r0, #0
  33b2d8:	f743 ec82 	blx	27ebe0 <_stack+0x1febe0>
  33b2dc:	2800      	cmp	r0, #0
  33b2de:	d100      	bne.n	33b2e2 <_ZN3Car10stepPhysicEv+0x3ee>
  33b2e0:	e0bf      	b.n	33b462 <_ZN3Car10stepPhysicEv+0x56e>
  33b2e2:	4f06      	ldr	r7, [pc, #24]	(33b2fc <_ZN3Car10stepPhysicEv+0x408>)
  33b2e4:	e00c      	b.n	33b300 <_ZN3Car10stepPhysicEv+0x40c>
  33b2e6:	46c0      	nop			(mov r8, r8)
  33b2e8:	00338c7e 	.word	0x00338c7e
  33b2ec:	42c80000 	.word	0x42c80000
  33b2f0:	7fffffff 	.word	0x7fffffff
  33b2f4:	3f733333 	.word	0x3f733333
  33b2f8:	447a0000 	.word	0x447a0000
  33b2fc:	bf800000 	.word	0xbf800000
  33b300:	1c38      	adds	r0, r7, #0
  33b302:	f743 eae8 	blx	27e8d4 <_stack+0x1fe8d4>
  33b306:	2100      	movs	r1, #0
  33b308:	4682      	mov	sl, r0
  33b30a:	982e      	ldr	r0, [sp, #184]
  33b30c:	f743 ef3e 	blx	27f18c <_stack+0x1ff18c>
  33b310:	2100      	movs	r1, #0
  33b312:	1c07      	adds	r7, r0, #0
  33b314:	6868      	ldr	r0, [r5, #4]
  33b316:	f743 ef3a 	blx	27f18c <_stack+0x1ff18c>
  33b31a:	1c01      	adds	r1, r0, #0
  33b31c:	1c38      	adds	r0, r7, #0
  33b31e:	f743 ee5e 	blx	27efdc <_stack+0x1fefdc>
  33b322:	68a9      	ldr	r1, [r5, #8]
  33b324:	f743 ee5a 	blx	27efdc <_stack+0x1fefdc>
  33b328:	2100      	movs	r1, #0
  33b32a:	f743 ec5a 	blx	27ebe0 <_stack+0x1febe0>
  33b32e:	2800      	cmp	r0, #0
  33b330:	d004      	beq.n	33b33c <_ZN3Car10stepPhysicEv+0x448>
  33b332:	9a00      	ldr	r2, [sp, #0]
  33b334:	2180      	movs	r1, #128
  33b336:	0609      	lsls	r1, r1, #24
  33b338:	1853      	adds	r3, r2, r1
  33b33a:	9300      	str	r3, [sp, #0]
  33b33c:	2100      	movs	r1, #0
  33b33e:	982b      	ldr	r0, [sp, #172]
  33b340:	f743 ef24 	blx	27f18c <_stack+0x1ff18c>
  33b344:	2100      	movs	r1, #0
  33b346:	1c05      	adds	r5, r0, #0
  33b348:	6870      	ldr	r0, [r6, #4]
  33b34a:	f743 ef20 	blx	27f18c <_stack+0x1ff18c>
  33b34e:	1c01      	adds	r1, r0, #0
  33b350:	1c28      	adds	r0, r5, #0
  33b352:	f743 ee44 	blx	27efdc <_stack+0x1fefdc>
  33b356:	68b1      	ldr	r1, [r6, #8]
  33b358:	f743 ee40 	blx	27efdc <_stack+0x1fefdc>
  33b35c:	2100      	movs	r1, #0
  33b35e:	f743 ec40 	blx	27ebe0 <_stack+0x1febe0>
  33b362:	2800      	cmp	r0, #0
  33b364:	d004      	beq.n	33b370 <_ZN3Car10stepPhysicEv+0x47c>
  33b366:	2280      	movs	r2, #128
  33b368:	0612      	lsls	r2, r2, #24
  33b36a:	1c13      	adds	r3, r2, #0
  33b36c:	4453      	add	r3, sl
  33b36e:	469a      	mov	sl, r3
  33b370:	26fe      	movs	r6, #254
  33b372:	2500      	movs	r5, #0
  33b374:	ab11      	add	r3, sp, #68
  33b376:	05b6      	lsls	r6, r6, #22
  33b378:	af15      	add	r7, sp, #84
  33b37a:	a90d      	add	r1, sp, #52
  33b37c:	60de      	str	r6, [r3, #12]
  33b37e:	605d      	str	r5, [r3, #4]
  33b380:	609d      	str	r5, [r3, #8]
  33b382:	60fe      	str	r6, [r7, #12]
  33b384:	60ce      	str	r6, [r1, #12]
  33b386:	607d      	str	r5, [r7, #4]
  33b388:	60bd      	str	r5, [r7, #8]
  33b38a:	604d      	str	r5, [r1, #4]
  33b38c:	608d      	str	r5, [r1, #8]
  33b38e:	6fa0      	ldr	r0, [r4, #120]
  33b390:	4689      	mov	r9, r1
  33b392:	4968      	ldr	r1, [pc, #416]	(33b534 <_ZN3Car10stepPhysicEv+0x640>)
  33b394:	4698      	mov	r8, r3
  33b396:	9515      	str	r5, [sp, #84]
  33b398:	9511      	str	r5, [sp, #68]
  33b39a:	950d      	str	r5, [sp, #52]
  33b39c:	f743 eef6 	blx	27f18c <_stack+0x1ff18c>
  33b3a0:	aa1f      	add	r2, sp, #124
  33b3a2:	1c01      	adds	r1, r0, #0
  33b3a4:	6096      	str	r6, [r2, #8]
  33b3a6:	6055      	str	r5, [r2, #4]
  33b3a8:	1c38      	adds	r0, r7, #0
  33b3aa:	951f      	str	r5, [sp, #124]
  33b3ac:	f769 fe6a 	bl	2a5084 <_ZN6glitch4core10quaternion13fromAngleAxisEfRKNS0_8vector3dIfEE>
  33b3b0:	aa1c      	add	r2, sp, #112
  33b3b2:	6055      	str	r5, [r2, #4]
  33b3b4:	6095      	str	r5, [r2, #8]
  33b3b6:	9900      	ldr	r1, [sp, #0]
  33b3b8:	4640      	mov	r0, r8
  33b3ba:	961c      	str	r6, [sp, #112]
  33b3bc:	f769 fe62 	bl	2a5084 <_ZN6glitch4core10quaternion13fromAngleAxisEfRKNS0_8vector3dIfEE>
  33b3c0:	2280      	movs	r2, #128
  33b3c2:	0612      	lsls	r2, r2, #24
  33b3c4:	1c11      	adds	r1, r2, #0
  33b3c6:	aa19      	add	r2, sp, #100
  33b3c8:	4451      	add	r1, sl
  33b3ca:	6056      	str	r6, [r2, #4]
  33b3cc:	6095      	str	r5, [r2, #8]
  33b3ce:	4648      	mov	r0, r9
  33b3d0:	9519      	str	r5, [sp, #100]
  33b3d2:	f769 fe57 	bl	2a5084 <_ZN6glitch4core10quaternion13fromAngleAxisEfRKNS0_8vector3dIfEE>
  33b3d6:	6923      	ldr	r3, [r4, #16]
  33b3d8:	4669      	mov	r1, sp
  33b3da:	3124      	adds	r1, #36
  33b3dc:	681a      	ldr	r2, [r3, #0]
  33b3de:	469a      	mov	sl, r3
  33b3e0:	239c      	movs	r3, #156
  33b3e2:	58d3      	ldr	r3, [r2, r3]
  33b3e4:	1c08      	adds	r0, r1, #0
  33b3e6:	ae05      	add	r6, sp, #20
  33b3e8:	9100      	str	r1, [sp, #0]
  33b3ea:	4642      	mov	r2, r8
  33b3ec:	1c39      	adds	r1, r7, #0
  33b3ee:	9301      	str	r3, [sp, #4]
  33b3f0:	f7d0 fd16 	bl	30be20 <_ZNK6glitch4core10quaternionmlERKS1_>
  33b3f4:	1c30      	adds	r0, r6, #0
  33b3f6:	9900      	ldr	r1, [sp, #0]
  33b3f8:	464a      	mov	r2, r9
  33b3fa:	f7d0 fd11 	bl	30be20 <_ZNK6glitch4core10quaternionmlERKS1_>
  33b3fe:	1c31      	adds	r1, r6, #0
  33b400:	4650      	mov	r0, sl
  33b402:	9a01      	ldr	r2, [sp, #4]
  33b404:	4790      	blx	r2
  33b406:	6920      	ldr	r0, [r4, #16]
  33b408:	23a4      	movs	r3, #164
  33b40a:	4659      	mov	r1, fp
  33b40c:	6802      	ldr	r2, [r0, #0]
  33b40e:	4f4a      	ldr	r7, [pc, #296]	(33b538 <_ZN3Car10stepPhysicEv+0x644>)
  33b410:	58d3      	ldr	r3, [r2, r3]
  33b412:	4798      	blx	r3
  33b414:	6920      	ldr	r0, [r4, #16]
  33b416:	23b8      	movs	r3, #184
  33b418:	2100      	movs	r1, #0
  33b41a:	6802      	ldr	r2, [r0, #0]
  33b41c:	58d3      	ldr	r3, [r2, r3]
  33b41e:	4798      	blx	r3
  33b420:	23a0      	movs	r3, #160
  33b422:	009b      	lsls	r3, r3, #2
  33b424:	58e1      	ldr	r1, [r4, r3]
  33b426:	9b03      	ldr	r3, [sp, #12]
  33b428:	59de      	ldr	r6, [r3, r7]
  33b42a:	6832      	ldr	r2, [r6, #0]
  33b42c:	1d13      	adds	r3, r2, #4
  33b42e:	1e50      	subs	r0, r2, #1
  33b430:	4182      	sbcs	r2, r0
  33b432:	4252      	negs	r2, r2
  33b434:	4013      	ands	r3, r2
  33b436:	428b      	cmp	r3, r1
  33b438:	d029      	beq.n	33b48e <_ZN3Car10stepPhysicEv+0x59a>
  33b43a:	9a31      	ldr	r2, [sp, #196]
  33b43c:	2384      	movs	r3, #132
  33b43e:	4659      	mov	r1, fp
  33b440:	009b      	lsls	r3, r3, #2
  33b442:	50e2      	str	r2, [r4, r3]
  33b444:	684a      	ldr	r2, [r1, #4]
  33b446:	2385      	movs	r3, #133
  33b448:	009b      	lsls	r3, r3, #2
  33b44a:	50e2      	str	r2, [r4, r3]
  33b44c:	688a      	ldr	r2, [r1, #8]
  33b44e:	2386      	movs	r3, #134
  33b450:	009b      	lsls	r3, r3, #2
  33b452:	b035      	add	sp, #212
  33b454:	50e2      	str	r2, [r4, r3]
  33b456:	bc3c      	pop	{r2, r3, r4, r5}
  33b458:	4690      	mov	r8, r2
  33b45a:	4699      	mov	r9, r3
  33b45c:	46a2      	mov	sl, r4
  33b45e:	46ab      	mov	fp, r5
  33b460:	bdf0      	pop	{r4, r5, r6, r7, pc}
  33b462:	21fe      	movs	r1, #254
  33b464:	1c38      	adds	r0, r7, #0
  33b466:	0589      	lsls	r1, r1, #22
  33b468:	f743 ebba 	blx	27ebe0 <_stack+0x1febe0>
  33b46c:	2800      	cmp	r0, #0
  33b46e:	d000      	beq.n	33b472 <_ZN3Car10stepPhysicEv+0x57e>
  33b470:	e746      	b.n	33b300 <_ZN3Car10stepPhysicEv+0x40c>
  33b472:	27fe      	movs	r7, #254
  33b474:	05bf      	lsls	r7, r7, #22
  33b476:	e743      	b.n	33b300 <_ZN3Car10stepPhysicEv+0x40c>
  33b478:	21fe      	movs	r1, #254
  33b47a:	1c38      	adds	r0, r7, #0
  33b47c:	0589      	lsls	r1, r1, #22
  33b47e:	f743 ebb0 	blx	27ebe0 <_stack+0x1febe0>
  33b482:	2800      	cmp	r0, #0
  33b484:	d000      	beq.n	33b488 <_ZN3Car10stepPhysicEv+0x594>
  33b486:	e709      	b.n	33b29c <_ZN3Car10stepPhysicEv+0x3a8>
  33b488:	27fe      	movs	r7, #254
  33b48a:	05bf      	lsls	r7, r7, #22
  33b48c:	e706      	b.n	33b29c <_ZN3Car10stepPhysicEv+0x3a8>
  33b48e:	2384      	movs	r3, #132
  33b490:	009b      	lsls	r3, r3, #2
  33b492:	58e1      	ldr	r1, [r4, r3]
  33b494:	9831      	ldr	r0, [sp, #196]
  33b496:	f743 ea06 	blx	27e8a4 <_stack+0x1fe8a4>
  33b49a:	2385      	movs	r3, #133
  33b49c:	009b      	lsls	r3, r3, #2
  33b49e:	4659      	mov	r1, fp
  33b4a0:	4680      	mov	r8, r0
  33b4a2:	6848      	ldr	r0, [r1, #4]
  33b4a4:	58e1      	ldr	r1, [r4, r3]
  33b4a6:	f743 e9fe 	blx	27e8a4 <_stack+0x1fe8a4>
  33b4aa:	2386      	movs	r3, #134
  33b4ac:	009b      	lsls	r3, r3, #2
  33b4ae:	465a      	mov	r2, fp
  33b4b0:	58e1      	ldr	r1, [r4, r3]
  33b4b2:	4682      	mov	sl, r0
  33b4b4:	6890      	ldr	r0, [r2, #8]
  33b4b6:	f743 e9f6 	blx	27e8a4 <_stack+0x1fe8a4>
  33b4ba:	4641      	mov	r1, r8
  33b4bc:	4681      	mov	r9, r0
  33b4be:	4640      	mov	r0, r8
  33b4c0:	f743 ee64 	blx	27f18c <_stack+0x1ff18c>
  33b4c4:	4651      	mov	r1, sl
  33b4c6:	4680      	mov	r8, r0
  33b4c8:	4650      	mov	r0, sl
  33b4ca:	f743 ee60 	blx	27f18c <_stack+0x1ff18c>
  33b4ce:	1c01      	adds	r1, r0, #0
  33b4d0:	4640      	mov	r0, r8
  33b4d2:	f743 ed84 	blx	27efdc <_stack+0x1fefdc>
  33b4d6:	4649      	mov	r1, r9
  33b4d8:	4680      	mov	r8, r0
  33b4da:	4648      	mov	r0, r9
  33b4dc:	f743 ee56 	blx	27f18c <_stack+0x1ff18c>
  33b4e0:	1c01      	adds	r1, r0, #0
  33b4e2:	4640      	mov	r0, r8
  33b4e4:	f743 ed7a 	blx	27efdc <_stack+0x1fefdc>
  33b4e8:	f743 ebf8 	blx	27ecdc <_stack+0x1fecdc>
  33b4ec:	f743 e920 	blx	27e730 <_stack+0x1fe730>
  33b4f0:	f743 eb58 	blx	27eba4 <_stack+0x1feba4>
  33b4f4:	4680      	mov	r8, r0
  33b4f6:	4641      	mov	r1, r8
  33b4f8:	6830      	ldr	r0, [r6, #0]
  33b4fa:	2201      	movs	r2, #1
  33b4fc:	f7ec fe4e 	bl	32819c <_ZN6Player20addDistanceTravelledEfi>
  33b500:	2399      	movs	r3, #153
  33b502:	009b      	lsls	r3, r3, #2
  33b504:	58e0      	ldr	r0, [r4, r3]
  33b506:	1c29      	adds	r1, r5, #0
  33b508:	f743 e996 	blx	27e838 <_stack+0x1fe838>
  33b50c:	2800      	cmp	r0, #0
  33b50e:	d10b      	bne.n	33b528 <_ZN3Car10stepPhysicEv+0x634>
  33b510:	4b0a      	ldr	r3, [pc, #40]	(33b53c <_ZN3Car10stepPhysicEv+0x648>)
  33b512:	5ce3      	ldrb	r3, [r4, r3]
  33b514:	2b00      	cmp	r3, #0
  33b516:	d100      	bne.n	33b51a <_ZN3Car10stepPhysicEv+0x626>
  33b518:	e78f      	b.n	33b43a <_ZN3Car10stepPhysicEv+0x546>
  33b51a:	9903      	ldr	r1, [sp, #12]
  33b51c:	59cb      	ldr	r3, [r1, r7]
  33b51e:	4641      	mov	r1, r8
  33b520:	6818      	ldr	r0, [r3, #0]
  33b522:	f7ec f8cb 	bl	3276bc <_ZN6Player22addCurrentJumpDistanceEf>
  33b526:	e788      	b.n	33b43a <_ZN3Car10stepPhysicEv+0x546>
  33b528:	6830      	ldr	r0, [r6, #0]
  33b52a:	4641      	mov	r1, r8
  33b52c:	f7ec f8b6 	bl	32769c <_ZN6Player23addCurrentDriftDistanceEf>
  33b530:	e7ee      	b.n	33b510 <_ZN3Car10stepPhysicEv+0x61c>
  33b532:	46c0      	nop			(mov r8, r8)
  33b534:	3c8efa35 	.word	0x3c8efa35
  33b538:	00002844 	.word	0x00002844
  33b53c:	0000021d 	.word	0x0000021d
