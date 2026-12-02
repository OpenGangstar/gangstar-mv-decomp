/* _ZN10SpawnPoint18UpdateSpawnCentersEj
 * SpawnPoint::UpdateSpawnCenters(unsigned int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69363
 * Address: 0x0032d075  Size: 0x3b8
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SpawnPoint
 * Source file candidate: SpawnPoint.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69363
 * Status: analysis listing
 */

0032d074 <_ZN10SpawnPoint18UpdateSpawnCentersEj>:
  32d074:	b5f0      	push	{r4, r5, r6, r7, lr}
  32d076:	465f      	mov	r7, fp
  32d078:	4656      	mov	r6, sl
  32d07a:	464d      	mov	r5, r9
  32d07c:	4644      	mov	r4, r8
  32d07e:	b4f0      	push	{r4, r5, r6, r7}
  32d080:	b099      	sub	sp, #100
  32d082:	9001      	str	r0, [sp, #4]
  32d084:	f023 fef2 	bl	350e6c <_ZN13CameraManager11getInstanceEv>
  32d088:	6806      	ldr	r6, [r0, #0]
  32d08a:	23a0      	movs	r3, #160
  32d08c:	4cd5      	ldr	r4, [pc, #852]	(32d3e4 <_ZN10SpawnPoint18UpdateSpawnCentersEj+0x370>)
  32d08e:	6832      	ldr	r2, [r6, #0]
  32d090:	1c30      	adds	r0, r6, #0
  32d092:	447c      	add	r4, pc
  32d094:	58d3      	ldr	r3, [r2, r3]
  32d096:	4798      	blx	r3
  32d098:	6832      	ldr	r2, [r6, #0]
  32d09a:	6841      	ldr	r1, [r0, #4]
  32d09c:	6805      	ldr	r5, [r0, #0]
  32d09e:	6880      	ldr	r0, [r0, #8]
  32d0a0:	2384      	movs	r3, #132
  32d0a2:	005b      	lsls	r3, r3, #1
  32d0a4:	58d3      	ldr	r3, [r2, r3]
  32d0a6:	4682      	mov	sl, r0
  32d0a8:	1c30      	adds	r0, r6, #0
  32d0aa:	4688      	mov	r8, r1
  32d0ac:	4798      	blx	r3
  32d0ae:	4641      	mov	r1, r8
  32d0b0:	1c06      	adds	r6, r0, #0
  32d0b2:	6840      	ldr	r0, [r0, #4]
  32d0b4:	f751 ebf6 	blx	27e8a4 <_stack+0x1fe8a4>
  32d0b8:	4651      	mov	r1, sl
  32d0ba:	1c07      	adds	r7, r0, #0
  32d0bc:	68b0      	ldr	r0, [r6, #8]
  32d0be:	f751 ebf2 	blx	27e8a4 <_stack+0x1fe8a4>
  32d0c2:	aa15      	add	r2, sp, #84
  32d0c4:	4683      	mov	fp, r0
  32d0c6:	1c29      	adds	r1, r5, #0
  32d0c8:	6830      	ldr	r0, [r6, #0]
  32d0ca:	4691      	mov	r9, r2
  32d0cc:	f751 ebea 	blx	27e8a4 <_stack+0x1fe8a4>
  32d0d0:	464b      	mov	r3, r9
  32d0d2:	4659      	mov	r1, fp
  32d0d4:	9015      	str	r0, [sp, #84]
  32d0d6:	605f      	str	r7, [r3, #4]
  32d0d8:	6099      	str	r1, [r3, #8]
  32d0da:	4648      	mov	r0, r9
  32d0dc:	f762 fecc 	bl	28fe78 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  32d0e0:	4bc1      	ldr	r3, [pc, #772]	(32d3e8 <_ZN10SpawnPoint18UpdateSpawnCentersEj+0x374>)
  32d0e2:	58e3      	ldr	r3, [r4, r3]
  32d0e4:	681a      	ldr	r2, [r3, #0]
  32d0e6:	2a00      	cmp	r2, #0
  32d0e8:	dd02      	ble.n	32d0f0 <_ZN10SpawnPoint18UpdateSpawnCentersEj+0x7c>
  32d0ea:	9901      	ldr	r1, [sp, #4]
  32d0ec:	1a52      	subs	r2, r2, r1
  32d0ee:	601a      	str	r2, [r3, #0]
  32d0f0:	4abe      	ldr	r2, [pc, #760]	(32d3ec <_ZN10SpawnPoint18UpdateSpawnCentersEj+0x378>)
  32d0f2:	58a3      	ldr	r3, [r4, r2]
  32d0f4:	920b      	str	r2, [sp, #44]
  32d0f6:	6818      	ldr	r0, [r3, #0]
  32d0f8:	6803      	ldr	r3, [r0, #0]
  32d0fa:	6c5b      	ldr	r3, [r3, #68]
  32d0fc:	4798      	blx	r3
  32d0fe:	2800      	cmp	r0, #0
  32d100:	d100      	bne.n	32d104 <_ZN10SpawnPoint18UpdateSpawnCentersEj+0x90>
  32d102:	e15c      	b.n	32d3be <_ZN10SpawnPoint18UpdateSpawnCentersEj+0x34a>
  32d104:	6802      	ldr	r2, [r0, #0]
  32d106:	238c      	movs	r3, #140
  32d108:	58d3      	ldr	r3, [r2, r3]
  32d10a:	4798      	blx	r3
  32d10c:	49b8      	ldr	r1, [pc, #736]	(32d3f0 <_ZN10SpawnPoint18UpdateSpawnCentersEj+0x37c>)
  32d10e:	f751 ec36 	blx	27e97c <_stack+0x1fe97c>
  32d112:	2800      	cmp	r0, #0
  32d114:	d000      	beq.n	32d118 <_ZN10SpawnPoint18UpdateSpawnCentersEj+0xa4>
  32d116:	e13c      	b.n	32d392 <_ZN10SpawnPoint18UpdateSpawnCentersEj+0x31e>
  32d118:	4649      	mov	r1, r9
  32d11a:	688a      	ldr	r2, [r1, #8]
  32d11c:	9e15      	ldr	r6, [sp, #84]
  32d11e:	684f      	ldr	r7, [r1, #4]
  32d120:	2300      	movs	r3, #0
  32d122:	4691      	mov	r9, r2
  32d124:	469b      	mov	fp, r3
  32d126:	9301      	str	r3, [sp, #4]
  32d128:	9302      	str	r3, [sp, #8]
  32d12a:	49b2      	ldr	r1, [pc, #712]	(32d3f4 <_ZN10SpawnPoint18UpdateSpawnCentersEj+0x380>)
  32d12c:	1c30      	adds	r0, r6, #0
  32d12e:	f752 e82e 	blx	27f18c <_stack+0x1ff18c>
  32d132:	1c01      	adds	r1, r0, #0
  32d134:	1c28      	adds	r0, r5, #0
  32d136:	f751 ef52 	blx	27efdc <_stack+0x1fefdc>
  32d13a:	4659      	mov	r1, fp
  32d13c:	f751 ef4e 	blx	27efdc <_stack+0x1fefdc>
  32d140:	49ad      	ldr	r1, [pc, #692]	(32d3f8 <_ZN10SpawnPoint18UpdateSpawnCentersEj+0x384>)
  32d142:	9003      	str	r0, [sp, #12]
  32d144:	5862      	ldr	r2, [r4, r1]
  32d146:	910c      	str	r1, [sp, #48]
  32d148:	49aa      	ldr	r1, [pc, #680]	(32d3f4 <_ZN10SpawnPoint18UpdateSpawnCentersEj+0x380>)
  32d14a:	6010      	str	r0, [r2, #0]
  32d14c:	1c38      	adds	r0, r7, #0
  32d14e:	9200      	str	r2, [sp, #0]
  32d150:	f752 e81c 	blx	27f18c <_stack+0x1ff18c>
  32d154:	1c01      	adds	r1, r0, #0
  32d156:	4640      	mov	r0, r8
  32d158:	f751 ef40 	blx	27efdc <_stack+0x1fefdc>
  32d15c:	1c01      	adds	r1, r0, #0
  32d15e:	9801      	ldr	r0, [sp, #4]
  32d160:	f751 ef3c 	blx	27efdc <_stack+0x1fefdc>
  32d164:	9b00      	ldr	r3, [sp, #0]
  32d166:	9004      	str	r0, [sp, #16]
  32d168:	49a2      	ldr	r1, [pc, #648]	(32d3f4 <_ZN10SpawnPoint18UpdateSpawnCentersEj+0x380>)
  32d16a:	6058      	str	r0, [r3, #4]
  32d16c:	4648      	mov	r0, r9
  32d16e:	f752 e80e 	blx	27f18c <_stack+0x1ff18c>
  32d172:	1c01      	adds	r1, r0, #0
  32d174:	4650      	mov	r0, sl
  32d176:	f751 ef32 	blx	27efdc <_stack+0x1fefdc>
  32d17a:	1c01      	adds	r1, r0, #0
  32d17c:	9802      	ldr	r0, [sp, #8]
  32d17e:	f751 ef2e 	blx	27efdc <_stack+0x1fefdc>
  32d182:	9900      	ldr	r1, [sp, #0]
  32d184:	9005      	str	r0, [sp, #20]
  32d186:	6088      	str	r0, [r1, #8]
  32d188:	499c      	ldr	r1, [pc, #624]	(32d3fc <_ZN10SpawnPoint18UpdateSpawnCentersEj+0x388>)
  32d18a:	1c30      	adds	r0, r6, #0
  32d18c:	f751 effe 	blx	27f18c <_stack+0x1ff18c>
  32d190:	1c01      	adds	r1, r0, #0
  32d192:	1c28      	adds	r0, r5, #0
  32d194:	f751 ef22 	blx	27efdc <_stack+0x1fefdc>
  32d198:	4659      	mov	r1, fp
  32d19a:	f751 ef20 	blx	27efdc <_stack+0x1fefdc>
  32d19e:	4a98      	ldr	r2, [pc, #608]	(32d400 <_ZN10SpawnPoint18UpdateSpawnCentersEj+0x38c>)
  32d1a0:	9006      	str	r0, [sp, #24]
  32d1a2:	4996      	ldr	r1, [pc, #600]	(32d3fc <_ZN10SpawnPoint18UpdateSpawnCentersEj+0x388>)
  32d1a4:	58a3      	ldr	r3, [r4, r2]
  32d1a6:	9209      	str	r2, [sp, #36]
  32d1a8:	6018      	str	r0, [r3, #0]
  32d1aa:	1c38      	adds	r0, r7, #0
  32d1ac:	9300      	str	r3, [sp, #0]
  32d1ae:	f751 efee 	blx	27f18c <_stack+0x1ff18c>
  32d1b2:	1c01      	adds	r1, r0, #0
  32d1b4:	4640      	mov	r0, r8
  32d1b6:	f751 ef12 	blx	27efdc <_stack+0x1fefdc>
  32d1ba:	1c01      	adds	r1, r0, #0
  32d1bc:	9801      	ldr	r0, [sp, #4]
  32d1be:	f751 ef0e 	blx	27efdc <_stack+0x1fefdc>
  32d1c2:	9900      	ldr	r1, [sp, #0]
  32d1c4:	9007      	str	r0, [sp, #28]
  32d1c6:	6048      	str	r0, [r1, #4]
  32d1c8:	498c      	ldr	r1, [pc, #560]	(32d3fc <_ZN10SpawnPoint18UpdateSpawnCentersEj+0x388>)
  32d1ca:	4648      	mov	r0, r9
  32d1cc:	f751 efde 	blx	27f18c <_stack+0x1ff18c>
  32d1d0:	1c01      	adds	r1, r0, #0
  32d1d2:	4650      	mov	r0, sl
  32d1d4:	f751 ef02 	blx	27efdc <_stack+0x1fefdc>
  32d1d8:	1c01      	adds	r1, r0, #0
  32d1da:	9802      	ldr	r0, [sp, #8]
  32d1dc:	f751 eefe 	blx	27efdc <_stack+0x1fefdc>
  32d1e0:	4b88      	ldr	r3, [pc, #544]	(32d404 <_ZN10SpawnPoint18UpdateSpawnCentersEj+0x390>)
  32d1e2:	9a00      	ldr	r2, [sp, #0]
  32d1e4:	9008      	str	r0, [sp, #32]
  32d1e6:	58e1      	ldr	r1, [r4, r3]
  32d1e8:	6090      	str	r0, [r2, #8]
  32d1ea:	1c30      	adds	r0, r6, #0
  32d1ec:	9100      	str	r1, [sp, #0]
  32d1ee:	4986      	ldr	r1, [pc, #536]	(32d408 <_ZN10SpawnPoint18UpdateSpawnCentersEj+0x394>)
  32d1f0:	930a      	str	r3, [sp, #40]
  32d1f2:	f751 efcc 	blx	27f18c <_stack+0x1ff18c>
  32d1f6:	1c01      	adds	r1, r0, #0
  32d1f8:	1c28      	adds	r0, r5, #0
  32d1fa:	f751 eef0 	blx	27efdc <_stack+0x1fefdc>
  32d1fe:	4659      	mov	r1, fp
  32d200:	f751 eeec 	blx	27efdc <_stack+0x1fefdc>
  32d204:	9a00      	ldr	r2, [sp, #0]
  32d206:	4980      	ldr	r1, [pc, #512]	(32d408 <_ZN10SpawnPoint18UpdateSpawnCentersEj+0x394>)
  32d208:	6010      	str	r0, [r2, #0]
  32d20a:	1c38      	adds	r0, r7, #0
  32d20c:	f751 efbe 	blx	27f18c <_stack+0x1ff18c>
  32d210:	1c01      	adds	r1, r0, #0
  32d212:	4640      	mov	r0, r8
  32d214:	f751 eee2 	blx	27efdc <_stack+0x1fefdc>
  32d218:	1c01      	adds	r1, r0, #0
  32d21a:	9801      	ldr	r0, [sp, #4]
  32d21c:	f751 eede 	blx	27efdc <_stack+0x1fefdc>
  32d220:	9b00      	ldr	r3, [sp, #0]
  32d222:	4979      	ldr	r1, [pc, #484]	(32d408 <_ZN10SpawnPoint18UpdateSpawnCentersEj+0x394>)
  32d224:	6058      	str	r0, [r3, #4]
  32d226:	4648      	mov	r0, r9
  32d228:	f751 efb0 	blx	27f18c <_stack+0x1ff18c>
  32d22c:	1c01      	adds	r1, r0, #0
  32d22e:	4650      	mov	r0, sl
  32d230:	f751 eed4 	blx	27efdc <_stack+0x1fefdc>
  32d234:	1c01      	adds	r1, r0, #0
  32d236:	9802      	ldr	r0, [sp, #8]
  32d238:	f751 eed0 	blx	27efdc <_stack+0x1fefdc>
  32d23c:	4a73      	ldr	r2, [pc, #460]	(32d40c <_ZN10SpawnPoint18UpdateSpawnCentersEj+0x398>)
  32d23e:	9900      	ldr	r1, [sp, #0]
  32d240:	58a3      	ldr	r3, [r4, r2]
  32d242:	6088      	str	r0, [r1, #8]
  32d244:	4972      	ldr	r1, [pc, #456]	(32d410 <_ZN10SpawnPoint18UpdateSpawnCentersEj+0x39c>)
  32d246:	1c30      	adds	r0, r6, #0
  32d248:	9300      	str	r3, [sp, #0]
  32d24a:	920d      	str	r2, [sp, #52]
  32d24c:	f751 ef9e 	blx	27f18c <_stack+0x1ff18c>
  32d250:	1c01      	adds	r1, r0, #0
  32d252:	1c28      	adds	r0, r5, #0
  32d254:	f751 eec2 	blx	27efdc <_stack+0x1fefdc>
  32d258:	4659      	mov	r1, fp
  32d25a:	f751 eec0 	blx	27efdc <_stack+0x1fefdc>
  32d25e:	9900      	ldr	r1, [sp, #0]
  32d260:	6008      	str	r0, [r1, #0]
  32d262:	496b      	ldr	r1, [pc, #428]	(32d410 <_ZN10SpawnPoint18UpdateSpawnCentersEj+0x39c>)
  32d264:	1c38      	adds	r0, r7, #0
  32d266:	f751 ef92 	blx	27f18c <_stack+0x1ff18c>
  32d26a:	1c01      	adds	r1, r0, #0
  32d26c:	4640      	mov	r0, r8
  32d26e:	f751 eeb6 	blx	27efdc <_stack+0x1fefdc>
  32d272:	1c01      	adds	r1, r0, #0
  32d274:	9801      	ldr	r0, [sp, #4]
  32d276:	f751 eeb2 	blx	27efdc <_stack+0x1fefdc>
  32d27a:	9a00      	ldr	r2, [sp, #0]
  32d27c:	4964      	ldr	r1, [pc, #400]	(32d410 <_ZN10SpawnPoint18UpdateSpawnCentersEj+0x39c>)
  32d27e:	6050      	str	r0, [r2, #4]
  32d280:	4648      	mov	r0, r9
  32d282:	f751 ef84 	blx	27f18c <_stack+0x1ff18c>
  32d286:	1c01      	adds	r1, r0, #0
  32d288:	4650      	mov	r0, sl
  32d28a:	f751 eea8 	blx	27efdc <_stack+0x1fefdc>
  32d28e:	1c01      	adds	r1, r0, #0
  32d290:	9802      	ldr	r0, [sp, #8]
  32d292:	f751 eea4 	blx	27efdc <_stack+0x1fefdc>
  32d296:	495f      	ldr	r1, [pc, #380]	(32d414 <_ZN10SpawnPoint18UpdateSpawnCentersEj+0x3a0>)
  32d298:	9b00      	ldr	r3, [sp, #0]
  32d29a:	5862      	ldr	r2, [r4, r1]
  32d29c:	6098      	str	r0, [r3, #8]
  32d29e:	9102      	str	r1, [sp, #8]
  32d2a0:	1c30      	adds	r0, r6, #0
  32d2a2:	495d      	ldr	r1, [pc, #372]	(32d418 <_ZN10SpawnPoint18UpdateSpawnCentersEj+0x3a4>)
  32d2a4:	4693      	mov	fp, r2
  32d2a6:	f751 ef72 	blx	27f18c <_stack+0x1ff18c>
  32d2aa:	1c01      	adds	r1, r0, #0
  32d2ac:	1c28      	adds	r0, r5, #0
  32d2ae:	f751 ee96 	blx	27efdc <_stack+0x1fefdc>
  32d2b2:	465b      	mov	r3, fp
  32d2b4:	6018      	str	r0, [r3, #0]
  32d2b6:	4958      	ldr	r1, [pc, #352]	(32d418 <_ZN10SpawnPoint18UpdateSpawnCentersEj+0x3a4>)
  32d2b8:	1c38      	adds	r0, r7, #0
  32d2ba:	f751 ef68 	blx	27f18c <_stack+0x1ff18c>
  32d2be:	1c01      	adds	r1, r0, #0
  32d2c0:	4640      	mov	r0, r8
  32d2c2:	f751 ee8c 	blx	27efdc <_stack+0x1fefdc>
  32d2c6:	4659      	mov	r1, fp
  32d2c8:	6048      	str	r0, [r1, #4]
  32d2ca:	4953      	ldr	r1, [pc, #332]	(32d418 <_ZN10SpawnPoint18UpdateSpawnCentersEj+0x3a4>)
  32d2cc:	4648      	mov	r0, r9
  32d2ce:	f751 ef5e 	blx	27f18c <_stack+0x1ff18c>
  32d2d2:	1c01      	adds	r1, r0, #0
  32d2d4:	4650      	mov	r0, sl
  32d2d6:	f751 ee82 	blx	27efdc <_stack+0x1fefdc>
  32d2da:	4b50      	ldr	r3, [pc, #320]	(32d41c <_ZN10SpawnPoint18UpdateSpawnCentersEj+0x3a8>)
  32d2dc:	465a      	mov	r2, fp
  32d2de:	6090      	str	r0, [r2, #8]
  32d2e0:	9301      	str	r3, [sp, #4]
  32d2e2:	58e1      	ldr	r1, [r4, r3]
  32d2e4:	1c30      	adds	r0, r6, #0
  32d2e6:	468b      	mov	fp, r1
  32d2e8:	494d      	ldr	r1, [pc, #308]	(32d420 <_ZN10SpawnPoint18UpdateSpawnCentersEj+0x3ac>)
  32d2ea:	f751 ef50 	blx	27f18c <_stack+0x1ff18c>
  32d2ee:	1c01      	adds	r1, r0, #0
  32d2f0:	1c28      	adds	r0, r5, #0
  32d2f2:	f751 ee74 	blx	27efdc <_stack+0x1fefdc>
  32d2f6:	465a      	mov	r2, fp
  32d2f8:	6010      	str	r0, [r2, #0]
  32d2fa:	4949      	ldr	r1, [pc, #292]	(32d420 <_ZN10SpawnPoint18UpdateSpawnCentersEj+0x3ac>)
  32d2fc:	1c38      	adds	r0, r7, #0
  32d2fe:	f751 ef46 	blx	27f18c <_stack+0x1ff18c>
  32d302:	1c01      	adds	r1, r0, #0
  32d304:	4640      	mov	r0, r8
  32d306:	f751 ee6a 	blx	27efdc <_stack+0x1fefdc>
  32d30a:	465b      	mov	r3, fp
  32d30c:	6058      	str	r0, [r3, #4]
  32d30e:	4944      	ldr	r1, [pc, #272]	(32d420 <_ZN10SpawnPoint18UpdateSpawnCentersEj+0x3ac>)
  32d310:	4648      	mov	r0, r9
  32d312:	f751 ef3c 	blx	27f18c <_stack+0x1ff18c>
  32d316:	1c01      	adds	r1, r0, #0
  32d318:	4650      	mov	r0, sl
  32d31a:	f751 ee60 	blx	27efdc <_stack+0x1fefdc>
  32d31e:	4b41      	ldr	r3, [pc, #260]	(32d424 <_ZN10SpawnPoint18UpdateSpawnCentersEj+0x3b0>)
  32d320:	9a03      	ldr	r2, [sp, #12]
  32d322:	4659      	mov	r1, fp
  32d324:	58e3      	ldr	r3, [r4, r3]
  32d326:	6088      	str	r0, [r1, #8]
  32d328:	9904      	ldr	r1, [sp, #16]
  32d32a:	601a      	str	r2, [r3, #0]
  32d32c:	9a05      	ldr	r2, [sp, #20]
  32d32e:	6059      	str	r1, [r3, #4]
  32d330:	9906      	ldr	r1, [sp, #24]
  32d332:	609a      	str	r2, [r3, #8]
  32d334:	4b3c      	ldr	r3, [pc, #240]	(32d428 <_ZN10SpawnPoint18UpdateSpawnCentersEj+0x3b4>)
  32d336:	9a07      	ldr	r2, [sp, #28]
  32d338:	58e3      	ldr	r3, [r4, r3]
  32d33a:	6019      	str	r1, [r3, #0]
  32d33c:	605a      	str	r2, [r3, #4]
  32d33e:	9908      	ldr	r1, [sp, #32]
  32d340:	9a0b      	ldr	r2, [sp, #44]
  32d342:	6099      	str	r1, [r3, #8]
  32d344:	58a3      	ldr	r3, [r4, r2]
  32d346:	681d      	ldr	r5, [r3, #0]
  32d348:	682b      	ldr	r3, [r5, #0]
  32d34a:	1c28      	adds	r0, r5, #0
  32d34c:	6c5b      	ldr	r3, [r3, #68]
  32d34e:	4798      	blx	r3
  32d350:	1e01      	subs	r1, r0, #0
  32d352:	d03e      	beq.n	32d3d2 <_ZN10SpawnPoint18UpdateSpawnCentersEj+0x35e>
  32d354:	680b      	ldr	r3, [r1, #0]
  32d356:	ad12      	add	r5, sp, #72
  32d358:	1c28      	adds	r0, r5, #0
  32d35a:	6ddb      	ldr	r3, [r3, #92]
  32d35c:	4798      	blx	r3
  32d35e:	68ab      	ldr	r3, [r5, #8]
  32d360:	990c      	ldr	r1, [sp, #48]
  32d362:	5862      	ldr	r2, [r4, r1]
  32d364:	9909      	ldr	r1, [sp, #36]
  32d366:	6093      	str	r3, [r2, #8]
  32d368:	5862      	ldr	r2, [r4, r1]
  32d36a:	990a      	ldr	r1, [sp, #40]
  32d36c:	6093      	str	r3, [r2, #8]
  32d36e:	5862      	ldr	r2, [r4, r1]
  32d370:	990d      	ldr	r1, [sp, #52]
  32d372:	6093      	str	r3, [r2, #8]
  32d374:	5862      	ldr	r2, [r4, r1]
  32d376:	9902      	ldr	r1, [sp, #8]
  32d378:	6093      	str	r3, [r2, #8]
  32d37a:	5862      	ldr	r2, [r4, r1]
  32d37c:	9901      	ldr	r1, [sp, #4]
  32d37e:	b019      	add	sp, #100
  32d380:	6093      	str	r3, [r2, #8]
  32d382:	5862      	ldr	r2, [r4, r1]
  32d384:	6093      	str	r3, [r2, #8]
  32d386:	bc3c      	pop	{r2, r3, r4, r5}
  32d388:	4690      	mov	r8, r2
  32d38a:	4699      	mov	r9, r3
  32d38c:	46a2      	mov	sl, r4
  32d38e:	46ab      	mov	fp, r5
  32d390:	bdf0      	pop	{r4, r5, r6, r7, pc}
  32d392:	9e15      	ldr	r6, [sp, #84]
  32d394:	4920      	ldr	r1, [pc, #128]	(32d418 <_ZN10SpawnPoint18UpdateSpawnCentersEj+0x3a4>)
  32d396:	1c30      	adds	r0, r6, #0
  32d398:	f751 eef8 	blx	27f18c <_stack+0x1ff18c>
  32d39c:	464a      	mov	r2, r9
  32d39e:	6857      	ldr	r7, [r2, #4]
  32d3a0:	491d      	ldr	r1, [pc, #116]	(32d418 <_ZN10SpawnPoint18UpdateSpawnCentersEj+0x3a4>)
  32d3a2:	4683      	mov	fp, r0
  32d3a4:	1c38      	adds	r0, r7, #0
  32d3a6:	f751 eef2 	blx	27f18c <_stack+0x1ff18c>
  32d3aa:	464b      	mov	r3, r9
  32d3ac:	689b      	ldr	r3, [r3, #8]
  32d3ae:	9001      	str	r0, [sp, #4]
  32d3b0:	4919      	ldr	r1, [pc, #100]	(32d418 <_ZN10SpawnPoint18UpdateSpawnCentersEj+0x3a4>)
  32d3b2:	1c18      	adds	r0, r3, #0
  32d3b4:	4699      	mov	r9, r3
  32d3b6:	f751 eeea 	blx	27f18c <_stack+0x1ff18c>
  32d3ba:	9002      	str	r0, [sp, #8]
  32d3bc:	e6b5      	b.n	32d12a <_ZN10SpawnPoint18UpdateSpawnCentersEj+0xb6>
  32d3be:	464b      	mov	r3, r9
  32d3c0:	6899      	ldr	r1, [r3, #8]
  32d3c2:	2200      	movs	r2, #0
  32d3c4:	9e15      	ldr	r6, [sp, #84]
  32d3c6:	685f      	ldr	r7, [r3, #4]
  32d3c8:	4689      	mov	r9, r1
  32d3ca:	4693      	mov	fp, r2
  32d3cc:	9201      	str	r2, [sp, #4]
  32d3ce:	9202      	str	r2, [sp, #8]
  32d3d0:	e6ab      	b.n	32d12a <_ZN10SpawnPoint18UpdateSpawnCentersEj+0xb6>
  32d3d2:	686b      	ldr	r3, [r5, #4]
  32d3d4:	ae0f      	add	r6, sp, #60
  32d3d6:	1d29      	adds	r1, r5, #4
  32d3d8:	6ddb      	ldr	r3, [r3, #92]
  32d3da:	1c30      	adds	r0, r6, #0
  32d3dc:	4798      	blx	r3
  32d3de:	68b3      	ldr	r3, [r6, #8]
  32d3e0:	e7be      	b.n	32d360 <_ZN10SpawnPoint18UpdateSpawnCentersEj+0x2ec>
  32d3e2:	46c0      	nop			(mov r8, r8)
  32d3e4:	00346af2 	.word	0x00346af2
  32d3e8:	000005bc 	.word	0x000005bc
  32d3ec:	00002844 	.word	0x00002844
  32d3f0:	42c80000 	.word	0x42c80000
  32d3f4:	453df000 	.word	0x453df000
  32d3f8:	00002864 	.word	0x00002864
  32d3fc:	4573c000 	.word	0x4573c000
  32d400:	00003008 	.word	0x00003008
  32d404:	000008c0 	.word	0x000008c0
  32d408:	44bb8000 	.word	0x44bb8000
  32d40c:	00002274 	.word	0x00002274
  32d410:	453b8000 	.word	0x453b8000
  32d414:	00002ae8 	.word	0x00002ae8
  32d418:	447a0000 	.word	0x447a0000
  32d41c:	00000c44 	.word	0x00000c44
  32d420:	44d48000 	.word	0x44d48000
  32d424:	000015dc 	.word	0x000015dc
  32d428:	000020ec 	.word	0x000020ec
