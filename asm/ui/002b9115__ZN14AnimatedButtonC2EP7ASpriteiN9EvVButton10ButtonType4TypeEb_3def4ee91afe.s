/* _ZN14AnimatedButtonC2EP7ASpriteiN9EvVButton10ButtonType4TypeEb
 * AnimatedButton::AnimatedButton(ASprite*, int, EvVButton::ButtonType::Type, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49232
 * Address: 0x002b9115  Size: 0x104
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:AnimatedButton
 * Source file candidate: AnimatedButton.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49232
 * Status: analysis listing
 */

002b9114 <_ZN14AnimatedButtonC2EP7ASpriteiN9EvVButton10ButtonType4TypeEb>:
  2b9114:	b5f0      	push	{r4, r5, r6, r7, lr}
  2b9116:	4657      	mov	r7, sl
  2b9118:	4646      	mov	r6, r8
  2b911a:	b4c0      	push	{r6, r7}
  2b911c:	b083      	sub	sp, #12
  2b911e:	1c16      	adds	r6, r2, #0
  2b9120:	aa0a      	add	r2, sp, #40
  2b9122:	7812      	ldrb	r2, [r2, #0]
  2b9124:	4d39      	ldr	r5, [pc, #228]	(2b920c <_ZN14AnimatedButtonC2EP7ASpriteiN9EvVButton10ButtonType4TypeEb+0xf8>)
  2b9126:	1c04      	adds	r4, r0, #0
  2b9128:	9200      	str	r2, [sp, #0]
  2b912a:	1c32      	adds	r2, r6, #0
  2b912c:	1c0f      	adds	r7, r1, #0
  2b912e:	f006 fd9b 	bl	2bfc68 <_ZN13VirtualButtonC2EP7ASpriteiN9EvVButton10ButtonType4TypeEb>
  2b9132:	4b37      	ldr	r3, [pc, #220]	(2b9210 <_ZN14AnimatedButtonC2EP7ASpriteiN9EvVButton10ButtonType4TypeEb+0xfc>)
  2b9134:	447d      	add	r5, pc
  2b9136:	4937      	ldr	r1, [pc, #220]	(2b9214 <_ZN14AnimatedButtonC2EP7ASpriteiN9EvVButton10ButtonType4TypeEb+0x100>)
  2b9138:	58eb      	ldr	r3, [r5, r3]
  2b913a:	202c      	movs	r0, #44
  2b913c:	1869      	adds	r1, r5, r1
  2b913e:	1c1a      	adds	r2, r3, #0
  2b9140:	3208      	adds	r2, #8
  2b9142:	6022      	str	r2, [r4, #0]
  2b9144:	3370      	adds	r3, #112
  2b9146:	324c      	adds	r2, #76
  2b9148:	6062      	str	r2, [r4, #4]
  2b914a:	60a3      	str	r3, [r4, #8]
  2b914c:	2211      	movs	r2, #17
  2b914e:	2301      	movs	r3, #1
  2b9150:	f7c8 f9e6 	bl	281520 <_Z11CustomAllocjPKcii>
  2b9154:	1c05      	adds	r5, r0, #0
  2b9156:	f0a9 ff73 	bl	363040 <_ZN10AnimObjectC1Ev>
  2b915a:	65e5      	str	r5, [r4, #92]
  2b915c:	62af      	str	r7, [r5, #40]
  2b915e:	6de0      	ldr	r0, [r4, #92]
  2b9160:	1c31      	adds	r1, r6, #0
  2b9162:	f0a9 ffc3 	bl	3630ec <_ZN10AnimObject7SetAnimEi>
  2b9166:	1c31      	adds	r1, r6, #0
  2b9168:	2200      	movs	r2, #0
  2b916a:	6ae0      	ldr	r0, [r4, #44]
  2b916c:	f0aa fa60 	bl	363630 <_ZNK7ASprite18GetFrameFromAFrameEii>
  2b9170:	1c01      	adds	r1, r0, #0
  2b9172:	6ae0      	ldr	r0, [r4, #44]
  2b9174:	f0aa f990 	bl	363498 <_ZNK7ASprite8GetFrameEi>
  2b9178:	1c03      	adds	r3, r0, #0
  2b917a:	7d59      	ldrb	r1, [r3, #21]
  2b917c:	7d1a      	ldrb	r2, [r3, #20]
  2b917e:	6ae0      	ldr	r0, [r4, #44]
  2b9180:	0209      	lsls	r1, r1, #8
  2b9182:	4311      	orrs	r1, r2
  2b9184:	0409      	lsls	r1, r1, #16
  2b9186:	1409      	asrs	r1, r1, #16
  2b9188:	f0aa f98e 	bl	3634a8 <_ZNK7ASprite10GetFModuleEi>
  2b918c:	1c05      	adds	r5, r0, #0
  2b918e:	7869      	ldrb	r1, [r5, #1]
  2b9190:	782b      	ldrb	r3, [r5, #0]
  2b9192:	6ae0      	ldr	r0, [r4, #44]
  2b9194:	0209      	lsls	r1, r1, #8
  2b9196:	4319      	orrs	r1, r3
  2b9198:	f0aa f98c 	bl	3634b4 <_ZNK7ASprite9GetModuleEi>
  2b919c:	1c06      	adds	r6, r0, #0
  2b919e:	78e8      	ldrb	r0, [r5, #3]
  2b91a0:	78ab      	ldrb	r3, [r5, #2]
  2b91a2:	0200      	lsls	r0, r0, #8
  2b91a4:	4318      	orrs	r0, r3
  2b91a6:	0400      	lsls	r0, r0, #16
  2b91a8:	1400      	asrs	r0, r0, #16
  2b91aa:	f7c5 edf2 	blx	27ed90 <_stack+0x1fed90>
  2b91ae:	1c07      	adds	r7, r0, #0
  2b91b0:	7968      	ldrb	r0, [r5, #5]
  2b91b2:	792b      	ldrb	r3, [r5, #4]
  2b91b4:	0200      	lsls	r0, r0, #8
  2b91b6:	4318      	orrs	r0, r3
  2b91b8:	0400      	lsls	r0, r0, #16
  2b91ba:	1400      	asrs	r0, r0, #16
  2b91bc:	f7c5 ede8 	blx	27ed90 <_stack+0x1fed90>
  2b91c0:	1c05      	adds	r5, r0, #0
  2b91c2:	79f0      	ldrb	r0, [r6, #7]
  2b91c4:	79b3      	ldrb	r3, [r6, #6]
  2b91c6:	0200      	lsls	r0, r0, #8
  2b91c8:	4318      	orrs	r0, r3
  2b91ca:	0400      	lsls	r0, r0, #16
  2b91cc:	1400      	asrs	r0, r0, #16
  2b91ce:	f7c5 ede0 	blx	27ed90 <_stack+0x1fed90>
  2b91d2:	4680      	mov	r8, r0
  2b91d4:	7a70      	ldrb	r0, [r6, #9]
  2b91d6:	7a33      	ldrb	r3, [r6, #8]
  2b91d8:	0200      	lsls	r0, r0, #8
  2b91da:	4318      	orrs	r0, r3
  2b91dc:	0400      	lsls	r0, r0, #16
  2b91de:	1400      	asrs	r0, r0, #16
  2b91e0:	f7c5 edd6 	blx	27ed90 <_stack+0x1fed90>
  2b91e4:	4641      	mov	r1, r8
  2b91e6:	4682      	mov	sl, r0
  2b91e8:	1c38      	adds	r0, r7, #0
  2b91ea:	f7c5 eef8 	blx	27efdc <_stack+0x1fefdc>
  2b91ee:	4651      	mov	r1, sl
  2b91f0:	1c06      	adds	r6, r0, #0
  2b91f2:	1c28      	adds	r0, r5, #0
  2b91f4:	f7c5 eef2 	blx	27efdc <_stack+0x1fefdc>
  2b91f8:	b003      	add	sp, #12
  2b91fa:	6127      	str	r7, [r4, #16]
  2b91fc:	6165      	str	r5, [r4, #20]
  2b91fe:	61a6      	str	r6, [r4, #24]
  2b9200:	61e0      	str	r0, [r4, #28]
  2b9202:	1c20      	adds	r0, r4, #0
  2b9204:	bc0c      	pop	{r2, r3}
  2b9206:	4690      	mov	r8, r2
  2b9208:	469a      	mov	sl, r3
  2b920a:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2b920c:	003baa50 	.word	0x003baa50
  2b9210:	00002938 	.word	0x00002938
  2b9214:	fff45d88 	.word	0xfff45d88
