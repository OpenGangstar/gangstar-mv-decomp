/* _ZNK7MiniMap18_calculateXYOffsetERKN6glitch4core8vector3dIfEERKNS1_4rectIiEEbb
 * MiniMap::_calculateXYOffset(glitch::core::vector3d<float> const&, glitch::core::rect<int> const&, bool, bool) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60948
 * Address: 0x002bc0ad  Size: 0x740
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:MiniMap
 * Source file candidate: MiniMap.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60948
 * Status: analysis listing
 */

002bc0ac <_ZNK7MiniMap18_calculateXYOffsetERKN6glitch4core8vector3dIfEERKNS1_4rectIiEEbb>:
  2bc0ac:	b5f0      	push	{r4, r5, r6, r7, lr}
  2bc0ae:	465f      	mov	r7, fp
  2bc0b0:	4656      	mov	r6, sl
  2bc0b2:	464d      	mov	r5, r9
  2bc0b4:	4644      	mov	r4, r8
  2bc0b6:	b4f0      	push	{r4, r5, r6, r7}
  2bc0b8:	b0a9      	sub	sp, #164
  2bc0ba:	469a      	mov	sl, r3
  2bc0bc:	ab32      	add	r3, sp, #200
  2bc0be:	781b      	ldrb	r3, [r3, #0]
  2bc0c0:	1c0d      	adds	r5, r1, #0
  2bc0c2:	1c06      	adds	r6, r0, #0
  2bc0c4:	9302      	str	r3, [sp, #8]
  2bc0c6:	ab33      	add	r3, sp, #204
  2bc0c8:	781b      	ldrb	r3, [r3, #0]
  2bc0ca:	1c17      	adds	r7, r2, #0
  2bc0cc:	9311      	str	r3, [sp, #68]
  2bc0ce:	f7fe ffaf 	bl	2bb030 <_ZN3Map11getInstanceEv>
  2bc0d2:	6c40      	ldr	r0, [r0, #68]
  2bc0d4:	2300      	movs	r3, #0
  2bc0d6:	900e      	str	r0, [sp, #56]
  2bc0d8:	6ee8      	ldr	r0, [r5, #108]
  2bc0da:	6033      	str	r3, [r6, #0]
  2bc0dc:	6073      	str	r3, [r6, #4]
  2bc0de:	9010      	str	r0, [sp, #64]
  2bc0e0:	6b29      	ldr	r1, [r5, #48]
  2bc0e2:	6ae8      	ldr	r0, [r5, #44]
  2bc0e4:	f0a7 f9d8 	bl	363498 <_ZNK7ASprite8GetFrameEi>
  2bc0e8:	1c03      	adds	r3, r0, #0
  2bc0ea:	7d59      	ldrb	r1, [r3, #21]
  2bc0ec:	7d1a      	ldrb	r2, [r3, #20]
  2bc0ee:	6ae8      	ldr	r0, [r5, #44]
  2bc0f0:	0209      	lsls	r1, r1, #8
  2bc0f2:	4311      	orrs	r1, r2
  2bc0f4:	0409      	lsls	r1, r1, #16
  2bc0f6:	1409      	asrs	r1, r1, #16
  2bc0f8:	f0a7 f9d6 	bl	3634a8 <_ZNK7ASprite10GetFModuleEi>
  2bc0fc:	1c04      	adds	r4, r0, #0
  2bc0fe:	7861      	ldrb	r1, [r4, #1]
  2bc100:	7823      	ldrb	r3, [r4, #0]
  2bc102:	6ae8      	ldr	r0, [r5, #44]
  2bc104:	0209      	lsls	r1, r1, #8
  2bc106:	4319      	orrs	r1, r3
  2bc108:	f0a7 f9d4 	bl	3634b4 <_ZNK7ASprite9GetModuleEi>
  2bc10c:	78e3      	ldrb	r3, [r4, #3]
  2bc10e:	78a2      	ldrb	r2, [r4, #2]
  2bc110:	021b      	lsls	r3, r3, #8
  2bc112:	4313      	orrs	r3, r2
  2bc114:	041b      	lsls	r3, r3, #16
  2bc116:	141b      	asrs	r3, r3, #16
  2bc118:	9308      	str	r3, [sp, #32]
  2bc11a:	7963      	ldrb	r3, [r4, #5]
  2bc11c:	7922      	ldrb	r2, [r4, #4]
  2bc11e:	ac21      	add	r4, sp, #132
  2bc120:	021b      	lsls	r3, r3, #8
  2bc122:	4313      	orrs	r3, r2
  2bc124:	041b      	lsls	r3, r3, #16
  2bc126:	141b      	asrs	r3, r3, #16
  2bc128:	9307      	str	r3, [sp, #28]
  2bc12a:	79c3      	ldrb	r3, [r0, #7]
  2bc12c:	7982      	ldrb	r2, [r0, #6]
  2bc12e:	021b      	lsls	r3, r3, #8
  2bc130:	4313      	orrs	r3, r2
  2bc132:	041b      	lsls	r3, r3, #16
  2bc134:	4699      	mov	r9, r3
  2bc136:	141b      	asrs	r3, r3, #16
  2bc138:	9309      	str	r3, [sp, #36]
  2bc13a:	7a42      	ldrb	r2, [r0, #9]
  2bc13c:	7a03      	ldrb	r3, [r0, #8]
  2bc13e:	0212      	lsls	r2, r2, #8
  2bc140:	4313      	orrs	r3, r2
  2bc142:	041b      	lsls	r3, r3, #16
  2bc144:	469b      	mov	fp, r3
  2bc146:	141b      	asrs	r3, r3, #16
  2bc148:	930d      	str	r3, [sp, #52]
  2bc14a:	f094 fe8f 	bl	350e6c <_ZN13CameraManager11getInstanceEv>
  2bc14e:	f094 fbcb 	bl	3508e8 <_ZNK13CameraManager9getLookAtEv>
  2bc152:	6803      	ldr	r3, [r0, #0]
  2bc154:	9321      	str	r3, [sp, #132]
  2bc156:	6843      	ldr	r3, [r0, #4]
  2bc158:	6063      	str	r3, [r4, #4]
  2bc15a:	6883      	ldr	r3, [r0, #8]
  2bc15c:	60a3      	str	r3, [r4, #8]
  2bc15e:	f094 fe85 	bl	350e6c <_ZN13CameraManager11getInstanceEv>
  2bc162:	f094 fb53 	bl	35080c <_ZNK13CameraManager11getPositionEv>
  2bc166:	6801      	ldr	r1, [r0, #0]
  2bc168:	6840      	ldr	r0, [r0, #4]
  2bc16a:	4680      	mov	r8, r0
  2bc16c:	9821      	ldr	r0, [sp, #132]
  2bc16e:	f7c2 eb9a 	blx	27e8a4 <_stack+0x1fe8a4>
  2bc172:	4641      	mov	r1, r8
  2bc174:	9021      	str	r0, [sp, #132]
  2bc176:	6860      	ldr	r0, [r4, #4]
  2bc178:	f7c2 eb94 	blx	27e8a4 <_stack+0x1fe8a4>
  2bc17c:	2100      	movs	r1, #0
  2bc17e:	6060      	str	r0, [r4, #4]
  2bc180:	60a1      	str	r1, [r4, #8]
  2bc182:	1c20      	adds	r0, r4, #0
  2bc184:	4688      	mov	r8, r1
  2bc186:	f7d3 fe77 	bl	28fe78 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  2bc18a:	9a02      	ldr	r2, [sp, #8]
  2bc18c:	2a00      	cmp	r2, #0
  2bc18e:	d149      	bne.n	2bc224 <_ZNK7MiniMap18_calculateXYOffsetERKN6glitch4core8vector3dIfEERKNS1_4rectIiEEbb+0x178>
  2bc190:	683b      	ldr	r3, [r7, #0]
  2bc192:	a81e      	add	r0, sp, #120
  2bc194:	9302      	str	r3, [sp, #8]
  2bc196:	6e69      	ldr	r1, [r5, #100]
  2bc198:	680b      	ldr	r3, [r1, #0]
  2bc19a:	6ddb      	ldr	r3, [r3, #92]
  2bc19c:	4798      	blx	r3
  2bc19e:	9802      	ldr	r0, [sp, #8]
  2bc1a0:	991e      	ldr	r1, [sp, #120]
  2bc1a2:	f7c2 eb80 	blx	27e8a4 <_stack+0x1fe8a4>
  2bc1a6:	9004      	str	r0, [sp, #16]
  2bc1a8:	687f      	ldr	r7, [r7, #4]
  2bc1aa:	9702      	str	r7, [sp, #8]
  2bc1ac:	6e69      	ldr	r1, [r5, #100]
  2bc1ae:	af1b      	add	r7, sp, #108
  2bc1b0:	1c38      	adds	r0, r7, #0
  2bc1b2:	680b      	ldr	r3, [r1, #0]
  2bc1b4:	6ddb      	ldr	r3, [r3, #92]
  2bc1b6:	4798      	blx	r3
  2bc1b8:	6879      	ldr	r1, [r7, #4]
  2bc1ba:	9802      	ldr	r0, [sp, #8]
  2bc1bc:	f7c2 eb72 	blx	27e8a4 <_stack+0x1fe8a4>
  2bc1c0:	9002      	str	r0, [sp, #8]
  2bc1c2:	9804      	ldr	r0, [sp, #16]
  2bc1c4:	1c01      	adds	r1, r0, #0
  2bc1c6:	f7c2 efe2 	blx	27f18c <_stack+0x1ff18c>
  2bc1ca:	1c07      	adds	r7, r0, #0
  2bc1cc:	9802      	ldr	r0, [sp, #8]
  2bc1ce:	1c01      	adds	r1, r0, #0
  2bc1d0:	f7c2 efdc 	blx	27f18c <_stack+0x1ff18c>
  2bc1d4:	1c01      	adds	r1, r0, #0
  2bc1d6:	1c38      	adds	r0, r7, #0
  2bc1d8:	f7c2 ef00 	blx	27efdc <_stack+0x1fefdc>
  2bc1dc:	4641      	mov	r1, r8
  2bc1de:	f7c2 eefe 	blx	27efdc <_stack+0x1fefdc>
  2bc1e2:	f7c2 ed7c 	blx	27ecdc <_stack+0x1fecdc>
  2bc1e6:	900a      	str	r0, [sp, #40]
  2bc1e8:	910b      	str	r1, [sp, #44]
  2bc1ea:	f7c2 eaa2 	blx	27e730 <_stack+0x1fe730>
  2bc1ee:	f7c2 ecda 	blx	27eba4 <_stack+0x1feba4>
  2bc1f2:	4641      	mov	r1, r8
  2bc1f4:	900f      	str	r0, [sp, #60]
  2bc1f6:	f7c2 e9c4 	blx	27e580 <_stack+0x1fe580>
  2bc1fa:	2800      	cmp	r0, #0
  2bc1fc:	d100      	bne.n	2bc200 <_ZNK7MiniMap18_calculateXYOffsetERKN6glitch4core8vector3dIfEERKNS1_4rectIiEEbb+0x154>
  2bc1fe:	e0ae      	b.n	2bc35e <_ZNK7MiniMap18_calculateXYOffsetERKN6glitch4core8vector3dIfEERKNS1_4rectIiEEbb+0x2b2>
  2bc200:	4648      	mov	r0, r9
  2bc202:	1444      	asrs	r4, r0, #17
  2bc204:	9908      	ldr	r1, [sp, #32]
  2bc206:	9807      	ldr	r0, [sp, #28]
  2bc208:	465a      	mov	r2, fp
  2bc20a:	1453      	asrs	r3, r2, #17
  2bc20c:	1864      	adds	r4, r4, r1
  2bc20e:	181b      	adds	r3, r3, r0
  2bc210:	6034      	str	r4, [r6, #0]
  2bc212:	6073      	str	r3, [r6, #4]
  2bc214:	b029      	add	sp, #164
  2bc216:	1c30      	adds	r0, r6, #0
  2bc218:	bc3c      	pop	{r2, r3, r4, r5}
  2bc21a:	4690      	mov	r8, r2
  2bc21c:	4699      	mov	r9, r3
  2bc21e:	46a2      	mov	sl, r4
  2bc220:	46ab      	mov	fp, r5
  2bc222:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2bc224:	9b21      	ldr	r3, [sp, #132]
  2bc226:	6860      	ldr	r0, [r4, #4]
  2bc228:	6839      	ldr	r1, [r7, #0]
  2bc22a:	469a      	mov	sl, r3
  2bc22c:	4680      	mov	r8, r0
  2bc22e:	1c18      	adds	r0, r3, #0
  2bc230:	f7c2 efac 	blx	27f18c <_stack+0x1ff18c>
  2bc234:	6879      	ldr	r1, [r7, #4]
  2bc236:	4681      	mov	r9, r0
  2bc238:	4640      	mov	r0, r8
  2bc23a:	f7c2 efa8 	blx	27f18c <_stack+0x1ff18c>
  2bc23e:	1c01      	adds	r1, r0, #0
  2bc240:	4648      	mov	r0, r9
  2bc242:	f7c2 eecc 	blx	27efdc <_stack+0x1fefdc>
  2bc246:	68a4      	ldr	r4, [r4, #8]
  2bc248:	68b9      	ldr	r1, [r7, #8]
  2bc24a:	4681      	mov	r9, r0
  2bc24c:	1c20      	adds	r0, r4, #0
  2bc24e:	f7c2 ef9e 	blx	27f18c <_stack+0x1ff18c>
  2bc252:	1c01      	adds	r1, r0, #0
  2bc254:	4648      	mov	r0, r9
  2bc256:	f7c2 eec2 	blx	27efdc <_stack+0x1fefdc>
  2bc25a:	4651      	mov	r1, sl
  2bc25c:	4681      	mov	r9, r0
  2bc25e:	4650      	mov	r0, sl
  2bc260:	f7c2 ef94 	blx	27f18c <_stack+0x1ff18c>
  2bc264:	4641      	mov	r1, r8
  2bc266:	4682      	mov	sl, r0
  2bc268:	4640      	mov	r0, r8
  2bc26a:	f7c2 ef90 	blx	27f18c <_stack+0x1ff18c>
  2bc26e:	1c01      	adds	r1, r0, #0
  2bc270:	4650      	mov	r0, sl
  2bc272:	f7c2 eeb4 	blx	27efdc <_stack+0x1fefdc>
  2bc276:	1c21      	adds	r1, r4, #0
  2bc278:	4680      	mov	r8, r0
  2bc27a:	1c20      	adds	r0, r4, #0
  2bc27c:	f7c2 ef86 	blx	27f18c <_stack+0x1ff18c>
  2bc280:	1c01      	adds	r1, r0, #0
  2bc282:	4640      	mov	r0, r8
  2bc284:	f7c2 eeaa 	blx	27efdc <_stack+0x1fefdc>
  2bc288:	f7c2 ed28 	blx	27ecdc <_stack+0x1fecdc>
  2bc28c:	f7c2 ea50 	blx	27e730 <_stack+0x1fe730>
  2bc290:	9004      	str	r0, [sp, #16]
  2bc292:	9105      	str	r1, [sp, #20]
  2bc294:	6839      	ldr	r1, [r7, #0]
  2bc296:	687a      	ldr	r2, [r7, #4]
  2bc298:	68bc      	ldr	r4, [r7, #8]
  2bc29a:	1c08      	adds	r0, r1, #0
  2bc29c:	4690      	mov	r8, r2
  2bc29e:	f7c2 ef76 	blx	27f18c <_stack+0x1ff18c>
  2bc2a2:	4641      	mov	r1, r8
  2bc2a4:	1c07      	adds	r7, r0, #0
  2bc2a6:	4640      	mov	r0, r8
  2bc2a8:	f7c2 ef70 	blx	27f18c <_stack+0x1ff18c>
  2bc2ac:	1c01      	adds	r1, r0, #0
  2bc2ae:	1c38      	adds	r0, r7, #0
  2bc2b0:	f7c2 ee94 	blx	27efdc <_stack+0x1fefdc>
  2bc2b4:	1c21      	adds	r1, r4, #0
  2bc2b6:	1c07      	adds	r7, r0, #0
  2bc2b8:	1c20      	adds	r0, r4, #0
  2bc2ba:	f7c2 ef68 	blx	27f18c <_stack+0x1ff18c>
  2bc2be:	1c01      	adds	r1, r0, #0
  2bc2c0:	1c38      	adds	r0, r7, #0
  2bc2c2:	f7c2 ee8c 	blx	27efdc <_stack+0x1fefdc>
  2bc2c6:	f7c2 ed0a 	blx	27ecdc <_stack+0x1fecdc>
  2bc2ca:	f7c2 ea32 	blx	27e730 <_stack+0x1fe730>
  2bc2ce:	9002      	str	r0, [sp, #8]
  2bc2d0:	9103      	str	r1, [sp, #12]
  2bc2d2:	9804      	ldr	r0, [sp, #16]
  2bc2d4:	9905      	ldr	r1, [sp, #20]
  2bc2d6:	f7c2 ec66 	blx	27eba4 <_stack+0x1feba4>
  2bc2da:	1c04      	adds	r4, r0, #0
  2bc2dc:	9802      	ldr	r0, [sp, #8]
  2bc2de:	9903      	ldr	r1, [sp, #12]
  2bc2e0:	f7c2 ec60 	blx	27eba4 <_stack+0x1feba4>
  2bc2e4:	1c01      	adds	r1, r0, #0
  2bc2e6:	1c20      	adds	r0, r4, #0
  2bc2e8:	f7c2 ef50 	blx	27f18c <_stack+0x1ff18c>
  2bc2ec:	1c01      	adds	r1, r0, #0
  2bc2ee:	4648      	mov	r0, r9
  2bc2f0:	f7c2 eee0 	blx	27f0b4 <_stack+0x1ff0b4>
  2bc2f4:	49d8      	ldr	r1, [pc, #864]	(2bc658 <_ZNK7MiniMap18_calculateXYOffsetERKN6glitch4core8vector3dIfEERKNS1_4rectIiEEbb+0x5ac>)
  2bc2f6:	1c04      	adds	r4, r0, #0
  2bc2f8:	f7c2 ec72 	blx	27ebe0 <_stack+0x1febe0>
  2bc2fc:	2800      	cmp	r0, #0
  2bc2fe:	d12c      	bne.n	2bc35a <_ZNK7MiniMap18_calculateXYOffsetERKN6glitch4core8vector3dIfEERKNS1_4rectIiEEbb+0x2ae>
  2bc300:	21fe      	movs	r1, #254
  2bc302:	1c20      	adds	r0, r4, #0
  2bc304:	0589      	lsls	r1, r1, #22
  2bc306:	f7c2 ec6c 	blx	27ebe0 <_stack+0x1febe0>
  2bc30a:	2800      	cmp	r0, #0
  2bc30c:	d101      	bne.n	2bc312 <_ZNK7MiniMap18_calculateXYOffsetERKN6glitch4core8vector3dIfEERKNS1_4rectIiEEbb+0x266>
  2bc30e:	24fe      	movs	r4, #254
  2bc310:	05a4      	lsls	r4, r4, #22
  2bc312:	1c20      	adds	r0, r4, #0
  2bc314:	f7c2 eade 	blx	27e8d4 <_stack+0x1fe8d4>
  2bc318:	2100      	movs	r1, #0
  2bc31a:	1c07      	adds	r7, r0, #0
  2bc31c:	9821      	ldr	r0, [sp, #132]
  2bc31e:	f7c2 ea8c 	blx	27e838 <_stack+0x1fe838>
  2bc322:	2800      	cmp	r0, #0
  2bc324:	d003      	beq.n	2bc32e <_ZNK7MiniMap18_calculateXYOffsetERKN6glitch4core8vector3dIfEERKNS1_4rectIiEEbb+0x282>
  2bc326:	2080      	movs	r0, #128
  2bc328:	0600      	lsls	r0, r0, #24
  2bc32a:	1838      	adds	r0, r7, r0
  2bc32c:	1c07      	adds	r7, r0, #0
  2bc32e:	1c38      	adds	r0, r7, #0
  2bc330:	2100      	movs	r1, #0
  2bc332:	f7c2 e926 	blx	27e580 <_stack+0x1fe580>
  2bc336:	2800      	cmp	r0, #0
  2bc338:	d100      	bne.n	2bc33c <_ZNK7MiniMap18_calculateXYOffsetERKN6glitch4core8vector3dIfEERKNS1_4rectIiEEbb+0x290>
  2bc33a:	e119      	b.n	2bc570 <_ZNK7MiniMap18_calculateXYOffsetERKN6glitch4core8vector3dIfEERKNS1_4rectIiEEbb+0x4c4>
  2bc33c:	9909      	ldr	r1, [sp, #36]
  2bc33e:	0fcc      	lsrs	r4, r1, #31
  2bc340:	1864      	adds	r4, r4, r1
  2bc342:	1064      	asrs	r4, r4, #1
  2bc344:	6034      	str	r4, [r6, #0]
  2bc346:	6eab      	ldr	r3, [r5, #104]
  2bc348:	6073      	str	r3, [r6, #4]
  2bc34a:	9b08      	ldr	r3, [sp, #32]
  2bc34c:	9807      	ldr	r0, [sp, #28]
  2bc34e:	18e4      	adds	r4, r4, r3
  2bc350:	6873      	ldr	r3, [r6, #4]
  2bc352:	6034      	str	r4, [r6, #0]
  2bc354:	181b      	adds	r3, r3, r0
  2bc356:	6073      	str	r3, [r6, #4]
  2bc358:	e75c      	b.n	2bc214 <_ZNK7MiniMap18_calculateXYOffsetERKN6glitch4core8vector3dIfEERKNS1_4rectIiEEbb+0x168>
  2bc35a:	4cbf      	ldr	r4, [pc, #764]	(2bc658 <_ZNK7MiniMap18_calculateXYOffsetERKN6glitch4core8vector3dIfEERKNS1_4rectIiEEbb+0x5ac>)
  2bc35c:	e7d9      	b.n	2bc312 <_ZNK7MiniMap18_calculateXYOffsetERKN6glitch4core8vector3dIfEERKNS1_4rectIiEEbb+0x266>
  2bc35e:	6827      	ldr	r7, [r4, #0]
  2bc360:	6861      	ldr	r1, [r4, #4]
  2bc362:	68a2      	ldr	r2, [r4, #8]
  2bc364:	1c38      	adds	r0, r7, #0
  2bc366:	4689      	mov	r9, r1
  2bc368:	1c39      	adds	r1, r7, #0
  2bc36a:	4693      	mov	fp, r2
  2bc36c:	f7c2 ef0e 	blx	27f18c <_stack+0x1ff18c>
  2bc370:	4649      	mov	r1, r9
  2bc372:	9012      	str	r0, [sp, #72]
  2bc374:	4648      	mov	r0, r9
  2bc376:	f7c2 ef0a 	blx	27f18c <_stack+0x1ff18c>
  2bc37a:	1c01      	adds	r1, r0, #0
  2bc37c:	9812      	ldr	r0, [sp, #72]
  2bc37e:	f7c2 ee2e 	blx	27efdc <_stack+0x1fefdc>
  2bc382:	4659      	mov	r1, fp
  2bc384:	9012      	str	r0, [sp, #72]
  2bc386:	4658      	mov	r0, fp
  2bc388:	f7c2 ef00 	blx	27f18c <_stack+0x1ff18c>
  2bc38c:	1c01      	adds	r1, r0, #0
  2bc38e:	9812      	ldr	r0, [sp, #72]
  2bc390:	f7c2 ee24 	blx	27efdc <_stack+0x1fefdc>
  2bc394:	f7c2 eca2 	blx	27ecdc <_stack+0x1fecdc>
  2bc398:	f7c2 e9ca 	blx	27e730 <_stack+0x1fe730>
  2bc39c:	9012      	str	r0, [sp, #72]
  2bc39e:	9113      	str	r1, [sp, #76]
  2bc3a0:	980a      	ldr	r0, [sp, #40]
  2bc3a2:	990b      	ldr	r1, [sp, #44]
  2bc3a4:	f7c2 e9c4 	blx	27e730 <_stack+0x1fe730>
  2bc3a8:	900a      	str	r0, [sp, #40]
  2bc3aa:	910b      	str	r1, [sp, #44]
  2bc3ac:	1c39      	adds	r1, r7, #0
  2bc3ae:	9804      	ldr	r0, [sp, #16]
  2bc3b0:	f7c2 eeec 	blx	27f18c <_stack+0x1ff18c>
  2bc3b4:	4649      	mov	r1, r9
  2bc3b6:	1c07      	adds	r7, r0, #0
  2bc3b8:	9802      	ldr	r0, [sp, #8]
  2bc3ba:	f7c2 eee8 	blx	27f18c <_stack+0x1ff18c>
  2bc3be:	1c01      	adds	r1, r0, #0
  2bc3c0:	1c38      	adds	r0, r7, #0
  2bc3c2:	f7c2 ee0c 	blx	27efdc <_stack+0x1fefdc>
  2bc3c6:	4641      	mov	r1, r8
  2bc3c8:	1c07      	adds	r7, r0, #0
  2bc3ca:	4658      	mov	r0, fp
  2bc3cc:	f7c2 eede 	blx	27f18c <_stack+0x1ff18c>
  2bc3d0:	1c01      	adds	r1, r0, #0
  2bc3d2:	1c38      	adds	r0, r7, #0
  2bc3d4:	f7c2 ee02 	blx	27efdc <_stack+0x1fefdc>
  2bc3d8:	4680      	mov	r8, r0
  2bc3da:	9812      	ldr	r0, [sp, #72]
  2bc3dc:	9913      	ldr	r1, [sp, #76]
  2bc3de:	f7c2 ebe2 	blx	27eba4 <_stack+0x1feba4>
  2bc3e2:	1c07      	adds	r7, r0, #0
  2bc3e4:	980a      	ldr	r0, [sp, #40]
  2bc3e6:	990b      	ldr	r1, [sp, #44]
  2bc3e8:	f7c2 ebdc 	blx	27eba4 <_stack+0x1feba4>
  2bc3ec:	1c01      	adds	r1, r0, #0
  2bc3ee:	1c38      	adds	r0, r7, #0
  2bc3f0:	f7c2 eecc 	blx	27f18c <_stack+0x1ff18c>
  2bc3f4:	1c01      	adds	r1, r0, #0
  2bc3f6:	4640      	mov	r0, r8
  2bc3f8:	f7c2 ee5c 	blx	27f0b4 <_stack+0x1ff0b4>
  2bc3fc:	4996      	ldr	r1, [pc, #600]	(2bc658 <_ZNK7MiniMap18_calculateXYOffsetERKN6glitch4core8vector3dIfEERKNS1_4rectIiEEbb+0x5ac>)
  2bc3fe:	1c07      	adds	r7, r0, #0
  2bc400:	f7c2 ebee 	blx	27ebe0 <_stack+0x1febe0>
  2bc404:	2800      	cmp	r0, #0
  2bc406:	d100      	bne.n	2bc40a <_ZNK7MiniMap18_calculateXYOffsetERKN6glitch4core8vector3dIfEERKNS1_4rectIiEEbb+0x35e>
  2bc408:	e0bf      	b.n	2bc58a <_ZNK7MiniMap18_calculateXYOffsetERKN6glitch4core8vector3dIfEERKNS1_4rectIiEEbb+0x4de>
  2bc40a:	4f93      	ldr	r7, [pc, #588]	(2bc658 <_ZNK7MiniMap18_calculateXYOffsetERKN6glitch4core8vector3dIfEERKNS1_4rectIiEEbb+0x5ac>)
  2bc40c:	1c38      	adds	r0, r7, #0
  2bc40e:	f7c2 ea62 	blx	27e8d4 <_stack+0x1fe8d4>
  2bc412:	ab18      	add	r3, sp, #96
  2bc414:	4698      	mov	r8, r3
  2bc416:	9b21      	ldr	r3, [sp, #132]
  2bc418:	1c07      	adds	r7, r0, #0
  2bc41a:	4640      	mov	r0, r8
  2bc41c:	9318      	str	r3, [sp, #96]
  2bc41e:	6863      	ldr	r3, [r4, #4]
  2bc420:	a915      	add	r1, sp, #84
  2bc422:	6043      	str	r3, [r0, #4]
  2bc424:	68a3      	ldr	r3, [r4, #8]
  2bc426:	2400      	movs	r4, #0
  2bc428:	604c      	str	r4, [r1, #4]
  2bc42a:	6083      	str	r3, [r0, #8]
  2bc42c:	608c      	str	r4, [r1, #8]
  2bc42e:	9415      	str	r4, [sp, #84]
  2bc430:	f7ff fe08 	bl	2bc044 <_ZN6glitch4core8vector3dIfE10rotateXYByEdRKS2_.clone.0>
  2bc434:	9918      	ldr	r1, [sp, #96]
  2bc436:	9804      	ldr	r0, [sp, #16]
  2bc438:	f7c2 eea8 	blx	27f18c <_stack+0x1ff18c>
  2bc43c:	4642      	mov	r2, r8
  2bc43e:	6851      	ldr	r1, [r2, #4]
  2bc440:	4681      	mov	r9, r0
  2bc442:	9802      	ldr	r0, [sp, #8]
  2bc444:	f7c2 eea2 	blx	27f18c <_stack+0x1ff18c>
  2bc448:	1c01      	adds	r1, r0, #0
  2bc44a:	4648      	mov	r0, r9
  2bc44c:	f7c2 edc6 	blx	27efdc <_stack+0x1fefdc>
  2bc450:	4643      	mov	r3, r8
  2bc452:	4681      	mov	r9, r0
  2bc454:	1c21      	adds	r1, r4, #0
  2bc456:	6898      	ldr	r0, [r3, #8]
  2bc458:	f7c2 ee98 	blx	27f18c <_stack+0x1ff18c>
  2bc45c:	1c01      	adds	r1, r0, #0
  2bc45e:	4648      	mov	r0, r9
  2bc460:	f7c2 edbc 	blx	27efdc <_stack+0x1fefdc>
  2bc464:	1c21      	adds	r1, r4, #0
  2bc466:	f7c2 e9e8 	blx	27e838 <_stack+0x1fe838>
  2bc46a:	2800      	cmp	r0, #0
  2bc46c:	d003      	beq.n	2bc476 <_ZNK7MiniMap18_calculateXYOffsetERKN6glitch4core8vector3dIfEERKNS1_4rectIiEEbb+0x3ca>
  2bc46e:	2180      	movs	r1, #128
  2bc470:	0609      	lsls	r1, r1, #24
  2bc472:	1879      	adds	r1, r7, r1
  2bc474:	1c0f      	adds	r7, r1, #0
  2bc476:	9910      	ldr	r1, [sp, #64]
  2bc478:	980e      	ldr	r0, [sp, #56]
  2bc47a:	f7c2 ee1c 	blx	27f0b4 <_stack+0x1ff0b4>
  2bc47e:	990f      	ldr	r1, [sp, #60]
  2bc480:	f7c2 ee84 	blx	27f18c <_stack+0x1ff18c>
  2bc484:	4652      	mov	r2, sl
  2bc486:	6813      	ldr	r3, [r2, #0]
  2bc488:	1c04      	adds	r4, r0, #0
  2bc48a:	6890      	ldr	r0, [r2, #8]
  2bc48c:	1ac0      	subs	r0, r0, r3
  2bc48e:	f7c2 ec80 	blx	27ed90 <_stack+0x1fed90>
  2bc492:	21fc      	movs	r1, #252
  2bc494:	0589      	lsls	r1, r1, #22
  2bc496:	f7c2 ee7a 	blx	27f18c <_stack+0x1ff18c>
  2bc49a:	1c01      	adds	r1, r0, #0
  2bc49c:	f7c2 ee76 	blx	27f18c <_stack+0x1ff18c>
  2bc4a0:	4653      	mov	r3, sl
  2bc4a2:	4680      	mov	r8, r0
  2bc4a4:	68d8      	ldr	r0, [r3, #12]
  2bc4a6:	685b      	ldr	r3, [r3, #4]
  2bc4a8:	1ac0      	subs	r0, r0, r3
  2bc4aa:	f7c2 ec72 	blx	27ed90 <_stack+0x1fed90>
  2bc4ae:	21fc      	movs	r1, #252
  2bc4b0:	0589      	lsls	r1, r1, #22
  2bc4b2:	f7c2 ee6c 	blx	27f18c <_stack+0x1ff18c>
  2bc4b6:	1c01      	adds	r1, r0, #0
  2bc4b8:	f7c2 ee68 	blx	27f18c <_stack+0x1ff18c>
  2bc4bc:	1c01      	adds	r1, r0, #0
  2bc4be:	4640      	mov	r0, r8
  2bc4c0:	f7c2 ed8c 	blx	27efdc <_stack+0x1fefdc>
  2bc4c4:	f7c2 e8f8 	blx	27e6b8 <_stack+0x1fe6b8>
  2bc4c8:	f7c2 ea64 	blx	27e994 <_stack+0x1fe994>
  2bc4cc:	f7c2 ec60 	blx	27ed90 <_stack+0x1fed90>
  2bc4d0:	1c01      	adds	r1, r0, #0
  2bc4d2:	1c20      	adds	r0, r4, #0
  2bc4d4:	f7c2 eb84 	blx	27ebe0 <_stack+0x1febe0>
  2bc4d8:	2800      	cmp	r0, #0
  2bc4da:	d040      	beq.n	2bc55e <_ZNK7MiniMap18_calculateXYOffsetERKN6glitch4core8vector3dIfEERKNS1_4rectIiEEbb+0x4b2>
  2bc4dc:	a826      	add	r0, sp, #152
  2bc4de:	2100      	movs	r1, #0
  2bc4e0:	4682      	mov	sl, r0
  2bc4e2:	4688      	mov	r8, r1
  2bc4e4:	6044      	str	r4, [r0, #4]
  2bc4e6:	9126      	str	r1, [sp, #152]
  2bc4e8:	1c38      	adds	r0, r7, #0
  2bc4ea:	495c      	ldr	r1, [pc, #368]	(2bc65c <_ZNK7MiniMap18_calculateXYOffsetERKN6glitch4core8vector3dIfEERKNS1_4rectIiEEbb+0x5b0>)
  2bc4ec:	f7c2 ed76 	blx	27efdc <_stack+0x1fefdc>
  2bc4f0:	495b      	ldr	r1, [pc, #364]	(2bc660 <_ZNK7MiniMap18_calculateXYOffsetERKN6glitch4core8vector3dIfEERKNS1_4rectIiEEbb+0x5b4>)
  2bc4f2:	f7c2 ee4c 	blx	27f18c <_stack+0x1ff18c>
  2bc4f6:	f7c2 ebf2 	blx	27ecdc <_stack+0x1fecdc>
  2bc4fa:	1c02      	adds	r2, r0, #0
  2bc4fc:	1c0b      	adds	r3, r1, #0
  2bc4fe:	4640      	mov	r0, r8
  2bc500:	a924      	add	r1, sp, #144
  2bc502:	6048      	str	r0, [r1, #4]
  2bc504:	9024      	str	r0, [sp, #144]
  2bc506:	4650      	mov	r0, sl
  2bc508:	9100      	str	r1, [sp, #0]
  2bc50a:	f7ff fa65 	bl	2bb9d8 <_ZN6glitch4core8vector2dIfE8rotateByEdRKS2_>
  2bc50e:	9909      	ldr	r1, [sp, #36]
  2bc510:	9826      	ldr	r0, [sp, #152]
  2bc512:	0fcc      	lsrs	r4, r1, #31
  2bc514:	1864      	adds	r4, r4, r1
  2bc516:	f7c2 ea3e 	blx	27e994 <_stack+0x1fe994>
  2bc51a:	9a0d      	ldr	r2, [sp, #52]
  2bc51c:	1064      	asrs	r4, r4, #1
  2bc51e:	1824      	adds	r4, r4, r0
  2bc520:	0fd3      	lsrs	r3, r2, #31
  2bc522:	189b      	adds	r3, r3, r2
  2bc524:	105b      	asrs	r3, r3, #1
  2bc526:	6034      	str	r4, [r6, #0]
  2bc528:	4698      	mov	r8, r3
  2bc52a:	4653      	mov	r3, sl
  2bc52c:	6858      	ldr	r0, [r3, #4]
  2bc52e:	f7c2 ea32 	blx	27e994 <_stack+0x1fe994>
  2bc532:	4440      	add	r0, r8
  2bc534:	6070      	str	r0, [r6, #4]
  2bc536:	6eab      	ldr	r3, [r5, #104]
  2bc538:	429c      	cmp	r4, r3
  2bc53a:	dd10      	ble.n	2bc55e <_ZNK7MiniMap18_calculateXYOffsetERKN6glitch4core8vector3dIfEERKNS1_4rectIiEEbb+0x4b2>
  2bc53c:	9909      	ldr	r1, [sp, #36]
  2bc53e:	1aca      	subs	r2, r1, r3
  2bc540:	4294      	cmp	r4, r2
  2bc542:	da0c      	bge.n	2bc55e <_ZNK7MiniMap18_calculateXYOffsetERKN6glitch4core8vector3dIfEERKNS1_4rectIiEEbb+0x4b2>
  2bc544:	4298      	cmp	r0, r3
  2bc546:	dd0a      	ble.n	2bc55e <_ZNK7MiniMap18_calculateXYOffsetERKN6glitch4core8vector3dIfEERKNS1_4rectIiEEbb+0x4b2>
  2bc548:	9a0d      	ldr	r2, [sp, #52]
  2bc54a:	1ad3      	subs	r3, r2, r3
  2bc54c:	4298      	cmp	r0, r3
  2bc54e:	da06      	bge.n	2bc55e <_ZNK7MiniMap18_calculateXYOffsetERKN6glitch4core8vector3dIfEERKNS1_4rectIiEEbb+0x4b2>
  2bc550:	9b08      	ldr	r3, [sp, #32]
  2bc552:	9907      	ldr	r1, [sp, #28]
  2bc554:	18e4      	adds	r4, r4, r3
  2bc556:	1840      	adds	r0, r0, r1
  2bc558:	6034      	str	r4, [r6, #0]
  2bc55a:	6070      	str	r0, [r6, #4]
  2bc55c:	e65a      	b.n	2bc214 <_ZNK7MiniMap18_calculateXYOffsetERKN6glitch4core8vector3dIfEERKNS1_4rectIiEEbb+0x168>
  2bc55e:	9a11      	ldr	r2, [sp, #68]
  2bc560:	2a00      	cmp	r2, #0
  2bc562:	d100      	bne.n	2bc566 <_ZNK7MiniMap18_calculateXYOffsetERKN6glitch4core8vector3dIfEERKNS1_4rectIiEEbb+0x4ba>
  2bc564:	e6e3      	b.n	2bc32e <_ZNK7MiniMap18_calculateXYOffsetERKN6glitch4core8vector3dIfEERKNS1_4rectIiEEbb+0x282>
  2bc566:	2301      	movs	r3, #1
  2bc568:	425b      	negs	r3, r3
  2bc56a:	6033      	str	r3, [r6, #0]
  2bc56c:	6073      	str	r3, [r6, #4]
  2bc56e:	e651      	b.n	2bc214 <_ZNK7MiniMap18_calculateXYOffsetERKN6glitch4core8vector3dIfEERKNS1_4rectIiEEbb+0x168>
  2bc570:	1c38      	adds	r0, r7, #0
  2bc572:	493c      	ldr	r1, [pc, #240]	(2bc664 <_ZNK7MiniMap18_calculateXYOffsetERKN6glitch4core8vector3dIfEERKNS1_4rectIiEEbb+0x5b8>)
  2bc574:	f7c2 e804 	blx	27e580 <_stack+0x1fe580>
  2bc578:	2800      	cmp	r0, #0
  2bc57a:	d011      	beq.n	2bc5a0 <_ZNK7MiniMap18_calculateXYOffsetERKN6glitch4core8vector3dIfEERKNS1_4rectIiEEbb+0x4f4>
  2bc57c:	6eac      	ldr	r4, [r5, #104]
  2bc57e:	9a09      	ldr	r2, [sp, #36]
  2bc580:	1b14      	subs	r4, r2, r4
  2bc582:	6034      	str	r4, [r6, #0]
  2bc584:	6eab      	ldr	r3, [r5, #104]
  2bc586:	6073      	str	r3, [r6, #4]
  2bc588:	e6df      	b.n	2bc34a <_ZNK7MiniMap18_calculateXYOffsetERKN6glitch4core8vector3dIfEERKNS1_4rectIiEEbb+0x29e>
  2bc58a:	21fe      	movs	r1, #254
  2bc58c:	1c38      	adds	r0, r7, #0
  2bc58e:	0589      	lsls	r1, r1, #22
  2bc590:	f7c2 eb26 	blx	27ebe0 <_stack+0x1febe0>
  2bc594:	2800      	cmp	r0, #0
  2bc596:	d000      	beq.n	2bc59a <_ZNK7MiniMap18_calculateXYOffsetERKN6glitch4core8vector3dIfEERKNS1_4rectIiEEbb+0x4ee>
  2bc598:	e738      	b.n	2bc40c <_ZNK7MiniMap18_calculateXYOffsetERKN6glitch4core8vector3dIfEERKNS1_4rectIiEEbb+0x360>
  2bc59a:	27fe      	movs	r7, #254
  2bc59c:	05bf      	lsls	r7, r7, #22
  2bc59e:	e735      	b.n	2bc40c <_ZNK7MiniMap18_calculateXYOffsetERKN6glitch4core8vector3dIfEERKNS1_4rectIiEEbb+0x360>
  2bc5a0:	1c38      	adds	r0, r7, #0
  2bc5a2:	4931      	ldr	r1, [pc, #196]	(2bc668 <_ZNK7MiniMap18_calculateXYOffsetERKN6glitch4core8vector3dIfEERKNS1_4rectIiEEbb+0x5bc>)
  2bc5a4:	f7c1 efec 	blx	27e580 <_stack+0x1fe580>
  2bc5a8:	2800      	cmp	r0, #0
  2bc5aa:	d10e      	bne.n	2bc5ca <_ZNK7MiniMap18_calculateXYOffsetERKN6glitch4core8vector3dIfEERKNS1_4rectIiEEbb+0x51e>
  2bc5ac:	1c38      	adds	r0, r7, #0
  2bc5ae:	492f      	ldr	r1, [pc, #188]	(2bc66c <_ZNK7MiniMap18_calculateXYOffsetERKN6glitch4core8vector3dIfEERKNS1_4rectIiEEbb+0x5c0>)
  2bc5b0:	f7c1 efe6 	blx	27e580 <_stack+0x1fe580>
  2bc5b4:	2800      	cmp	r0, #0
  2bc5b6:	d012      	beq.n	2bc5de <_ZNK7MiniMap18_calculateXYOffsetERKN6glitch4core8vector3dIfEERKNS1_4rectIiEEbb+0x532>
  2bc5b8:	6eac      	ldr	r4, [r5, #104]
  2bc5ba:	9909      	ldr	r1, [sp, #36]
  2bc5bc:	9a0d      	ldr	r2, [sp, #52]
  2bc5be:	1b0c      	subs	r4, r1, r4
  2bc5c0:	6034      	str	r4, [r6, #0]
  2bc5c2:	6eab      	ldr	r3, [r5, #104]
  2bc5c4:	1ad3      	subs	r3, r2, r3
  2bc5c6:	6073      	str	r3, [r6, #4]
  2bc5c8:	e6bf      	b.n	2bc34a <_ZNK7MiniMap18_calculateXYOffsetERKN6glitch4core8vector3dIfEERKNS1_4rectIiEEbb+0x29e>
  2bc5ca:	6eac      	ldr	r4, [r5, #104]
  2bc5cc:	9b09      	ldr	r3, [sp, #36]
  2bc5ce:	980d      	ldr	r0, [sp, #52]
  2bc5d0:	1b1c      	subs	r4, r3, r4
  2bc5d2:	0fc3      	lsrs	r3, r0, #31
  2bc5d4:	181b      	adds	r3, r3, r0
  2bc5d6:	105b      	asrs	r3, r3, #1
  2bc5d8:	6034      	str	r4, [r6, #0]
  2bc5da:	6073      	str	r3, [r6, #4]
  2bc5dc:	e6b5      	b.n	2bc34a <_ZNK7MiniMap18_calculateXYOffsetERKN6glitch4core8vector3dIfEERKNS1_4rectIiEEbb+0x29e>
  2bc5de:	1c38      	adds	r0, r7, #0
  2bc5e0:	491e      	ldr	r1, [pc, #120]	(2bc65c <_ZNK7MiniMap18_calculateXYOffsetERKN6glitch4core8vector3dIfEERKNS1_4rectIiEEbb+0x5b0>)
  2bc5e2:	f7c1 efce 	blx	27e580 <_stack+0x1fe580>
  2bc5e6:	2800      	cmp	r0, #0
  2bc5e8:	d112      	bne.n	2bc610 <_ZNK7MiniMap18_calculateXYOffsetERKN6glitch4core8vector3dIfEERKNS1_4rectIiEEbb+0x564>
  2bc5ea:	1c38      	adds	r0, r7, #0
  2bc5ec:	4920      	ldr	r1, [pc, #128]	(2bc670 <_ZNK7MiniMap18_calculateXYOffsetERKN6glitch4core8vector3dIfEERKNS1_4rectIiEEbb+0x5c4>)
  2bc5ee:	f7c1 efc8 	blx	27e580 <_stack+0x1fe580>
  2bc5f2:	2800      	cmp	r0, #0
  2bc5f4:	d10c      	bne.n	2bc610 <_ZNK7MiniMap18_calculateXYOffsetERKN6glitch4core8vector3dIfEERKNS1_4rectIiEEbb+0x564>
  2bc5f6:	1c38      	adds	r0, r7, #0
  2bc5f8:	491e      	ldr	r1, [pc, #120]	(2bc674 <_ZNK7MiniMap18_calculateXYOffsetERKN6glitch4core8vector3dIfEERKNS1_4rectIiEEbb+0x5c8>)
  2bc5fa:	f7c1 efc2 	blx	27e580 <_stack+0x1fe580>
  2bc5fe:	2800      	cmp	r0, #0
  2bc600:	d010      	beq.n	2bc624 <_ZNK7MiniMap18_calculateXYOffsetERKN6glitch4core8vector3dIfEERKNS1_4rectIiEEbb+0x578>
  2bc602:	6eac      	ldr	r4, [r5, #104]
  2bc604:	990d      	ldr	r1, [sp, #52]
  2bc606:	6034      	str	r4, [r6, #0]
  2bc608:	6eab      	ldr	r3, [r5, #104]
  2bc60a:	1acb      	subs	r3, r1, r3
  2bc60c:	6073      	str	r3, [r6, #4]
  2bc60e:	e69c      	b.n	2bc34a <_ZNK7MiniMap18_calculateXYOffsetERKN6glitch4core8vector3dIfEERKNS1_4rectIiEEbb+0x29e>
  2bc610:	9b09      	ldr	r3, [sp, #36]
  2bc612:	0fdc      	lsrs	r4, r3, #31
  2bc614:	18e4      	adds	r4, r4, r3
  2bc616:	1064      	asrs	r4, r4, #1
  2bc618:	6034      	str	r4, [r6, #0]
  2bc61a:	6eab      	ldr	r3, [r5, #104]
  2bc61c:	980d      	ldr	r0, [sp, #52]
  2bc61e:	1ac3      	subs	r3, r0, r3
  2bc620:	6073      	str	r3, [r6, #4]
  2bc622:	e692      	b.n	2bc34a <_ZNK7MiniMap18_calculateXYOffsetERKN6glitch4core8vector3dIfEERKNS1_4rectIiEEbb+0x29e>
  2bc624:	1c38      	adds	r0, r7, #0
  2bc626:	4914      	ldr	r1, [pc, #80]	(2bc678 <_ZNK7MiniMap18_calculateXYOffsetERKN6glitch4core8vector3dIfEERKNS1_4rectIiEEbb+0x5cc>)
  2bc628:	f7c1 efaa 	blx	27e580 <_stack+0x1fe580>
  2bc62c:	2800      	cmp	r0, #0
  2bc62e:	d007      	beq.n	2bc640 <_ZNK7MiniMap18_calculateXYOffsetERKN6glitch4core8vector3dIfEERKNS1_4rectIiEEbb+0x594>
  2bc630:	9a0d      	ldr	r2, [sp, #52]
  2bc632:	6eac      	ldr	r4, [r5, #104]
  2bc634:	0fd3      	lsrs	r3, r2, #31
  2bc636:	189b      	adds	r3, r3, r2
  2bc638:	105b      	asrs	r3, r3, #1
  2bc63a:	6034      	str	r4, [r6, #0]
  2bc63c:	6073      	str	r3, [r6, #4]
  2bc63e:	e684      	b.n	2bc34a <_ZNK7MiniMap18_calculateXYOffsetERKN6glitch4core8vector3dIfEERKNS1_4rectIiEEbb+0x29e>
  2bc640:	1c38      	adds	r0, r7, #0
  2bc642:	490e      	ldr	r1, [pc, #56]	(2bc67c <_ZNK7MiniMap18_calculateXYOffsetERKN6glitch4core8vector3dIfEERKNS1_4rectIiEEbb+0x5d0>)
  2bc644:	f7c1 ef9c 	blx	27e580 <_stack+0x1fe580>
  2bc648:	2800      	cmp	r0, #0
  2bc64a:	d019      	beq.n	2bc680 <_ZNK7MiniMap18_calculateXYOffsetERKN6glitch4core8vector3dIfEERKNS1_4rectIiEEbb+0x5d4>
  2bc64c:	6eac      	ldr	r4, [r5, #104]
  2bc64e:	6034      	str	r4, [r6, #0]
  2bc650:	6eab      	ldr	r3, [r5, #104]
  2bc652:	6073      	str	r3, [r6, #4]
  2bc654:	e679      	b.n	2bc34a <_ZNK7MiniMap18_calculateXYOffsetERKN6glitch4core8vector3dIfEERKNS1_4rectIiEEbb+0x29e>
  2bc656:	46c0      	nop			(mov r8, r8)
  2bc658:	bf800000 	.word	0xbf800000
  2bc65c:	40490fdb 	.word	0x40490fdb
  2bc660:	42652ee0 	.word	0x42652ee0
  2bc664:	3f490fdb 	.word	0x3f490fdb
  2bc668:	3fc90fdb 	.word	0x3fc90fdb
  2bc66c:	4016cbe4 	.word	0x4016cbe4
  2bc670:	c0490fdb 	.word	0xc0490fdb
  2bc674:	c016cbe4 	.word	0xc016cbe4
  2bc678:	bfc90fdb 	.word	0xbfc90fdb
  2bc67c:	bf490fdb 	.word	0xbf490fdb
  2bc680:	1c38      	addmi	r0, r7, #0
  2bc682:	4954      	ldrpl	r1, [pc, #336]	(2bc7d4 <_ZNK7MiniMap18_calculateXYOffsetERKN6glitch4core8vector3dIfEERKNS1_4rectIiEEbb+0x728>)
  2bc684:	f7c2 e8d8 	blxmi	27e838 <_stack+0x1fe838>	; unpredictable branch in IT block
  2bc688:	2800      	cmpmi	r0, #0
  2bc68a:	d027      	beq.n	2bc6dc <_ZNK7MiniMap18_calculateXYOffsetERKN6glitch4core8vector3dIfEERKNS1_4rectIiEEbb+0x630>
  2bc68c:	1c38      	adds	r0, r7, #0
  2bc68e:	4952      	ldr	r1, [pc, #328]	(2bc7d8 <_ZNK7MiniMap18_calculateXYOffsetERKN6glitch4core8vector3dIfEERKNS1_4rectIiEEbb+0x72c>)
  2bc690:	f7c2 eaa6 	blx	27ebe0 <_stack+0x1febe0>
  2bc694:	2800      	cmp	r0, #0
  2bc696:	d021      	beq.n	2bc6dc <_ZNK7MiniMap18_calculateXYOffsetERKN6glitch4core8vector3dIfEERKNS1_4rectIiEEbb+0x630>
  2bc698:	6eab      	ldr	r3, [r5, #104]
  2bc69a:	9909      	ldr	r1, [sp, #36]
  2bc69c:	0058      	lsls	r0, r3, #1
  2bc69e:	1a08      	subs	r0, r1, r0
  2bc6a0:	4698      	mov	r8, r3
  2bc6a2:	f7c2 eb76 	blx	27ed90 <_stack+0x1fed90>
  2bc6a6:	494c      	ldr	r1, [pc, #304]	(2bc7d8 <_ZNK7MiniMap18_calculateXYOffsetERKN6glitch4core8vector3dIfEERKNS1_4rectIiEEbb+0x72c>)
  2bc6a8:	1c04      	adds	r4, r0, #0
  2bc6aa:	1c38      	adds	r0, r7, #0
  2bc6ac:	f7c2 ec96 	blx	27efdc <_stack+0x1fefdc>
  2bc6b0:	494a      	ldr	r1, [pc, #296]	(2bc7dc <_ZNK7MiniMap18_calculateXYOffsetERKN6glitch4core8vector3dIfEERKNS1_4rectIiEEbb+0x730>)
  2bc6b2:	f7c2 ed00 	blx	27f0b4 <_stack+0x1ff0b4>
  2bc6b6:	1c01      	adds	r1, r0, #0
  2bc6b8:	1c20      	adds	r0, r4, #0
  2bc6ba:	f7c2 ed68 	blx	27f18c <_stack+0x1ff18c>
  2bc6be:	1c04      	adds	r4, r0, #0
  2bc6c0:	4640      	mov	r0, r8
  2bc6c2:	f7c2 eb66 	blx	27ed90 <_stack+0x1fed90>
  2bc6c6:	1c01      	adds	r1, r0, #0
  2bc6c8:	1c20      	adds	r0, r4, #0
  2bc6ca:	f7c2 ec88 	blx	27efdc <_stack+0x1fefdc>
  2bc6ce:	f7c2 e962 	blx	27e994 <_stack+0x1fe994>
  2bc6d2:	6030      	str	r0, [r6, #0]
  2bc6d4:	6eab      	ldr	r3, [r5, #104]
  2bc6d6:	1c04      	adds	r4, r0, #0
  2bc6d8:	6073      	str	r3, [r6, #4]
  2bc6da:	e636      	b.n	2bc34a <_ZNK7MiniMap18_calculateXYOffsetERKN6glitch4core8vector3dIfEERKNS1_4rectIiEEbb+0x29e>
  2bc6dc:	1c38      	adds	r0, r7, #0
  2bc6de:	493e      	ldr	r1, [pc, #248]	(2bc7d8 <_ZNK7MiniMap18_calculateXYOffsetERKN6glitch4core8vector3dIfEERKNS1_4rectIiEEbb+0x72c>)
  2bc6e0:	f7c2 e8aa 	blx	27e838 <_stack+0x1fe838>
  2bc6e4:	2800      	cmp	r0, #0
  2bc6e6:	d027      	beq.n	2bc738 <_ZNK7MiniMap18_calculateXYOffsetERKN6glitch4core8vector3dIfEERKNS1_4rectIiEEbb+0x68c>
  2bc6e8:	1c38      	adds	r0, r7, #0
  2bc6ea:	493d      	ldr	r1, [pc, #244]	(2bc7e0 <_ZNK7MiniMap18_calculateXYOffsetERKN6glitch4core8vector3dIfEERKNS1_4rectIiEEbb+0x734>)
  2bc6ec:	f7c2 ea78 	blx	27ebe0 <_stack+0x1febe0>
  2bc6f0:	2800      	cmp	r0, #0
  2bc6f2:	d021      	beq.n	2bc738 <_ZNK7MiniMap18_calculateXYOffsetERKN6glitch4core8vector3dIfEERKNS1_4rectIiEEbb+0x68c>
  2bc6f4:	6eac      	ldr	r4, [r5, #104]
  2bc6f6:	9a09      	ldr	r2, [sp, #36]
  2bc6f8:	9b0d      	ldr	r3, [sp, #52]
  2bc6fa:	1b14      	subs	r4, r2, r4
  2bc6fc:	6034      	str	r4, [r6, #0]
  2bc6fe:	6ead      	ldr	r5, [r5, #104]
  2bc700:	0068      	lsls	r0, r5, #1
  2bc702:	1a18      	subs	r0, r3, r0
  2bc704:	f7c2 eb44 	blx	27ed90 <_stack+0x1fed90>
  2bc708:	4680      	mov	r8, r0
  2bc70a:	1c38      	adds	r0, r7, #0
  2bc70c:	4932      	ldr	r1, [pc, #200]	(2bc7d8 <_ZNK7MiniMap18_calculateXYOffsetERKN6glitch4core8vector3dIfEERKNS1_4rectIiEEbb+0x72c>)
  2bc70e:	f7c2 e8ca 	blx	27e8a4 <_stack+0x1fe8a4>
  2bc712:	4932      	ldr	r1, [pc, #200]	(2bc7dc <_ZNK7MiniMap18_calculateXYOffsetERKN6glitch4core8vector3dIfEERKNS1_4rectIiEEbb+0x730>)
  2bc714:	f7c2 ecce 	blx	27f0b4 <_stack+0x1ff0b4>
  2bc718:	1c01      	adds	r1, r0, #0
  2bc71a:	4640      	mov	r0, r8
  2bc71c:	f7c2 ed36 	blx	27f18c <_stack+0x1ff18c>
  2bc720:	1c07      	adds	r7, r0, #0
  2bc722:	1c28      	adds	r0, r5, #0
  2bc724:	f7c2 eb34 	blx	27ed90 <_stack+0x1fed90>
  2bc728:	1c01      	adds	r1, r0, #0
  2bc72a:	1c38      	adds	r0, r7, #0
  2bc72c:	f7c2 ec56 	blx	27efdc <_stack+0x1fefdc>
  2bc730:	f7c2 e930 	blx	27e994 <_stack+0x1fe994>
  2bc734:	6070      	str	r0, [r6, #4]
  2bc736:	e608      	b.n	2bc34a <_ZNK7MiniMap18_calculateXYOffsetERKN6glitch4core8vector3dIfEERKNS1_4rectIiEEbb+0x29e>
  2bc738:	1c38      	adds	r0, r7, #0
  2bc73a:	4929      	ldr	r1, [pc, #164]	(2bc7e0 <_ZNK7MiniMap18_calculateXYOffsetERKN6glitch4core8vector3dIfEERKNS1_4rectIiEEbb+0x734>)
  2bc73c:	f7c2 e87c 	blx	27e838 <_stack+0x1fe838>
  2bc740:	2800      	cmp	r0, #0
  2bc742:	d112      	bne.n	2bc76a <_ZNK7MiniMap18_calculateXYOffsetERKN6glitch4core8vector3dIfEERKNS1_4rectIiEEbb+0x6be>
  2bc744:	1c38      	adds	r0, r7, #0
  2bc746:	4927      	ldr	r1, [pc, #156]	(2bc7e4 <_ZNK7MiniMap18_calculateXYOffsetERKN6glitch4core8vector3dIfEERKNS1_4rectIiEEbb+0x738>)
  2bc748:	f7c2 ea4a 	blx	27ebe0 <_stack+0x1febe0>
  2bc74c:	2800      	cmp	r0, #0
  2bc74e:	d10c      	bne.n	2bc76a <_ZNK7MiniMap18_calculateXYOffsetERKN6glitch4core8vector3dIfEERKNS1_4rectIiEEbb+0x6be>
  2bc750:	6eac      	ldr	r4, [r5, #104]
  2bc752:	990d      	ldr	r1, [sp, #52]
  2bc754:	6034      	str	r4, [r6, #0]
  2bc756:	6ead      	ldr	r5, [r5, #104]
  2bc758:	0068      	lsls	r0, r5, #1
  2bc75a:	1a08      	subs	r0, r1, r0
  2bc75c:	f7c2 eb18 	blx	27ed90 <_stack+0x1fed90>
  2bc760:	2280      	movs	r2, #128
  2bc762:	0612      	lsls	r2, r2, #24
  2bc764:	4680      	mov	r8, r0
  2bc766:	18b8      	adds	r0, r7, r2
  2bc768:	e7d0      	b.n	2bc70c <_ZNK7MiniMap18_calculateXYOffsetERKN6glitch4core8vector3dIfEERKNS1_4rectIiEEbb+0x660>
  2bc76a:	1c38      	adds	r0, r7, #0
  2bc76c:	2100      	movs	r1, #0
  2bc76e:	f7c2 ea38 	blx	27ebe0 <_stack+0x1febe0>
  2bc772:	2800      	cmp	r0, #0
  2bc774:	d022      	beq.n	2bc7bc <_ZNK7MiniMap18_calculateXYOffsetERKN6glitch4core8vector3dIfEERKNS1_4rectIiEEbb+0x710>
  2bc776:	2180      	movs	r1, #128
  2bc778:	0609      	lsls	r1, r1, #24
  2bc77a:	1878      	adds	r0, r7, r1
  2bc77c:	4918      	ldr	r1, [pc, #96]	(2bc7e0 <_ZNK7MiniMap18_calculateXYOffsetERKN6glitch4core8vector3dIfEERKNS1_4rectIiEEbb+0x734>)
  2bc77e:	f7c2 e892 	blx	27e8a4 <_stack+0x1fe8a4>
  2bc782:	1c07      	adds	r7, r0, #0
  2bc784:	6eaa      	ldr	r2, [r5, #104]
  2bc786:	9b09      	ldr	r3, [sp, #36]
  2bc788:	0050      	lsls	r0, r2, #1
  2bc78a:	1a18      	subs	r0, r3, r0
  2bc78c:	4690      	mov	r8, r2
  2bc78e:	f7c2 eb00 	blx	27ed90 <_stack+0x1fed90>
  2bc792:	4912      	ldr	r1, [pc, #72]	(2bc7dc <_ZNK7MiniMap18_calculateXYOffsetERKN6glitch4core8vector3dIfEERKNS1_4rectIiEEbb+0x730>)
  2bc794:	1c04      	adds	r4, r0, #0
  2bc796:	1c38      	adds	r0, r7, #0
  2bc798:	f7c2 ec8c 	blx	27f0b4 <_stack+0x1ff0b4>
  2bc79c:	1c01      	adds	r1, r0, #0
  2bc79e:	1c20      	adds	r0, r4, #0
  2bc7a0:	f7c2 ecf4 	blx	27f18c <_stack+0x1ff18c>
  2bc7a4:	1c04      	adds	r4, r0, #0
  2bc7a6:	4640      	mov	r0, r8
  2bc7a8:	f7c2 eaf2 	blx	27ed90 <_stack+0x1fed90>
  2bc7ac:	1c01      	adds	r1, r0, #0
  2bc7ae:	1c20      	adds	r0, r4, #0
  2bc7b0:	f7c2 ec14 	blx	27efdc <_stack+0x1fefdc>
  2bc7b4:	f7c2 e8ee 	blx	27e994 <_stack+0x1fe994>
  2bc7b8:	1c04      	adds	r4, r0, #0
  2bc7ba:	e72d      	b.n	2bc618 <_ZNK7MiniMap18_calculateXYOffsetERKN6glitch4core8vector3dIfEERKNS1_4rectIiEEbb+0x56c>
  2bc7bc:	1c38      	adds	r0, r7, #0
  2bc7be:	490a      	ldr	r1, [pc, #40]	(2bc7e8 <_ZNK7MiniMap18_calculateXYOffsetERKN6glitch4core8vector3dIfEERKNS1_4rectIiEEbb+0x73c>)
  2bc7c0:	f7c2 e870 	blx	27e8a4 <_stack+0x1fe8a4>
  2bc7c4:	4904      	ldr	r1, [pc, #16]	(2bc7d8 <_ZNK7MiniMap18_calculateXYOffsetERKN6glitch4core8vector3dIfEERKNS1_4rectIiEEbb+0x72c>)
  2bc7c6:	f7c2 e86e 	blx	27e8a4 <_stack+0x1fe8a4>
  2bc7ca:	2780      	movs	r7, #128
  2bc7cc:	063f      	lsls	r7, r7, #24
  2bc7ce:	183f      	adds	r7, r7, r0
  2bc7d0:	e7d8      	b.n	2bc784 <_ZNK7MiniMap18_calculateXYOffsetERKN6glitch4core8vector3dIfEERKNS1_4rectIiEEbb+0x6d8>
  2bc7d2:	46c0      	nop			(mov r8, r8)
  2bc7d4:	bf490fdb 	.word	0xbf490fdb
  2bc7d8:	3f490fdb 	.word	0x3f490fdb
  2bc7dc:	3fc90fdb 	.word	0x3fc90fdb
  2bc7e0:	4016cbe4 	.word	0x4016cbe4
  2bc7e4:	c016cbe4 	.word	0xc016cbe4
  2bc7e8:	40490fdb 	.word	0x40490fdb
