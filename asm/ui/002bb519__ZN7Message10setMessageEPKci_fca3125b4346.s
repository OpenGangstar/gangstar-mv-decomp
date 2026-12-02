/* _ZN7Message10setMessageEPKci
 * Message::setMessage(char const*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68815
 * Address: 0x002bb519  Size: 0x42
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Message
 * Source file candidate: Message.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68815
 * Status: analysis listing
 */

002bb518 <_ZN7Message10setMessageEPKci>:
  2bb518:	b570      	push	{r4, r5, r6, lr}
  2bb51a:	1c04      	adds	r4, r0, #0
  2bb51c:	3074      	adds	r0, #116
  2bb51e:	1c15      	adds	r5, r2, #0
  2bb520:	f7c3 ea6e 	blx	27ea00 <_stack+0x1fea00>
  2bb524:	2302      	movs	r3, #2
  2bb526:	425b      	negs	r3, r3
  2bb528:	6723      	str	r3, [r4, #112]
  2bb52a:	1c20      	adds	r0, r4, #0
  2bb52c:	1c29      	adds	r1, r5, #0
  2bb52e:	f7ff ff4f 	bl	2bb3d0 <_ZN7Message8setTimerEi>
  2bb532:	2394      	movs	r3, #148
  2bb534:	5ce3      	ldrb	r3, [r4, r3]
  2bb536:	2b00      	cmp	r3, #0
  2bb538:	d107      	bne.n	2bb54a <_ZN7Message10setMessageEPKci+0x32>
  2bb53a:	6f23      	ldr	r3, [r4, #112]
  2bb53c:	3301      	adds	r3, #1
  2bb53e:	d003      	beq.n	2bb548 <_ZN7Message10setMessageEPKci+0x30>
  2bb540:	6de1      	ldr	r1, [r4, #92]
  2bb542:	1c20      	adds	r0, r4, #0
  2bb544:	f7ff ff5e 	bl	2bb404 <_ZN7Message7setAnimEi>
  2bb548:	bd70      	pop	{r4, r5, r6, pc}
  2bb54a:	1c20      	adds	r0, r4, #0
  2bb54c:	2100      	movs	r1, #0
  2bb54e:	f7ff ff61 	bl	2bb414 <_ZN7Message12clearMessageEb>
  2bb552:	2201      	movs	r2, #1
  2bb554:	2396      	movs	r3, #150
  2bb556:	54e2      	strb	r2, [r4, r3]
  2bb558:	e7f6      	b.n	2bb548 <_ZN7Message10setMessageEPKci+0x30>
