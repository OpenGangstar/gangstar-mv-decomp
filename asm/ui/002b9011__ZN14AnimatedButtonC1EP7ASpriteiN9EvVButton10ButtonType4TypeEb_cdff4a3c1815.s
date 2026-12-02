/* _ZN14AnimatedButtonC1EP7ASpriteiN9EvVButton10ButtonType4TypeEb
 * AnimatedButton::AnimatedButton(ASprite*, int, EvVButton::ButtonType::Type, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59065
 * Address: 0x002b9011  Size: 0x104
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:AnimatedButton
 * Source file candidate: AnimatedButton.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59065
 * Status: analysis listing
 */

002b9010 <_ZN14AnimatedButtonC1EP7ASpriteiN9EvVButton10ButtonType4TypeEb>:
  2b9010:	b5f0      	push	{r4, r5, r6, r7, lr}
  2b9012:	4657      	mov	r7, sl
  2b9014:	4646      	mov	r6, r8
  2b9016:	b4c0      	push	{r6, r7}
  2b9018:	b083      	sub	sp, #12
  2b901a:	1c16      	adds	r6, r2, #0
  2b901c:	aa0a      	add	r2, sp, #40
  2b901e:	7812      	ldrb	r2, [r2, #0]
  2b9020:	4d39      	ldr	r5, [pc, #228]	(2b9108 <_ZN14AnimatedButtonC1EP7ASpriteiN9EvVButton10ButtonType4TypeEb+0xf8>)
  2b9022:	1c04      	adds	r4, r0, #0
  2b9024:	9200      	str	r2, [sp, #0]
  2b9026:	1c32      	adds	r2, r6, #0
  2b9028:	1c0f      	adds	r7, r1, #0
  2b902a:	f006 fe1d 	bl	2bfc68 <_ZN13VirtualButtonC2EP7ASpriteiN9EvVButton10ButtonType4TypeEb>
  2b902e:	4b37      	ldr	r3, [pc, #220]	(2b910c <_ZN14AnimatedButtonC1EP7ASpriteiN9EvVButton10ButtonType4TypeEb+0xfc>)
  2b9030:	447d      	add	r5, pc
  2b9032:	4937      	ldr	r1, [pc, #220]	(2b9110 <_ZN14AnimatedButtonC1EP7ASpriteiN9EvVButton10ButtonType4TypeEb+0x100>)
  2b9034:	58eb      	ldr	r3, [r5, r3]
  2b9036:	202c      	movs	r0, #44
  2b9038:	1869      	adds	r1, r5, r1
  2b903a:	1c1a      	adds	r2, r3, #0
  2b903c:	3208      	adds	r2, #8
  2b903e:	6022      	str	r2, [r4, #0]
  2b9040:	3370      	adds	r3, #112
  2b9042:	324c      	adds	r2, #76
  2b9044:	6062      	str	r2, [r4, #4]
  2b9046:	60a3      	str	r3, [r4, #8]
  2b9048:	2211      	movs	r2, #17
  2b904a:	2301      	movs	r3, #1
  2b904c:	f7c8 fa68 	bl	281520 <_Z11CustomAllocjPKcii>
  2b9050:	1c05      	adds	r5, r0, #0
  2b9052:	f0a9 fff5 	bl	363040 <_ZN10AnimObjectC1Ev>
  2b9056:	65e5      	str	r5, [r4, #92]
  2b9058:	62af      	str	r7, [r5, #40]
  2b905a:	6de0      	ldr	r0, [r4, #92]
  2b905c:	1c31      	adds	r1, r6, #0
  2b905e:	f0aa f845 	bl	3630ec <_ZN10AnimObject7SetAnimEi>
  2b9062:	1c31      	adds	r1, r6, #0
  2b9064:	2200      	movs	r2, #0
  2b9066:	6ae0      	ldr	r0, [r4, #44]
  2b9068:	f0aa fae2 	bl	363630 <_ZNK7ASprite18GetFrameFromAFrameEii>
  2b906c:	1c01      	adds	r1, r0, #0
  2b906e:	6ae0      	ldr	r0, [r4, #44]
  2b9070:	f0aa fa12 	bl	363498 <_ZNK7ASprite8GetFrameEi>
  2b9074:	1c03      	adds	r3, r0, #0
  2b9076:	7d59      	ldrb	r1, [r3, #21]
  2b9078:	7d1a      	ldrb	r2, [r3, #20]
  2b907a:	6ae0      	ldr	r0, [r4, #44]
  2b907c:	0209      	lsls	r1, r1, #8
  2b907e:	4311      	orrs	r1, r2
  2b9080:	0409      	lsls	r1, r1, #16
  2b9082:	1409      	asrs	r1, r1, #16
  2b9084:	f0aa fa10 	bl	3634a8 <_ZNK7ASprite10GetFModuleEi>
  2b9088:	1c05      	adds	r5, r0, #0
  2b908a:	7869      	ldrb	r1, [r5, #1]
  2b908c:	782b      	ldrb	r3, [r5, #0]
  2b908e:	6ae0      	ldr	r0, [r4, #44]
  2b9090:	0209      	lsls	r1, r1, #8
  2b9092:	4319      	orrs	r1, r3
  2b9094:	f0aa fa0e 	bl	3634b4 <_ZNK7ASprite9GetModuleEi>
  2b9098:	1c06      	adds	r6, r0, #0
  2b909a:	78e8      	ldrb	r0, [r5, #3]
  2b909c:	78ab      	ldrb	r3, [r5, #2]
  2b909e:	0200      	lsls	r0, r0, #8
  2b90a0:	4318      	orrs	r0, r3
  2b90a2:	0400      	lsls	r0, r0, #16
  2b90a4:	1400      	asrs	r0, r0, #16
  2b90a6:	f7c5 ee74 	blx	27ed90 <_stack+0x1fed90>
  2b90aa:	1c07      	adds	r7, r0, #0
  2b90ac:	7968      	ldrb	r0, [r5, #5]
  2b90ae:	792b      	ldrb	r3, [r5, #4]
  2b90b0:	0200      	lsls	r0, r0, #8
  2b90b2:	4318      	orrs	r0, r3
  2b90b4:	0400      	lsls	r0, r0, #16
  2b90b6:	1400      	asrs	r0, r0, #16
  2b90b8:	f7c5 ee6a 	blx	27ed90 <_stack+0x1fed90>
  2b90bc:	1c05      	adds	r5, r0, #0
  2b90be:	79f0      	ldrb	r0, [r6, #7]
  2b90c0:	79b3      	ldrb	r3, [r6, #6]
  2b90c2:	0200      	lsls	r0, r0, #8
  2b90c4:	4318      	orrs	r0, r3
  2b90c6:	0400      	lsls	r0, r0, #16
  2b90c8:	1400      	asrs	r0, r0, #16
  2b90ca:	f7c5 ee62 	blx	27ed90 <_stack+0x1fed90>
  2b90ce:	4680      	mov	r8, r0
  2b90d0:	7a70      	ldrb	r0, [r6, #9]
  2b90d2:	7a33      	ldrb	r3, [r6, #8]
  2b90d4:	0200      	lsls	r0, r0, #8
  2b90d6:	4318      	orrs	r0, r3
  2b90d8:	0400      	lsls	r0, r0, #16
  2b90da:	1400      	asrs	r0, r0, #16
  2b90dc:	f7c5 ee58 	blx	27ed90 <_stack+0x1fed90>
  2b90e0:	4641      	mov	r1, r8
  2b90e2:	4682      	mov	sl, r0
  2b90e4:	1c38      	adds	r0, r7, #0
  2b90e6:	f7c5 ef7a 	blx	27efdc <_stack+0x1fefdc>
  2b90ea:	4651      	mov	r1, sl
  2b90ec:	1c06      	adds	r6, r0, #0
  2b90ee:	1c28      	adds	r0, r5, #0
  2b90f0:	f7c5 ef74 	blx	27efdc <_stack+0x1fefdc>
  2b90f4:	b003      	add	sp, #12
  2b90f6:	6127      	str	r7, [r4, #16]
  2b90f8:	6165      	str	r5, [r4, #20]
  2b90fa:	61a6      	str	r6, [r4, #24]
  2b90fc:	61e0      	str	r0, [r4, #28]
  2b90fe:	1c20      	adds	r0, r4, #0
  2b9100:	bc0c      	pop	{r2, r3}
  2b9102:	4690      	mov	r8, r2
  2b9104:	469a      	mov	sl, r3
  2b9106:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2b9108:	003bab54 	.word	0x003bab54
  2b910c:	00002938 	.word	0x00002938
  2b9110:	fff45d88 	.word	0xfff45d88
