/* _ZN10AnimObject10IsAnimOverEf
 * AnimObject::IsAnimOver(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53380
 * Address: 0x00363141  Size: 0x80
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:AnimObject
 * Source file candidate: AnimObject.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53380
 * Status: analysis listing
 */

00363140 <_ZN10AnimObject10IsAnimOverEf>:
  363140:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  363142:	1c04      	adds	r4, r0, #0
  363144:	1c0f      	adds	r7, r1, #0
  363146:	6a80      	ldr	r0, [r0, #40]
  363148:	6921      	ldr	r1, [r4, #16]
  36314a:	f000 fbc3 	bl	3638d4 <_ZN7ASprite15GetAnimDurationEi>
  36314e:	f71b ee20 	blx	27ed90 <_stack+0x1fed90>
  363152:	21fe      	movs	r1, #254
  363154:	0589      	lsls	r1, r1, #22
  363156:	1c06      	adds	r6, r0, #0
  363158:	f71b ee38 	blx	27edcc <_stack+0x1fedcc>
  36315c:	2800      	cmp	r0, #0
  36315e:	d122      	bne.n	3631a6 <_ZN10AnimObject10IsAnimOverEf+0x66>
  363160:	69e5      	ldr	r5, [r4, #28]
  363162:	4916      	ldr	r1, [pc, #88]	(3631bc <_ZN10AnimObject10IsAnimOverEf+0x7c>)
  363164:	1c38      	adds	r0, r7, #0
  363166:	f71b efa6 	blx	27f0b4 <_stack+0x1ff0b4>
  36316a:	1c29      	adds	r1, r5, #0
  36316c:	f71c e80e 	blx	27f18c <_stack+0x1ff18c>
  363170:	6961      	ldr	r1, [r4, #20]
  363172:	f71b ef34 	blx	27efdc <_stack+0x1fefdc>
  363176:	2100      	movs	r1, #0
  363178:	1c04      	adds	r4, r0, #0
  36317a:	1c28      	adds	r0, r5, #0
  36317c:	f71b ed30 	blx	27ebe0 <_stack+0x1febe0>
  363180:	2800      	cmp	r0, #0
  363182:	d112      	bne.n	3631aa <_ZN10AnimObject10IsAnimOverEf+0x6a>
  363184:	1c28      	adds	r0, r5, #0
  363186:	2100      	movs	r1, #0
  363188:	f71b eb56 	blx	27e838 <_stack+0x1fe838>
  36318c:	2800      	cmp	r0, #0
  36318e:	d00a      	beq.n	3631a6 <_ZN10AnimObject10IsAnimOverEf+0x66>
  363190:	1c20      	adds	r0, r4, #0
  363192:	1c31      	adds	r1, r6, #0
  363194:	2500      	movs	r5, #0
  363196:	f71b ebf2 	blx	27e97c <_stack+0x1fe97c>
  36319a:	2800      	cmp	r0, #0
  36319c:	d000      	beq.n	3631a0 <_ZN10AnimObject10IsAnimOverEf+0x60>
  36319e:	2501      	movs	r5, #1
  3631a0:	062d      	lsls	r5, r5, #24
  3631a2:	0e28      	lsrs	r0, r5, #24
  3631a4:	e000      	b.n	3631a8 <_ZN10AnimObject10IsAnimOverEf+0x68>
  3631a6:	2000      	movs	r0, #0
  3631a8:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  3631aa:	1c20      	adds	r0, r4, #0
  3631ac:	2100      	movs	r1, #0
  3631ae:	f71b ee0e 	blx	27edcc <_stack+0x1fedcc>
  3631b2:	1c03      	adds	r3, r0, #0
  3631b4:	2001      	movs	r0, #1
  3631b6:	2b00      	cmp	r3, #0
  3631b8:	d0e4      	beq.n	363184 <_ZN10AnimObject10IsAnimOverEf+0x44>
  3631ba:	e7f5      	b.n	3631a8 <_ZN10AnimObject10IsAnimOverEf+0x68>
  3631bc:	42480000 	.word	0x42480000
