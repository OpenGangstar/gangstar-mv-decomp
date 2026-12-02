/* _ZNK13ScriptManager27getFirstAvailableCheckpointEv
 * ScriptManager::getFirstAvailableCheckpoint() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71154
 * Address: 0x003075b1  Size: 0x6e
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71154
 * Status: analysis listing
 */

003075b0 <_ZNK13ScriptManager27getFirstAvailableCheckpointEv>:
  3075b0:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  3075b2:	4657      	mov	r7, sl
  3075b4:	4646      	mov	r6, r8
  3075b6:	b4c0      	push	{r6, r7}
  3075b8:	23be      	movs	r3, #190
  3075ba:	009b      	lsls	r3, r3, #2
  3075bc:	58c2      	ldr	r2, [r0, r3]
  3075be:	1c06      	adds	r6, r0, #0
  3075c0:	2a00      	cmp	r2, #0
  3075c2:	dd2a      	ble.n	30761a <_ZNK13ScriptManager27getFirstAvailableCheckpointEv+0x6a>
  3075c4:	22ba      	movs	r2, #186
  3075c6:	0092      	lsls	r2, r2, #2
  3075c8:	2400      	movs	r4, #0
  3075ca:	4690      	mov	r8, r2
  3075cc:	469a      	mov	sl, r3
  3075ce:	e00a      	b.n	3075e6 <_ZNK13ScriptManager27getFirstAvailableCheckpointEv+0x36>
  3075d0:	682b      	ldr	r3, [r5, #0]
  3075d2:	1c28      	adds	r0, r5, #0
  3075d4:	69db      	ldr	r3, [r3, #28]
  3075d6:	4798      	blx	r3
  3075d8:	288f      	cmp	r0, #143
  3075da:	d019      	beq.n	307610 <_ZNK13ScriptManager27getFirstAvailableCheckpointEv+0x60>
  3075dc:	4652      	mov	r2, sl
  3075de:	58b3      	ldr	r3, [r6, r2]
  3075e0:	3401      	adds	r4, #1
  3075e2:	42a3      	cmp	r3, r4
  3075e4:	dd19      	ble.n	30761a <_ZNK13ScriptManager27getFirstAvailableCheckpointEv+0x6a>
  3075e6:	4642      	mov	r2, r8
  3075e8:	58b3      	ldr	r3, [r6, r2]
  3075ea:	00a2      	lsls	r2, r4, #2
  3075ec:	58d7      	ldr	r7, [r2, r3]
  3075ee:	1c38      	adds	r0, r7, #0
  3075f0:	f7e0 fab6 	bl	2e7b60 <_ZNK6Script8getStateEv>
  3075f4:	2802      	cmp	r0, #2
  3075f6:	d1f1      	bne.n	3075dc <_ZNK13ScriptManager27getFirstAvailableCheckpointEv+0x2c>
  3075f8:	1c38      	adds	r0, r7, #0
  3075fa:	2100      	movs	r1, #0
  3075fc:	f7e0 fac8 	bl	2e7b90 <_ZNK6Script11peekCommandEi>
  307600:	1e05      	subs	r5, r0, #0
  307602:	d0e5      	beq.n	3075d0 <_ZNK13ScriptManager27getFirstAvailableCheckpointEv+0x20>
  307604:	682b      	ldr	r3, [r5, #0]
  307606:	1c28      	adds	r0, r5, #0
  307608:	69db      	ldr	r3, [r3, #28]
  30760a:	4798      	blx	r3
  30760c:	288e      	cmp	r0, #142
  30760e:	d1df      	bne.n	3075d0 <_ZNK13ScriptManager27getFirstAvailableCheckpointEv+0x20>
  307610:	6978      	ldr	r0, [r7, #20]
  307612:	bc0c      	pop	{r2, r3}
  307614:	4690      	mov	r8, r2
  307616:	469a      	mov	sl, r3
  307618:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  30761a:	2000      	movs	r0, #0
  30761c:	e7f9      	b.n	307612 <_ZNK13ScriptManager27getFirstAvailableCheckpointEv+0x62>
