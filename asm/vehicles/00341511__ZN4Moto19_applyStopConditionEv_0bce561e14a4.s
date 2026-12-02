/* _ZN4Moto19_applyStopConditionEv
 * Moto::_applyStopCondition()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65464
 * Address: 0x00341511  Size: 0x54
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Moto
 * Source file candidate: Moto.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65464
 * Status: analysis listing
 */

00341510 <_ZN4Moto19_applyStopConditionEv>:
  341510:	b510      	push	{r4, lr}
  341512:	4b12      	ldr	r3, [pc, #72]	(34155c <_ZN4Moto19_applyStopConditionEv+0x4c>)
  341514:	1c04      	adds	r4, r0, #0
  341516:	5cc3      	ldrb	r3, [r0, r3]
  341518:	07da      	lsls	r2, r3, #31
  34151a:	d418      	bmi.n	34154e <_ZN4Moto19_applyStopConditionEv+0x3e>
  34151c:	23f5      	movs	r3, #245
  34151e:	009b      	lsls	r3, r3, #2
  341520:	21fc      	movs	r1, #252
  341522:	58c0      	ldr	r0, [r0, r3]
  341524:	0589      	lsls	r1, r1, #22
  341526:	f73d ec52 	blx	27edcc <_stack+0x1fedcc>
  34152a:	2800      	cmp	r0, #0
  34152c:	d00f      	beq.n	34154e <_ZN4Moto19_applyStopConditionEv+0x3e>
  34152e:	4b0c      	ldr	r3, [pc, #48]	(341560 <_ZN4Moto19_applyStopConditionEv+0x50>)
  341530:	5ce3      	ldrb	r3, [r4, r3]
  341532:	2b00      	cmp	r3, #0
  341534:	d00b      	beq.n	34154e <_ZN4Moto19_applyStopConditionEv+0x3e>
  341536:	238a      	movs	r3, #138
  341538:	00db      	lsls	r3, r3, #3
  34153a:	5ce3      	ldrb	r3, [r4, r3]
  34153c:	2b00      	cmp	r3, #0
  34153e:	d106      	bne.n	34154e <_ZN4Moto19_applyStopConditionEv+0x3e>
  341540:	6e63      	ldr	r3, [r4, #100]
  341542:	2b00      	cmp	r3, #0
  341544:	d104      	bne.n	341550 <_ZN4Moto19_applyStopConditionEv+0x40>
  341546:	238b      	movs	r3, #139
  341548:	00db      	lsls	r3, r3, #3
  34154a:	2200      	movs	r2, #0
  34154c:	54e2      	strb	r2, [r4, r3]
  34154e:	bd10      	pop	{r4, pc}
  341550:	6822      	ldr	r2, [r4, #0]
  341552:	23a4      	movs	r3, #164
  341554:	1c20      	adds	r0, r4, #0
  341556:	58d3      	ldr	r3, [r2, r3]
  341558:	4798      	blx	r3
  34155a:	e7f4      	b.n	341546 <_ZN4Moto19_applyStopConditionEv+0x36>
  34155c:	00000225 	.word	0x00000225
  341560:	000001a9 	.word	0x000001a9
