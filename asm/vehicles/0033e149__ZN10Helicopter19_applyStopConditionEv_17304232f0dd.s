/* _ZN10Helicopter19_applyStopConditionEv
 * Helicopter::_applyStopCondition()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55511
 * Address: 0x0033e149  Size: 0x7c
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Helicopter
 * Source file candidate: Helicopter.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55511
 * Status: analysis listing
 */

0033e148 <_ZN10Helicopter19_applyStopConditionEv>:
  33e148:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  33e14a:	2384      	movs	r3, #132
  33e14c:	58c6      	ldr	r6, [r0, r3]
  33e14e:	1c07      	adds	r7, r0, #0
  33e150:	2e00      	cmp	r6, #0
  33e152:	dd14      	ble.n	33e17e <_ZN10Helicopter19_applyStopConditionEv+0x36>
  33e154:	2388      	movs	r3, #136
  33e156:	58c5      	ldr	r5, [r0, r3]
  33e158:	2100      	movs	r1, #0
  33e15a:	6b28      	ldr	r0, [r5, #48]
  33e15c:	f740 ea10 	blx	27e580 <_stack+0x1fe580>
  33e160:	2800      	cmp	r0, #0
  33e162:	d020      	beq.n	33e1a6 <_ZN10Helicopter19_applyStopConditionEv+0x5e>
  33e164:	3578      	adds	r5, #120
  33e166:	2400      	movs	r4, #0
  33e168:	e006      	b.n	33e178 <_ZN10Helicopter19_applyStopConditionEv+0x30>
  33e16a:	6828      	ldr	r0, [r5, #0]
  33e16c:	2100      	movs	r1, #0
  33e16e:	3548      	adds	r5, #72
  33e170:	f740 ea06 	blx	27e580 <_stack+0x1fe580>
  33e174:	2800      	cmp	r0, #0
  33e176:	d016      	beq.n	33e1a6 <_ZN10Helicopter19_applyStopConditionEv+0x5e>
  33e178:	3401      	adds	r4, #1
  33e17a:	42b4      	cmp	r4, r6
  33e17c:	dbf5      	blt.n	33e16a <_ZN10Helicopter19_applyStopConditionEv+0x22>
  33e17e:	2400      	movs	r4, #0
  33e180:	4b0d      	ldr	r3, [pc, #52]	(33e1b8 <_ZN10Helicopter19_applyStopConditionEv+0x70>)
  33e182:	5cfb      	ldrb	r3, [r7, r3]
  33e184:	07da      	lsls	r2, r3, #31
  33e186:	d40d      	bmi.n	33e1a4 <_ZN10Helicopter19_applyStopConditionEv+0x5c>
  33e188:	23f5      	movs	r3, #245
  33e18a:	009b      	lsls	r3, r3, #2
  33e18c:	58f8      	ldr	r0, [r7, r3]
  33e18e:	490b      	ldr	r1, [pc, #44]	(33e1bc <_ZN10Helicopter19_applyStopConditionEv+0x74>)
  33e190:	f740 ee1c 	blx	27edcc <_stack+0x1fedcc>
  33e194:	2800      	cmp	r0, #0
  33e196:	d005      	beq.n	33e1a4 <_ZN10Helicopter19_applyStopConditionEv+0x5c>
  33e198:	4b09      	ldr	r3, [pc, #36]	(33e1c0 <_ZN10Helicopter19_applyStopConditionEv+0x78>)
  33e19a:	5cfb      	ldrb	r3, [r7, r3]
  33e19c:	2b00      	cmp	r3, #0
  33e19e:	d001      	beq.n	33e1a4 <_ZN10Helicopter19_applyStopConditionEv+0x5c>
  33e1a0:	2c00      	cmp	r4, #0
  33e1a2:	d002      	beq.n	33e1aa <_ZN10Helicopter19_applyStopConditionEv+0x62>
  33e1a4:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  33e1a6:	2401      	movs	r4, #1
  33e1a8:	e7ea      	b.n	33e180 <_ZN10Helicopter19_applyStopConditionEv+0x38>
  33e1aa:	683a      	ldr	r2, [r7, #0]
  33e1ac:	23a4      	movs	r3, #164
  33e1ae:	1c38      	adds	r0, r7, #0
  33e1b0:	58d3      	ldr	r3, [r2, r3]
  33e1b2:	4798      	blx	r3
  33e1b4:	e7f6      	b.n	33e1a4 <_ZN10Helicopter19_applyStopConditionEv+0x5c>
  33e1b6:	46c0      	nop			(mov r8, r8)
  33e1b8:	00000225 	.word	0x00000225
  33e1bc:	3d4ccccd 	.word	0x3d4ccccd
  33e1c0:	000001a9 	.word	0x000001a9
