/* _ZN12StateMachineD1Ev
 * StateMachine::~StateMachine()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69797
 * Address: 0x0028e305  Size: 0x58
 * Instruction mode: Thumb
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:StateMachine
 * Source file candidate: StateMachine.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69797
 * Status: analysis listing
 */

0028e304 <_ZN12StateMachineD1Ev>:
  28e304:	b570      	push	{r4, r5, r6, lr}
  28e306:	4d10      	ldr	r5, [pc, #64]	(28e348 <_ZN12StateMachineD1Ev+0x44>)
  28e308:	4b10      	ldr	r3, [pc, #64]	(28e34c <_ZN12StateMachineD1Ev+0x48>)
  28e30a:	1c04      	adds	r4, r0, #0
  28e30c:	447d      	add	r5, pc
  28e30e:	58eb      	ldr	r3, [r5, r3]
  28e310:	1c1a      	adds	r2, r3, #0
  28e312:	3208      	adds	r2, #8
  28e314:	6002      	str	r2, [r0, #0]
  28e316:	334c      	adds	r3, #76
  28e318:	3228      	adds	r2, #40
  28e31a:	6042      	str	r2, [r0, #4]
  28e31c:	6083      	str	r3, [r0, #8]
  28e31e:	68c0      	ldr	r0, [r0, #12]
  28e320:	2800      	cmp	r0, #0
  28e322:	d002      	beq.n	28e32a <_ZN12StateMachineD1Ev+0x26>
  28e324:	2100      	movs	r1, #0
  28e326:	f7f3 f847 	bl	2813b8 <_Z10CustomFreePvi>
  28e32a:	4b09      	ldr	r3, [pc, #36]	(28e350 <_ZN12StateMachineD1Ev+0x4c>)
  28e32c:	1c20      	adds	r0, r4, #0
  28e32e:	58eb      	ldr	r3, [r5, r3]
  28e330:	3308      	adds	r3, #8
  28e332:	60a3      	str	r3, [r4, #8]
  28e334:	4b07      	ldr	r3, [pc, #28]	(28e354 <_ZN12StateMachineD1Ev+0x50>)
  28e336:	58eb      	ldr	r3, [r5, r3]
  28e338:	3308      	adds	r3, #8
  28e33a:	6063      	str	r3, [r4, #4]
  28e33c:	4b06      	ldr	r3, [pc, #24]	(28e358 <_ZN12StateMachineD1Ev+0x54>)
  28e33e:	58eb      	ldr	r3, [r5, r3]
  28e340:	3308      	adds	r3, #8
  28e342:	6023      	str	r3, [r4, #0]
  28e344:	bd70      	pop	{r4, r5, r6, pc}
  28e346:	46c0      	nop			(mov r8, r8)
  28e348:	003e5878 	.word	0x003e5878
  28e34c:	000008e8 	.word	0x000008e8
  28e350:	00003474 	.word	0x00003474
  28e354:	00002420 	.word	0x00002420
  28e358:	00001d04 	.word	0x00001d04
