/* _ZN12StateMachineD2Ev
 * StateMachine::~StateMachine()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51830
 * Address: 0x0028e35d  Size: 0x58
 * Instruction mode: Thumb
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:StateMachine
 * Source file candidate: StateMachine.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51830
 * Status: analysis listing
 */

0028e35c <_ZN12StateMachineD2Ev>:
  28e35c:	b570      	push	{r4, r5, r6, lr}
  28e35e:	4d10      	ldr	r5, [pc, #64]	(28e3a0 <_ZN12StateMachineD2Ev+0x44>)
  28e360:	4b10      	ldr	r3, [pc, #64]	(28e3a4 <_ZN12StateMachineD2Ev+0x48>)
  28e362:	1c04      	adds	r4, r0, #0
  28e364:	447d      	add	r5, pc
  28e366:	58eb      	ldr	r3, [r5, r3]
  28e368:	1c1a      	adds	r2, r3, #0
  28e36a:	3208      	adds	r2, #8
  28e36c:	6002      	str	r2, [r0, #0]
  28e36e:	334c      	adds	r3, #76
  28e370:	3228      	adds	r2, #40
  28e372:	6042      	str	r2, [r0, #4]
  28e374:	6083      	str	r3, [r0, #8]
  28e376:	68c0      	ldr	r0, [r0, #12]
  28e378:	2800      	cmp	r0, #0
  28e37a:	d002      	beq.n	28e382 <_ZN12StateMachineD2Ev+0x26>
  28e37c:	2100      	movs	r1, #0
  28e37e:	f7f3 f81b 	bl	2813b8 <_Z10CustomFreePvi>
  28e382:	4b09      	ldr	r3, [pc, #36]	(28e3a8 <_ZN12StateMachineD2Ev+0x4c>)
  28e384:	1c20      	adds	r0, r4, #0
  28e386:	58eb      	ldr	r3, [r5, r3]
  28e388:	3308      	adds	r3, #8
  28e38a:	60a3      	str	r3, [r4, #8]
  28e38c:	4b07      	ldr	r3, [pc, #28]	(28e3ac <_ZN12StateMachineD2Ev+0x50>)
  28e38e:	58eb      	ldr	r3, [r5, r3]
  28e390:	3308      	adds	r3, #8
  28e392:	6063      	str	r3, [r4, #4]
  28e394:	4b06      	ldr	r3, [pc, #24]	(28e3b0 <_ZN12StateMachineD2Ev+0x54>)
  28e396:	58eb      	ldr	r3, [r5, r3]
  28e398:	3308      	adds	r3, #8
  28e39a:	6023      	str	r3, [r4, #0]
  28e39c:	bd70      	pop	{r4, r5, r6, pc}
  28e39e:	46c0      	nop			(mov r8, r8)
  28e3a0:	003e5820 	.word	0x003e5820
  28e3a4:	000008e8 	.word	0x000008e8
  28e3a8:	00003474 	.word	0x00003474
  28e3ac:	00002420 	.word	0x00002420
  28e3b0:	00001d04 	.word	0x00001d04
