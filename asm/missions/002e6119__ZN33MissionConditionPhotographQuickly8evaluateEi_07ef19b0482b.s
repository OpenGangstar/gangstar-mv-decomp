/* _ZN33MissionConditionPhotographQuickly8evaluateEi
 * MissionConditionPhotographQuickly::evaluate(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58687
 * Address: 0x002e6119  Size: 0x10c
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:MissionConditionPhotographQuickly
 * Source file candidate: MissionConditionPhotographQuickly.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58687
 * Status: analysis listing
 */

002e6118 <_ZN33MissionConditionPhotographQuickly8evaluateEi>:
  2e6118:	b5f0      	push	{r4, r5, r6, r7, lr}
  2e611a:	465f      	mov	r7, fp
  2e611c:	4656      	mov	r6, sl
  2e611e:	464d      	mov	r5, r9
  2e6120:	4644      	mov	r4, r8
  2e6122:	b4f0      	push	{r4, r5, r6, r7}
  2e6124:	4c37      	ldr	r4, [pc, #220]	(2e6204 <_ZN33MissionConditionPhotographQuickly8evaluateEi+0xec>)
  2e6126:	4f38      	ldr	r7, [pc, #224]	(2e6208 <_ZN33MissionConditionPhotographQuickly8evaluateEi+0xf0>)
  2e6128:	b089      	sub	sp, #36
  2e612a:	447c      	add	r4, pc
  2e612c:	59e3      	ldr	r3, [r4, r7]
  2e612e:	1c05      	adds	r5, r0, #0
  2e6130:	468a      	mov	sl, r1
  2e6132:	681b      	ldr	r3, [r3, #0]
  2e6134:	9307      	str	r3, [sp, #28]
  2e6136:	7a06      	ldrb	r6, [r0, #8]
  2e6138:	2e00      	cmp	r6, #0
  2e613a:	d107      	bne.n	2e614c <_ZN33MissionConditionPhotographQuickly8evaluateEi+0x34>
  2e613c:	4a33      	ldr	r2, [pc, #204]	(2e620c <_ZN33MissionConditionPhotographQuickly8evaluateEi+0xf4>)
  2e613e:	68c3      	ldr	r3, [r0, #12]
  2e6140:	58a1      	ldr	r1, [r4, r2]
  2e6142:	2224      	movs	r2, #36
  2e6144:	5c9a      	ldrb	r2, [r3, r2]
  2e6146:	568a      	ldrsb	r2, [r1, r2]
  2e6148:	2a08      	cmp	r2, #8
  2e614a:	d015      	beq.n	2e6178 <_ZN33MissionConditionPhotographQuickly8evaluateEi+0x60>
  2e614c:	686b      	ldr	r3, [r5, #4]
  2e614e:	4698      	mov	r8, r3
  2e6150:	2b00      	cmp	r3, #0
  2e6152:	dd04      	ble.n	2e615e <_ZN33MissionConditionPhotographQuickly8evaluateEi+0x46>
  2e6154:	4b2e      	ldr	r3, [pc, #184]	(2e6210 <_ZN33MissionConditionPhotographQuickly8evaluateEi+0xf8>)
  2e6156:	58e3      	ldr	r3, [r4, r3]
  2e6158:	781b      	ldrb	r3, [r3, #0]
  2e615a:	2b00      	cmp	r3, #0
  2e615c:	d021      	beq.n	2e61a2 <_ZN33MissionConditionPhotographQuickly8evaluateEi+0x8a>
  2e615e:	59e3      	ldr	r3, [r4, r7]
  2e6160:	9a07      	ldr	r2, [sp, #28]
  2e6162:	1c30      	adds	r0, r6, #0
  2e6164:	681b      	ldr	r3, [r3, #0]
  2e6166:	429a      	cmp	r2, r3
  2e6168:	d14a      	bne.n	2e6200 <_ZN33MissionConditionPhotographQuickly8evaluateEi+0xe8>
  2e616a:	b009      	add	sp, #36
  2e616c:	bc3c      	pop	{r2, r3, r4, r5}
  2e616e:	4690      	mov	r8, r2
  2e6170:	4699      	mov	r9, r3
  2e6172:	46a2      	mov	sl, r4
  2e6174:	46ab      	mov	fp, r5
  2e6176:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2e6178:	4a26      	ldr	r2, [pc, #152]	(2e6214 <_ZN33MissionConditionPhotographQuickly8evaluateEi+0xfc>)
  2e617a:	589b      	ldr	r3, [r3, r2]
  2e617c:	03da      	lsls	r2, r3, #15
  2e617e:	d5e5      	bpl.n	2e614c <_ZN33MissionConditionPhotographQuickly8evaluateEi+0x34>
  2e6180:	2301      	movs	r3, #1
  2e6182:	7203      	strb	r3, [r0, #8]
  2e6184:	4b24      	ldr	r3, [pc, #144]	(2e6218 <_ZN33MissionConditionPhotographQuickly8evaluateEi+0x100>)
  2e6186:	58e3      	ldr	r3, [r4, r3]
  2e6188:	6818      	ldr	r0, [r3, #0]
  2e618a:	f041 ff89 	bl	3280a0 <_ZN6Player17clearPhotoTargetsEv>
  2e618e:	f06f fea5 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  2e6192:	2110      	movs	r1, #16
  2e6194:	2200      	movs	r2, #0
  2e6196:	2300      	movs	r3, #0
  2e6198:	f06e fe36 	bl	354e08 <_ZN11MenuManager7setTextENS_5eTextEPKcPi>
  2e619c:	606e      	str	r6, [r5, #4]
  2e619e:	7a2e      	ldrb	r6, [r5, #8]
  2e61a0:	e7dd      	b.n	2e615e <_ZN33MissionConditionPhotographQuickly8evaluateEi+0x46>
  2e61a2:	4b1e      	ldr	r3, [pc, #120]	(2e621c <_ZN33MissionConditionPhotographQuickly8evaluateEi+0x104>)
  2e61a4:	491e      	ldr	r1, [pc, #120]	(2e6220 <_ZN33MissionConditionPhotographQuickly8evaluateEi+0x108>)
  2e61a6:	4640      	mov	r0, r8
  2e61a8:	191b      	adds	r3, r3, r4
  2e61aa:	4699      	mov	r9, r3
  2e61ac:	f798 eb26 	blx	27e7fc <_stack+0x1fe7fc>
  2e61b0:	21fa      	movs	r1, #250
  2e61b2:	4683      	mov	fp, r0
  2e61b4:	0089      	lsls	r1, r1, #2
  2e61b6:	4640      	mov	r0, r8
  2e61b8:	f798 eb20 	blx	27e7fc <_stack+0x1fe7fc>
  2e61bc:	213c      	movs	r1, #60
  2e61be:	f798 edb8 	blx	27ed30 <_stack+0x1fed30>
  2e61c2:	9103      	str	r1, [sp, #12]
  2e61c4:	21fa      	movs	r1, #250
  2e61c6:	4640      	mov	r0, r8
  2e61c8:	0089      	lsls	r1, r1, #2
  2e61ca:	f798 edb2 	blx	27ed30 <_stack+0x1fed30>
  2e61ce:	1c08      	adds	r0, r1, #0
  2e61d0:	210a      	movs	r1, #10
  2e61d2:	f798 eb14 	blx	27e7fc <_stack+0x1fe7fc>
  2e61d6:	ae04      	add	r6, sp, #16
  2e61d8:	4649      	mov	r1, r9
  2e61da:	465a      	mov	r2, fp
  2e61dc:	9b03      	ldr	r3, [sp, #12]
  2e61de:	9000      	str	r0, [sp, #0]
  2e61e0:	1c30      	adds	r0, r6, #0
  2e61e2:	f798 ee7e 	blx	27eee0 <_stack+0x1feee0>
  2e61e6:	f06f fe79 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  2e61ea:	1c32      	adds	r2, r6, #0
  2e61ec:	2300      	movs	r3, #0
  2e61ee:	2110      	movs	r1, #16
  2e61f0:	f06e fe0a 	bl	354e08 <_ZN11MenuManager7setTextENS_5eTextEPKcPi>
  2e61f4:	686b      	ldr	r3, [r5, #4]
  2e61f6:	4652      	mov	r2, sl
  2e61f8:	2601      	movs	r6, #1
  2e61fa:	1a9b      	subs	r3, r3, r2
  2e61fc:	606b      	str	r3, [r5, #4]
  2e61fe:	e7ae      	b.n	2e615e <_ZN33MissionConditionPhotographQuickly8evaluateEi+0x46>
  2e6200:	f798 eb26 	blx	27e850 <_stack+0x1fe850>
  2e6204:	0038da5a 	.word	0x0038da5a
  2e6208:	00002ec8 	.word	0x00002ec8
  2e620c:	000005a4 	.word	0x000005a4
  2e6210:	00000b18 	.word	0x00000b18
  2e6214:	000006fc 	.word	0x000006fc
  2e6218:	00002844 	.word	0x00002844
  2e621c:	fff47ee4 	.word	0xfff47ee4
  2e6220:	0000ea60 	.word	0x0000ea60
