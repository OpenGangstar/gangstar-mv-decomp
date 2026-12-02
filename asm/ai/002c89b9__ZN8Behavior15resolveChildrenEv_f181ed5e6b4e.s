/* _ZN8Behavior15resolveChildrenEv
 * Behavior::resolveChildren()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51627
 * Address: 0x002c89b9  Size: 0x5c
 * Instruction mode: Thumb
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:Behavior
 * Source file candidate: Behavior.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51627
 * Status: analysis listing
 */

002c89b8 <_ZN8Behavior15resolveChildrenEv>:
  2c89b8:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  2c89ba:	4657      	mov	r7, sl
  2c89bc:	4646      	mov	r6, r8
  2c89be:	b4c0      	push	{r6, r7}
  2c89c0:	4682      	mov	sl, r0
  2c89c2:	f000 fb35 	bl	2c9030 <_ZN15BehaviorManager11getInstanceEv>
  2c89c6:	2300      	movs	r3, #0
  2c89c8:	1c07      	adds	r7, r0, #0
  2c89ca:	4656      	mov	r6, sl
  2c89cc:	4698      	mov	r8, r3
  2c89ce:	68f3      	ldr	r3, [r6, #12]
  2c89d0:	2400      	movs	r4, #0
  2c89d2:	2b00      	cmp	r3, #0
  2c89d4:	dd0b      	ble.n	2c89ee <_ZN8Behavior15resolveChildrenEv+0x36>
  2c89d6:	6973      	ldr	r3, [r6, #20]
  2c89d8:	00a2      	lsls	r2, r4, #2
  2c89da:	1c38      	adds	r0, r7, #0
  2c89dc:	58d5      	ldr	r5, [r2, r3]
  2c89de:	3401      	adds	r4, #1
  2c89e0:	6829      	ldr	r1, [r5, #0]
  2c89e2:	f000 fb2f 	bl	2c9044 <_ZNK15BehaviorManager11getBehaviorEi>
  2c89e6:	60a8      	str	r0, [r5, #8]
  2c89e8:	68f3      	ldr	r3, [r6, #12]
  2c89ea:	42a3      	cmp	r3, r4
  2c89ec:	dcf3      	bgt.n	2c89d6 <_ZN8Behavior15resolveChildrenEv+0x1e>
  2c89ee:	2301      	movs	r3, #1
  2c89f0:	4498      	add	r8, r3
  2c89f2:	4643      	mov	r3, r8
  2c89f4:	3604      	adds	r6, #4
  2c89f6:	2b02      	cmp	r3, #2
  2c89f8:	d1e9      	bne.n	2c89ce <_ZN8Behavior15resolveChildrenEv+0x16>
  2c89fa:	4653      	mov	r3, sl
  2c89fc:	6a99      	ldr	r1, [r3, #40]
  2c89fe:	1c4b      	adds	r3, r1, #1
  2c8a00:	d004      	beq.n	2c8a0c <_ZN8Behavior15resolveChildrenEv+0x54>
  2c8a02:	1c38      	adds	r0, r7, #0
  2c8a04:	f000 fb1e 	bl	2c9044 <_ZNK15BehaviorManager11getBehaviorEi>
  2c8a08:	4653      	mov	r3, sl
  2c8a0a:	62d8      	str	r0, [r3, #44]
  2c8a0c:	bc0c      	pop	{r2, r3}
  2c8a0e:	4690      	mov	r8, r2
  2c8a10:	469a      	mov	sl, r3
  2c8a12:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
