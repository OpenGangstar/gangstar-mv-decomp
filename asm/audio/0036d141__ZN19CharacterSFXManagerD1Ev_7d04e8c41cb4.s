/* _ZN19CharacterSFXManagerD1Ev
 * CharacterSFXManager::~CharacterSFXManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51335
 * Address: 0x0036d141  Size: 0x31a
 * Instruction mode: Thumb
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:CharacterSFXManager
 * Source file candidate: CharacterSFXManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51335
 * Status: analysis listing
 */

0036d140 <_ZN19CharacterSFXManagerD1Ev>:
  36d140:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  36d142:	465f      	mov	r7, fp
  36d144:	4656      	mov	r6, sl
  36d146:	464d      	mov	r5, r9
  36d148:	4644      	mov	r4, r8
  36d14a:	b4f0      	push	{r4, r5, r6, r7}
  36d14c:	6803      	ldr	r3, [r0, #0]
  36d14e:	1c04      	adds	r4, r0, #0
  36d150:	2b00      	cmp	r3, #0
  36d152:	dc00      	bgt.n	36d156 <_ZN19CharacterSFXManagerD1Ev+0x16>
  36d154:	e0c8      	b.n	36d2e8 <_ZN19CharacterSFXManagerD1Ev+0x1a8>
  36d156:	2300      	movs	r3, #0
  36d158:	4698      	mov	r8, r3
  36d15a:	2398      	movs	r3, #152
  36d15c:	469a      	mov	sl, r3
  36d15e:	23a8      	movs	r3, #168
  36d160:	4699      	mov	r9, r3
  36d162:	2388      	movs	r3, #136
  36d164:	2600      	movs	r6, #0
  36d166:	469b      	mov	fp, r3
  36d168:	4643      	mov	r3, r8
  36d16a:	009d      	lsls	r5, r3, #2
  36d16c:	68a3      	ldr	r3, [r4, #8]
  36d16e:	595f      	ldr	r7, [r3, r5]
  36d170:	4653      	mov	r3, sl
  36d172:	58f8      	ldr	r0, [r7, r3]
  36d174:	2800      	cmp	r0, #0
  36d176:	d001      	beq.n	36d17c <_ZN19CharacterSFXManagerD1Ev+0x3c>
  36d178:	f714 f94e 	bl	281418 <_ZdaPv>
  36d17c:	4653      	mov	r3, sl
  36d17e:	50fe      	str	r6, [r7, r3]
  36d180:	68a3      	ldr	r3, [r4, #8]
  36d182:	595f      	ldr	r7, [r3, r5]
  36d184:	464b      	mov	r3, r9
  36d186:	58f8      	ldr	r0, [r7, r3]
  36d188:	2800      	cmp	r0, #0
  36d18a:	d001      	beq.n	36d190 <_ZN19CharacterSFXManagerD1Ev+0x50>
  36d18c:	f714 f944 	bl	281418 <_ZdaPv>
  36d190:	464b      	mov	r3, r9
  36d192:	50fe      	str	r6, [r7, r3]
  36d194:	68a3      	ldr	r3, [r4, #8]
  36d196:	595f      	ldr	r7, [r3, r5]
  36d198:	465b      	mov	r3, fp
  36d19a:	58f8      	ldr	r0, [r7, r3]
  36d19c:	2800      	cmp	r0, #0
  36d19e:	d001      	beq.n	36d1a4 <_ZN19CharacterSFXManagerD1Ev+0x64>
  36d1a0:	f714 f93a 	bl	281418 <_ZdaPv>
  36d1a4:	465b      	mov	r3, fp
  36d1a6:	50fe      	str	r6, [r7, r3]
  36d1a8:	68a3      	ldr	r3, [r4, #8]
  36d1aa:	595f      	ldr	r7, [r3, r5]
  36d1ac:	2390      	movs	r3, #144
  36d1ae:	58f8      	ldr	r0, [r7, r3]
  36d1b0:	2800      	cmp	r0, #0
  36d1b2:	d001      	beq.n	36d1b8 <_ZN19CharacterSFXManagerD1Ev+0x78>
  36d1b4:	f714 f930 	bl	281418 <_ZdaPv>
  36d1b8:	2390      	movs	r3, #144
  36d1ba:	50fe      	str	r6, [r7, r3]
  36d1bc:	68a3      	ldr	r3, [r4, #8]
  36d1be:	595f      	ldr	r7, [r3, r5]
  36d1c0:	23a0      	movs	r3, #160
  36d1c2:	58f8      	ldr	r0, [r7, r3]
  36d1c4:	2800      	cmp	r0, #0
  36d1c6:	d001      	beq.n	36d1cc <_ZN19CharacterSFXManagerD1Ev+0x8c>
  36d1c8:	f714 f926 	bl	281418 <_ZdaPv>
  36d1cc:	23a0      	movs	r3, #160
  36d1ce:	50fe      	str	r6, [r7, r3]
  36d1d0:	68a3      	ldr	r3, [r4, #8]
  36d1d2:	595f      	ldr	r7, [r3, r5]
  36d1d4:	6878      	ldr	r0, [r7, #4]
  36d1d6:	2800      	cmp	r0, #0
  36d1d8:	d001      	beq.n	36d1de <_ZN19CharacterSFXManagerD1Ev+0x9e>
  36d1da:	f714 f91d 	bl	281418 <_ZdaPv>
  36d1de:	607e      	str	r6, [r7, #4]
  36d1e0:	68a3      	ldr	r3, [r4, #8]
  36d1e2:	595f      	ldr	r7, [r3, r5]
  36d1e4:	6978      	ldr	r0, [r7, #20]
  36d1e6:	2800      	cmp	r0, #0
  36d1e8:	d001      	beq.n	36d1ee <_ZN19CharacterSFXManagerD1Ev+0xae>
  36d1ea:	f714 f915 	bl	281418 <_ZdaPv>
  36d1ee:	617e      	str	r6, [r7, #20]
  36d1f0:	68a3      	ldr	r3, [r4, #8]
  36d1f2:	595f      	ldr	r7, [r3, r5]
  36d1f4:	68f8      	ldr	r0, [r7, #12]
  36d1f6:	2800      	cmp	r0, #0
  36d1f8:	d001      	beq.n	36d1fe <_ZN19CharacterSFXManagerD1Ev+0xbe>
  36d1fa:	f714 f90d 	bl	281418 <_ZdaPv>
  36d1fe:	60fe      	str	r6, [r7, #12]
  36d200:	68a3      	ldr	r3, [r4, #8]
  36d202:	595f      	ldr	r7, [r3, r5]
  36d204:	6c78      	ldr	r0, [r7, #68]
  36d206:	2800      	cmp	r0, #0
  36d208:	d001      	beq.n	36d20e <_ZN19CharacterSFXManagerD1Ev+0xce>
  36d20a:	f714 f905 	bl	281418 <_ZdaPv>
  36d20e:	647e      	str	r6, [r7, #68]
  36d210:	68a3      	ldr	r3, [r4, #8]
  36d212:	595f      	ldr	r7, [r3, r5]
  36d214:	6cf8      	ldr	r0, [r7, #76]
  36d216:	2800      	cmp	r0, #0
  36d218:	d001      	beq.n	36d21e <_ZN19CharacterSFXManagerD1Ev+0xde>
  36d21a:	f714 f8fd 	bl	281418 <_ZdaPv>
  36d21e:	64fe      	str	r6, [r7, #76]
  36d220:	68a3      	ldr	r3, [r4, #8]
  36d222:	595f      	ldr	r7, [r3, r5]
  36d224:	69f8      	ldr	r0, [r7, #28]
  36d226:	2800      	cmp	r0, #0
  36d228:	d001      	beq.n	36d22e <_ZN19CharacterSFXManagerD1Ev+0xee>
  36d22a:	f714 f8f5 	bl	281418 <_ZdaPv>
  36d22e:	61fe      	str	r6, [r7, #28]
  36d230:	68a3      	ldr	r3, [r4, #8]
  36d232:	595f      	ldr	r7, [r3, r5]
  36d234:	6b78      	ldr	r0, [r7, #52]
  36d236:	2800      	cmp	r0, #0
  36d238:	d001      	beq.n	36d23e <_ZN19CharacterSFXManagerD1Ev+0xfe>
  36d23a:	f714 f8ed 	bl	281418 <_ZdaPv>
  36d23e:	637e      	str	r6, [r7, #52]
  36d240:	68a3      	ldr	r3, [r4, #8]
  36d242:	595f      	ldr	r7, [r3, r5]
  36d244:	2380      	movs	r3, #128
  36d246:	58f8      	ldr	r0, [r7, r3]
  36d248:	2800      	cmp	r0, #0
  36d24a:	d001      	beq.n	36d250 <_ZN19CharacterSFXManagerD1Ev+0x110>
  36d24c:	f714 f8e4 	bl	281418 <_ZdaPv>
  36d250:	2380      	movs	r3, #128
  36d252:	50fe      	str	r6, [r7, r3]
  36d254:	68a3      	ldr	r3, [r4, #8]
  36d256:	595f      	ldr	r7, [r3, r5]
  36d258:	6df8      	ldr	r0, [r7, #92]
  36d25a:	2800      	cmp	r0, #0
  36d25c:	d001      	beq.n	36d262 <_ZN19CharacterSFXManagerD1Ev+0x122>
  36d25e:	f714 f8db 	bl	281418 <_ZdaPv>
  36d262:	65fe      	str	r6, [r7, #92]
  36d264:	68a3      	ldr	r3, [r4, #8]
  36d266:	595f      	ldr	r7, [r3, r5]
  36d268:	6ef8      	ldr	r0, [r7, #108]
  36d26a:	2800      	cmp	r0, #0
  36d26c:	d001      	beq.n	36d272 <_ZN19CharacterSFXManagerD1Ev+0x132>
  36d26e:	f714 f8d3 	bl	281418 <_ZdaPv>
  36d272:	66fe      	str	r6, [r7, #108]
  36d274:	68a3      	ldr	r3, [r4, #8]
  36d276:	595f      	ldr	r7, [r3, r5]
  36d278:	6fb8      	ldr	r0, [r7, #120]
  36d27a:	2800      	cmp	r0, #0
  36d27c:	d001      	beq.n	36d282 <_ZN19CharacterSFXManagerD1Ev+0x142>
  36d27e:	f714 f8cb 	bl	281418 <_ZdaPv>
  36d282:	67be      	str	r6, [r7, #120]
  36d284:	68a3      	ldr	r3, [r4, #8]
  36d286:	595f      	ldr	r7, [r3, r5]
  36d288:	6d78      	ldr	r0, [r7, #84]
  36d28a:	2800      	cmp	r0, #0
  36d28c:	d001      	beq.n	36d292 <_ZN19CharacterSFXManagerD1Ev+0x152>
  36d28e:	f714 f8c3 	bl	281418 <_ZdaPv>
  36d292:	657e      	str	r6, [r7, #84]
  36d294:	68a3      	ldr	r3, [r4, #8]
  36d296:	595f      	ldr	r7, [r3, r5]
  36d298:	6bf8      	ldr	r0, [r7, #60]
  36d29a:	2800      	cmp	r0, #0
  36d29c:	d001      	beq.n	36d2a2 <_ZN19CharacterSFXManagerD1Ev+0x162>
  36d29e:	f714 f8bb 	bl	281418 <_ZdaPv>
  36d2a2:	63fe      	str	r6, [r7, #60]
  36d2a4:	68a3      	ldr	r3, [r4, #8]
  36d2a6:	595f      	ldr	r7, [r3, r5]
  36d2a8:	6af8      	ldr	r0, [r7, #44]
  36d2aa:	2800      	cmp	r0, #0
  36d2ac:	d001      	beq.n	36d2b2 <_ZN19CharacterSFXManagerD1Ev+0x172>
  36d2ae:	f714 f8b3 	bl	281418 <_ZdaPv>
  36d2b2:	62fe      	str	r6, [r7, #44]
  36d2b4:	68a3      	ldr	r3, [r4, #8]
  36d2b6:	595f      	ldr	r7, [r3, r5]
  36d2b8:	6a78      	ldr	r0, [r7, #36]
  36d2ba:	2800      	cmp	r0, #0
  36d2bc:	d001      	beq.n	36d2c2 <_ZN19CharacterSFXManagerD1Ev+0x182>
  36d2be:	f714 f8ab 	bl	281418 <_ZdaPv>
  36d2c2:	627e      	str	r6, [r7, #36]
  36d2c4:	68a3      	ldr	r3, [r4, #8]
  36d2c6:	595f      	ldr	r7, [r3, r5]
  36d2c8:	6e78      	ldr	r0, [r7, #100]
  36d2ca:	2800      	cmp	r0, #0
  36d2cc:	d001      	beq.n	36d2d2 <_ZN19CharacterSFXManagerD1Ev+0x192>
  36d2ce:	f714 f8a3 	bl	281418 <_ZdaPv>
  36d2d2:	667e      	str	r6, [r7, #100]
  36d2d4:	68a3      	ldr	r3, [r4, #8]
  36d2d6:	5958      	ldr	r0, [r3, r5]
  36d2d8:	f714 f8a4 	bl	281424 <_ZdlPv>
  36d2dc:	2301      	movs	r3, #1
  36d2de:	4498      	add	r8, r3
  36d2e0:	6823      	ldr	r3, [r4, #0]
  36d2e2:	4543      	cmp	r3, r8
  36d2e4:	dd00      	ble.n	36d2e8 <_ZN19CharacterSFXManagerD1Ev+0x1a8>
  36d2e6:	e73f      	b.n	36d168 <_ZN19CharacterSFXManagerD1Ev+0x28>
  36d2e8:	68a0      	ldr	r0, [r4, #8]
  36d2ea:	2800      	cmp	r0, #0
  36d2ec:	d001      	beq.n	36d2f2 <_ZN19CharacterSFXManagerD1Ev+0x1b2>
  36d2ee:	f714 f893 	bl	281418 <_ZdaPv>
  36d2f2:	68e5      	ldr	r5, [r4, #12]
  36d2f4:	2300      	movs	r3, #0
  36d2f6:	60a3      	str	r3, [r4, #8]
  36d2f8:	6ce8      	ldr	r0, [r5, #76]
  36d2fa:	2800      	cmp	r0, #0
  36d2fc:	d001      	beq.n	36d302 <_ZN19CharacterSFXManagerD1Ev+0x1c2>
  36d2fe:	f714 f88b 	bl	281418 <_ZdaPv>
  36d302:	2300      	movs	r3, #0
  36d304:	64eb      	str	r3, [r5, #76]
  36d306:	68e5      	ldr	r5, [r4, #12]
  36d308:	6a68      	ldr	r0, [r5, #36]
  36d30a:	2800      	cmp	r0, #0
  36d30c:	d001      	beq.n	36d312 <_ZN19CharacterSFXManagerD1Ev+0x1d2>
  36d30e:	f714 f883 	bl	281418 <_ZdaPv>
  36d312:	2300      	movs	r3, #0
  36d314:	626b      	str	r3, [r5, #36]
  36d316:	68e5      	ldr	r5, [r4, #12]
  36d318:	6f68      	ldr	r0, [r5, #116]
  36d31a:	2800      	cmp	r0, #0
  36d31c:	d001      	beq.n	36d322 <_ZN19CharacterSFXManagerD1Ev+0x1e2>
  36d31e:	f714 f87b 	bl	281418 <_ZdaPv>
  36d322:	2300      	movs	r3, #0
  36d324:	676b      	str	r3, [r5, #116]
  36d326:	68e5      	ldr	r5, [r4, #12]
  36d328:	6e68      	ldr	r0, [r5, #100]
  36d32a:	2800      	cmp	r0, #0
  36d32c:	d001      	beq.n	36d332 <_ZN19CharacterSFXManagerD1Ev+0x1f2>
  36d32e:	f714 f873 	bl	281418 <_ZdaPv>
  36d332:	2300      	movs	r3, #0
  36d334:	666b      	str	r3, [r5, #100]
  36d336:	68e5      	ldr	r5, [r4, #12]
  36d338:	69e8      	ldr	r0, [r5, #28]
  36d33a:	2800      	cmp	r0, #0
  36d33c:	d001      	beq.n	36d342 <_ZN19CharacterSFXManagerD1Ev+0x202>
  36d33e:	f714 f86b 	bl	281418 <_ZdaPv>
  36d342:	2300      	movs	r3, #0
  36d344:	61eb      	str	r3, [r5, #28]
  36d346:	68e5      	ldr	r5, [r4, #12]
  36d348:	6c68      	ldr	r0, [r5, #68]
  36d34a:	2800      	cmp	r0, #0
  36d34c:	d001      	beq.n	36d352 <_ZN19CharacterSFXManagerD1Ev+0x212>
  36d34e:	f714 f863 	bl	281418 <_ZdaPv>
  36d352:	2300      	movs	r3, #0
  36d354:	646b      	str	r3, [r5, #68]
  36d356:	68e5      	ldr	r5, [r4, #12]
  36d358:	6be8      	ldr	r0, [r5, #60]
  36d35a:	2800      	cmp	r0, #0
  36d35c:	d001      	beq.n	36d362 <_ZN19CharacterSFXManagerD1Ev+0x222>
  36d35e:	f714 f85b 	bl	281418 <_ZdaPv>
  36d362:	2300      	movs	r3, #0
  36d364:	63eb      	str	r3, [r5, #60]
  36d366:	68e5      	ldr	r5, [r4, #12]
  36d368:	6b68      	ldr	r0, [r5, #52]
  36d36a:	2800      	cmp	r0, #0
  36d36c:	d001      	beq.n	36d372 <_ZN19CharacterSFXManagerD1Ev+0x232>
  36d36e:	f714 f853 	bl	281418 <_ZdaPv>
  36d372:	2300      	movs	r3, #0
  36d374:	636b      	str	r3, [r5, #52]
  36d376:	68e5      	ldr	r5, [r4, #12]
  36d378:	6ae8      	ldr	r0, [r5, #44]
  36d37a:	2800      	cmp	r0, #0
  36d37c:	d001      	beq.n	36d382 <_ZN19CharacterSFXManagerD1Ev+0x242>
  36d37e:	f714 f84b 	bl	281418 <_ZdaPv>
  36d382:	2300      	movs	r3, #0
  36d384:	62eb      	str	r3, [r5, #44]
  36d386:	68e5      	ldr	r5, [r4, #12]
  36d388:	6d68      	ldr	r0, [r5, #84]
  36d38a:	2800      	cmp	r0, #0
  36d38c:	d001      	beq.n	36d392 <_ZN19CharacterSFXManagerD1Ev+0x252>
  36d38e:	f714 f843 	bl	281418 <_ZdaPv>
  36d392:	2300      	movs	r3, #0
  36d394:	656b      	str	r3, [r5, #84]
  36d396:	68e5      	ldr	r5, [r4, #12]
  36d398:	6de8      	ldr	r0, [r5, #92]
  36d39a:	2800      	cmp	r0, #0
  36d39c:	d001      	beq.n	36d3a2 <_ZN19CharacterSFXManagerD1Ev+0x262>
  36d39e:	f714 f83b 	bl	281418 <_ZdaPv>
  36d3a2:	2300      	movs	r3, #0
  36d3a4:	65eb      	str	r3, [r5, #92]
  36d3a6:	68e5      	ldr	r5, [r4, #12]
  36d3a8:	68e8      	ldr	r0, [r5, #12]
  36d3aa:	2800      	cmp	r0, #0
  36d3ac:	d001      	beq.n	36d3b2 <_ZN19CharacterSFXManagerD1Ev+0x272>
  36d3ae:	f714 f833 	bl	281418 <_ZdaPv>
  36d3b2:	2300      	movs	r3, #0
  36d3b4:	60eb      	str	r3, [r5, #12]
  36d3b6:	68e5      	ldr	r5, [r4, #12]
  36d3b8:	6968      	ldr	r0, [r5, #20]
  36d3ba:	2800      	cmp	r0, #0
  36d3bc:	d001      	beq.n	36d3c2 <_ZN19CharacterSFXManagerD1Ev+0x282>
  36d3be:	f714 f82b 	bl	281418 <_ZdaPv>
  36d3c2:	2300      	movs	r3, #0
  36d3c4:	616b      	str	r3, [r5, #20]
  36d3c6:	68e5      	ldr	r5, [r4, #12]
  36d3c8:	6868      	ldr	r0, [r5, #4]
  36d3ca:	2800      	cmp	r0, #0
  36d3cc:	d001      	beq.n	36d3d2 <_ZN19CharacterSFXManagerD1Ev+0x292>
  36d3ce:	f714 f823 	bl	281418 <_ZdaPv>
  36d3d2:	2300      	movs	r3, #0
  36d3d4:	606b      	str	r3, [r5, #4]
  36d3d6:	68e5      	ldr	r5, [r4, #12]
  36d3d8:	6fe8      	ldr	r0, [r5, #124]
  36d3da:	2800      	cmp	r0, #0
  36d3dc:	d001      	beq.n	36d3e2 <_ZN19CharacterSFXManagerD1Ev+0x2a2>
  36d3de:	f714 f81b 	bl	281418 <_ZdaPv>
  36d3e2:	2300      	movs	r3, #0
  36d3e4:	67eb      	str	r3, [r5, #124]
  36d3e6:	68e5      	ldr	r5, [r4, #12]
  36d3e8:	2384      	movs	r3, #132
  36d3ea:	58e8      	ldr	r0, [r5, r3]
  36d3ec:	2800      	cmp	r0, #0
  36d3ee:	d001      	beq.n	36d3f4 <_ZN19CharacterSFXManagerD1Ev+0x2b4>
  36d3f0:	f714 f812 	bl	281418 <_ZdaPv>
  36d3f4:	2200      	movs	r2, #0
  36d3f6:	2384      	movs	r3, #132
  36d3f8:	50ea      	str	r2, [r5, r3]
  36d3fa:	68e5      	ldr	r5, [r4, #12]
  36d3fc:	6ee8      	ldr	r0, [r5, #108]
  36d3fe:	2800      	cmp	r0, #0
  36d400:	d001      	beq.n	36d406 <_ZN19CharacterSFXManagerD1Ev+0x2c6>
  36d402:	f714 f809 	bl	281418 <_ZdaPv>
  36d406:	2300      	movs	r3, #0
  36d408:	66eb      	str	r3, [r5, #108]
  36d40a:	68e0      	ldr	r0, [r4, #12]
  36d40c:	f714 f80a 	bl	281424 <_ZdlPv>
  36d410:	6863      	ldr	r3, [r4, #4]
  36d412:	2b00      	cmp	r3, #0
  36d414:	dd13      	ble.n	36d43e <_ZN19CharacterSFXManagerD1Ev+0x2fe>
  36d416:	2500      	movs	r5, #0
  36d418:	46a8      	mov	r8, r5
  36d41a:	6923      	ldr	r3, [r4, #16]
  36d41c:	00af      	lsls	r7, r5, #2
  36d41e:	59de      	ldr	r6, [r3, r7]
  36d420:	6870      	ldr	r0, [r6, #4]
  36d422:	2800      	cmp	r0, #0
  36d424:	d001      	beq.n	36d42a <_ZN19CharacterSFXManagerD1Ev+0x2ea>
  36d426:	f713 fff7 	bl	281418 <_ZdaPv>
  36d42a:	4643      	mov	r3, r8
  36d42c:	6073      	str	r3, [r6, #4]
  36d42e:	6923      	ldr	r3, [r4, #16]
  36d430:	3501      	adds	r5, #1
  36d432:	59d8      	ldr	r0, [r3, r7]
  36d434:	f713 fff6 	bl	281424 <_ZdlPv>
  36d438:	6863      	ldr	r3, [r4, #4]
  36d43a:	42ab      	cmp	r3, r5
  36d43c:	dced      	bgt.n	36d41a <_ZN19CharacterSFXManagerD1Ev+0x2da>
  36d43e:	6920      	ldr	r0, [r4, #16]
  36d440:	2800      	cmp	r0, #0
  36d442:	d001      	beq.n	36d448 <_ZN19CharacterSFXManagerD1Ev+0x308>
  36d444:	f713 ffe8 	bl	281418 <_ZdaPv>
  36d448:	2300      	movs	r3, #0
  36d44a:	1c20      	adds	r0, r4, #0
  36d44c:	6123      	str	r3, [r4, #16]
  36d44e:	bc3c      	pop	{r2, r3, r4, r5}
  36d450:	4690      	mov	r8, r2
  36d452:	4699      	mov	r9, r3
  36d454:	46a2      	mov	sl, r4
  36d456:	46ab      	mov	fp, r5
  36d458:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
