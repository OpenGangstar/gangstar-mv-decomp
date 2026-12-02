/* _ZN13CameraManager14updateFreeLookEi
 * CameraManager::updateFreeLook(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63696
 * Address: 0x00351049  Size: 0x29c
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:CameraManager
 * Source file candidate: CameraManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63696
 * Status: analysis listing
 */

00351048 <_ZN13CameraManager14updateFreeLookEi>:
  351048:	b5f0      	push	{r4, r5, r6, r7, lr}
  35104a:	465f      	mov	r7, fp
  35104c:	4656      	mov	r6, sl
  35104e:	464d      	mov	r5, r9
  351050:	4644      	mov	r4, r8
  351052:	b4f0      	push	{r4, r5, r6, r7}
  351054:	1c04      	adds	r4, r0, #0
  351056:	4d9c      	ldr	r5, [pc, #624]	(3512c8 <_ZN13CameraManager14updateFreeLookEi+0x280>)
  351058:	6880      	ldr	r0, [r0, #8]
  35105a:	6a23      	ldr	r3, [r4, #32]
  35105c:	447d      	add	r5, pc
  35105e:	b09b      	sub	sp, #108
  351060:	468a      	mov	sl, r1
  351062:	4298      	cmp	r0, r3
  351064:	d100      	bne.n	351068 <_ZN13CameraManager14updateFreeLookEi+0x20>
  351066:	e0e6      	b.n	351236 <_ZN13CameraManager14updateFreeLookEi+0x1ee>
  351068:	4b98      	ldr	r3, [pc, #608]	(3512cc <_ZN13CameraManager14updateFreeLookEi+0x284>)
  35106a:	58eb      	ldr	r3, [r5, r3]
  35106c:	681b      	ldr	r3, [r3, #0]
  35106e:	4698      	mov	r8, r3
  351070:	4641      	mov	r1, r8
  351072:	2390      	movs	r3, #144
  351074:	58ca      	ldr	r2, [r1, r3]
  351076:	235a      	movs	r3, #90
  351078:	5cd3      	ldrb	r3, [r2, r3]
  35107a:	2b00      	cmp	r3, #0
  35107c:	d104      	bne.n	351088 <_ZN13CameraManager14updateFreeLookEi+0x40>
  35107e:	2324      	movs	r3, #36
  351080:	5ce3      	ldrb	r3, [r4, r3]
  351082:	2b00      	cmp	r3, #0
  351084:	d100      	bne.n	351088 <_ZN13CameraManager14updateFreeLookEi+0x40>
  351086:	e0d6      	b.n	351236 <_ZN13CameraManager14updateFreeLookEi+0x1ee>
  351088:	466a      	mov	r2, sp
  35108a:	23fe      	movs	r3, #254
  35108c:	2600      	movs	r6, #0
  35108e:	325c      	adds	r2, #92
  351090:	059b      	lsls	r3, r3, #22
  351092:	6056      	str	r6, [r2, #4]
  351094:	6093      	str	r3, [r2, #8]
  351096:	9206      	str	r2, [sp, #24]
  351098:	9617      	str	r6, [sp, #92]
  35109a:	f7fe ff7f 	bl	34ff9c <_ZNK6Camera9getLookAtEv>
  35109e:	4681      	mov	r9, r0
  3510a0:	68a0      	ldr	r0, [r4, #8]
  3510a2:	f7fe ff79 	bl	34ff98 <_ZNK6Camera11getPositionEv>
  3510a6:	4683      	mov	fp, r0
  3510a8:	464b      	mov	r3, r9
  3510aa:	465a      	mov	r2, fp
  3510ac:	6851      	ldr	r1, [r2, #4]
  3510ae:	6858      	ldr	r0, [r3, #4]
  3510b0:	f72d ebf8 	blx	27e8a4 <_stack+0x1fe8a4>
  3510b4:	464b      	mov	r3, r9
  3510b6:	9004      	str	r0, [sp, #16]
  3510b8:	465a      	mov	r2, fp
  3510ba:	6891      	ldr	r1, [r2, #8]
  3510bc:	6898      	ldr	r0, [r3, #8]
  3510be:	f72d ebf2 	blx	27e8a4 <_stack+0x1fe8a4>
  3510c2:	465a      	mov	r2, fp
  3510c4:	464b      	mov	r3, r9
  3510c6:	9007      	str	r0, [sp, #28]
  3510c8:	6811      	ldr	r1, [r2, #0]
  3510ca:	6818      	ldr	r0, [r3, #0]
  3510cc:	f72d ebea 	blx	27e8a4 <_stack+0x1fe8a4>
  3510d0:	9b04      	ldr	r3, [sp, #16]
  3510d2:	9907      	ldr	r1, [sp, #28]
  3510d4:	af14      	add	r7, sp, #80
  3510d6:	9014      	str	r0, [sp, #80]
  3510d8:	607b      	str	r3, [r7, #4]
  3510da:	60b9      	str	r1, [r7, #8]
  3510dc:	2064      	movs	r0, #100
  3510de:	f730 faf3 	bl	2816c8 <_Znaj>
  3510e2:	4b7b      	ldr	r3, [pc, #492]	(3512d0 <_ZN13CameraManager14updateFreeLookEi+0x288>)
  3510e4:	4681      	mov	r9, r0
  3510e6:	9814      	ldr	r0, [sp, #80]
  3510e8:	18ed      	adds	r5, r5, r3
  3510ea:	f72d edf8 	blx	27ecdc <_stack+0x1fecdc>
  3510ee:	9004      	str	r0, [sp, #16]
  3510f0:	9105      	str	r1, [sp, #20]
  3510f2:	6878      	ldr	r0, [r7, #4]
  3510f4:	f72d edf2 	blx	27ecdc <_stack+0x1fecdc>
  3510f8:	9000      	str	r0, [sp, #0]
  3510fa:	9101      	str	r1, [sp, #4]
  3510fc:	68b8      	ldr	r0, [r7, #8]
  3510fe:	f72d edee 	blx	27ecdc <_stack+0x1fecdc>
  351102:	9a04      	ldr	r2, [sp, #16]
  351104:	9b05      	ldr	r3, [sp, #20]
  351106:	9002      	str	r0, [sp, #8]
  351108:	9103      	str	r1, [sp, #12]
  35110a:	1c29      	adds	r1, r5, #0
  35110c:	4648      	mov	r0, r9
  35110e:	f72d eee8 	blx	27eee0 <_stack+0x1feee0>
  351112:	4648      	mov	r0, r9
  351114:	f730 f986 	bl	281424 <_ZdlPv>
  351118:	60be      	str	r6, [r7, #8]
  35111a:	1c38      	adds	r0, r7, #0
  35111c:	f73e feac 	bl	28fe78 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  351120:	687a      	ldr	r2, [r7, #4]
  351122:	9d14      	ldr	r5, [sp, #80]
  351124:	496b      	ldr	r1, [pc, #428]	(3512d4 <_ZN13CameraManager14updateFreeLookEi+0x28c>)
  351126:	4691      	mov	r9, r2
  351128:	1c28      	adds	r0, r5, #0
  35112a:	f72e e830 	blx	27f18c <_stack+0x1ff18c>
  35112e:	4649      	mov	r1, r9
  351130:	f72d ebb8 	blx	27e8a4 <_stack+0x1fe8a4>
  351134:	1c31      	adds	r1, r6, #0
  351136:	f72d ef52 	blx	27efdc <_stack+0x1fefdc>
  35113a:	4966      	ldr	r1, [pc, #408]	(3512d4 <_ZN13CameraManager14updateFreeLookEi+0x28c>)
  35113c:	9014      	str	r0, [sp, #80]
  35113e:	4648      	mov	r0, r9
  351140:	f72e e824 	blx	27f18c <_stack+0x1ff18c>
  351144:	1c01      	adds	r1, r0, #0
  351146:	1c28      	adds	r0, r5, #0
  351148:	f72d ef48 	blx	27efdc <_stack+0x1fefdc>
  35114c:	1c31      	adds	r1, r6, #0
  35114e:	f72d ef46 	blx	27efdc <_stack+0x1fefdc>
  351152:	ad11      	add	r5, sp, #68
  351154:	6078      	str	r0, [r7, #4]
  351156:	1c38      	adds	r0, r7, #0
  351158:	f73e fe8e 	bl	28fe78 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  35115c:	606e      	str	r6, [r5, #4]
  35115e:	60ae      	str	r6, [r5, #8]
  351160:	9611      	str	r6, [sp, #68]
  351162:	68a6      	ldr	r6, [r4, #8]
  351164:	6871      	ldr	r1, [r6, #4]
  351166:	2900      	cmp	r1, #0
  351168:	d00b      	beq.n	351182 <_ZN13CameraManager14updateFreeLookEi+0x13a>
  35116a:	680b      	ldr	r3, [r1, #0]
  35116c:	ae0e      	add	r6, sp, #56
  35116e:	1c30      	adds	r0, r6, #0
  351170:	6ddb      	ldr	r3, [r3, #92]
  351172:	4798      	blx	r3
  351174:	9b0e      	ldr	r3, [sp, #56]
  351176:	9311      	str	r3, [sp, #68]
  351178:	6873      	ldr	r3, [r6, #4]
  35117a:	606b      	str	r3, [r5, #4]
  35117c:	68b3      	ldr	r3, [r6, #8]
  35117e:	60ab      	str	r3, [r5, #8]
  351180:	68a6      	ldr	r6, [r4, #8]
  351182:	6833      	ldr	r3, [r6, #0]
  351184:	4641      	mov	r1, r8
  351186:	69db      	ldr	r3, [r3, #28]
  351188:	9304      	str	r3, [sp, #16]
  35118a:	2390      	movs	r3, #144
  35118c:	58ca      	ldr	r2, [r1, r3]
  35118e:	235a      	movs	r3, #90
  351190:	5cd3      	ldrb	r3, [r2, r3]
  351192:	2b00      	cmp	r3, #0
  351194:	d103      	bne.n	35119e <_ZN13CameraManager14updateFreeLookEi+0x156>
  351196:	2324      	movs	r3, #36
  351198:	5ce3      	ldrb	r3, [r4, r3]
  35119a:	2b00      	cmp	r3, #0
  35119c:	d152      	bne.n	351244 <_ZN13CameraManager14updateFreeLookEi+0x1fc>
  35119e:	4650      	mov	r0, sl
  3511a0:	f72d edf6 	blx	27ed90 <_stack+0x1fed90>
  3511a4:	494c      	ldr	r1, [pc, #304]	(3512d8 <_ZN13CameraManager14updateFreeLookEi+0x290>)
  3511a6:	f72d eff2 	blx	27f18c <_stack+0x1ff18c>
  3511aa:	4683      	mov	fp, r0
  3511ac:	1c30      	adds	r0, r6, #0
  3511ae:	f7fe fef3 	bl	34ff98 <_ZNK6Camera11getPositionEv>
  3511b2:	9911      	ldr	r1, [sp, #68]
  3511b4:	4680      	mov	r8, r0
  3511b6:	6800      	ldr	r0, [r0, #0]
  3511b8:	f72d eb74 	blx	27e8a4 <_stack+0x1fe8a4>
  3511bc:	4643      	mov	r3, r8
  3511be:	4682      	mov	sl, r0
  3511c0:	6869      	ldr	r1, [r5, #4]
  3511c2:	6858      	ldr	r0, [r3, #4]
  3511c4:	f72d eb6e 	blx	27e8a4 <_stack+0x1fe8a4>
  3511c8:	4641      	mov	r1, r8
  3511ca:	4681      	mov	r9, r0
  3511cc:	6888      	ldr	r0, [r1, #8]
  3511ce:	68a9      	ldr	r1, [r5, #8]
  3511d0:	f72d eb68 	blx	27e8a4 <_stack+0x1fe8a4>
  3511d4:	4651      	mov	r1, sl
  3511d6:	4680      	mov	r8, r0
  3511d8:	4650      	mov	r0, sl
  3511da:	f72d efd8 	blx	27f18c <_stack+0x1ff18c>
  3511de:	4649      	mov	r1, r9
  3511e0:	4682      	mov	sl, r0
  3511e2:	4648      	mov	r0, r9
  3511e4:	f72d efd2 	blx	27f18c <_stack+0x1ff18c>
  3511e8:	1c01      	adds	r1, r0, #0
  3511ea:	4650      	mov	r0, sl
  3511ec:	f72d eef6 	blx	27efdc <_stack+0x1fefdc>
  3511f0:	4641      	mov	r1, r8
  3511f2:	4682      	mov	sl, r0
  3511f4:	4640      	mov	r0, r8
  3511f6:	f72d efca 	blx	27f18c <_stack+0x1ff18c>
  3511fa:	1c01      	adds	r1, r0, #0
  3511fc:	4650      	mov	r0, sl
  3511fe:	f72d eeee 	blx	27efdc <_stack+0x1fefdc>
  351202:	f72d ed6c 	blx	27ecdc <_stack+0x1fecdc>
  351206:	f72d ea94 	blx	27e730 <_stack+0x1fe730>
  35120a:	f72d eccc 	blx	27eba4 <_stack+0x1feba4>
  35120e:	9a06      	ldr	r2, [sp, #24]
  351210:	1c03      	adds	r3, r0, #0
  351212:	4659      	mov	r1, fp
  351214:	9200      	str	r2, [sp, #0]
  351216:	4a31      	ldr	r2, [pc, #196]	(3512dc <_ZN13CameraManager14updateFreeLookEi+0x294>)
  351218:	9701      	str	r7, [sp, #4]
  35121a:	1c30      	adds	r0, r6, #0
  35121c:	9202      	str	r2, [sp, #8]
  35121e:	4a30      	ldr	r2, [pc, #192]	(3512e0 <_ZN13CameraManager14updateFreeLookEi+0x298>)
  351220:	9203      	str	r2, [sp, #12]
  351222:	1c2a      	adds	r2, r5, #0
  351224:	9d04      	ldr	r5, [sp, #16]
  351226:	47a8      	blx	r5
  351228:	68a1      	ldr	r1, [r4, #8]
  35122a:	68e3      	ldr	r3, [r4, #12]
  35122c:	4299      	cmp	r1, r3
  35122e:	d00c      	beq.n	35124a <_ZN13CameraManager14updateFreeLookEi+0x202>
  351230:	2200      	movs	r2, #0
  351232:	2324      	movs	r3, #36
  351234:	54e2      	strb	r2, [r4, r3]
  351236:	b01b      	add	sp, #108
  351238:	bc3c      	pop	{r2, r3, r4, r5}
  35123a:	4690      	mov	r8, r2
  35123c:	4699      	mov	r9, r3
  35123e:	46a2      	mov	sl, r4
  351240:	46ab      	mov	fp, r5
  351242:	bdf0      	pop	{r4, r5, r6, r7, pc}
  351244:	2200      	movs	r2, #0
  351246:	4693      	mov	fp, r2
  351248:	e7b0      	b.n	3511ac <_ZN13CameraManager14updateFreeLookEi+0x164>
  35124a:	684d      	ldr	r5, [r1, #4]
  35124c:	2d00      	cmp	r5, #0
  35124e:	d0ef      	beq.n	351230 <_ZN13CameraManager14updateFreeLookEi+0x1e8>
  351250:	682a      	ldr	r2, [r5, #0]
  351252:	2394      	movs	r3, #148
  351254:	005b      	lsls	r3, r3, #1
  351256:	58d3      	ldr	r3, [r2, r3]
  351258:	ae0b      	add	r6, sp, #44
  35125a:	1c30      	adds	r0, r6, #0
  35125c:	469b      	mov	fp, r3
  35125e:	680b      	ldr	r3, [r1, #0]
  351260:	695b      	ldr	r3, [r3, #20]
  351262:	4798      	blx	r3
  351264:	68b7      	ldr	r7, [r6, #8]
  351266:	6871      	ldr	r1, [r6, #4]
  351268:	9a0b      	ldr	r2, [sp, #44]
  35126a:	2380      	movs	r3, #128
  35126c:	061b      	lsls	r3, r3, #24
  35126e:	4688      	mov	r8, r1
  351270:	1c38      	adds	r0, r7, #0
  351272:	2100      	movs	r1, #0
  351274:	469a      	mov	sl, r3
  351276:	4691      	mov	r9, r2
  351278:	f72d ef88 	blx	27f18c <_stack+0x1ff18c>
  35127c:	44c2      	add	sl, r8
  35127e:	1c01      	adds	r1, r0, #0
  351280:	4650      	mov	r0, sl
  351282:	f72d eeac 	blx	27efdc <_stack+0x1fefdc>
  351286:	2180      	movs	r1, #128
  351288:	0609      	lsls	r1, r1, #24
  35128a:	9008      	str	r0, [sp, #32]
  35128c:	1878      	adds	r0, r7, r1
  35128e:	2100      	movs	r1, #0
  351290:	f72d ef7c 	blx	27f18c <_stack+0x1ff18c>
  351294:	4649      	mov	r1, r9
  351296:	f72d eea2 	blx	27efdc <_stack+0x1fefdc>
  35129a:	2280      	movs	r2, #128
  35129c:	0612      	lsls	r2, r2, #24
  35129e:	ae08      	add	r6, sp, #32
  3512a0:	6070      	str	r0, [r6, #4]
  3512a2:	1c10      	adds	r0, r2, #0
  3512a4:	4448      	add	r0, r9
  3512a6:	2100      	movs	r1, #0
  3512a8:	f72d ef70 	blx	27f18c <_stack+0x1ff18c>
  3512ac:	2100      	movs	r1, #0
  3512ae:	1c07      	adds	r7, r0, #0
  3512b0:	4640      	mov	r0, r8
  3512b2:	f72d ef6c 	blx	27f18c <_stack+0x1ff18c>
  3512b6:	1c01      	adds	r1, r0, #0
  3512b8:	1c38      	adds	r0, r7, #0
  3512ba:	f72d ee90 	blx	27efdc <_stack+0x1fefdc>
  3512be:	1c31      	adds	r1, r6, #0
  3512c0:	60b0      	str	r0, [r6, #8]
  3512c2:	1c28      	adds	r0, r5, #0
  3512c4:	47d8      	blx	fp
  3512c6:	e7b3      	b.n	351230 <_ZN13CameraManager14updateFreeLookEi+0x1e8>
  3512c8:	00322b28 	.word	0x00322b28
  3512cc:	000034a4 	.word	0x000034a4
  3512d0:	fff4f024 	.word	0xfff4f024
  3512d4:	248d3132 	.word	0x248d3132
  3512d8:	3a83126f 	.word	0x3a83126f
  3512dc:	42a00000 	.word	0x42a00000
  3512e0:	42340000 	.word	0x42340000
