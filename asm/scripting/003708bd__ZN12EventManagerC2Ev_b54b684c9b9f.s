/* _ZN12EventManagerC2Ev
 * EventManager::EventManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67184
 * Address: 0x003708bd  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:EventManager
 * Source file candidate: EventManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67184
 * Status: analysis listing
 */

003708bc <_ZN12EventManagerC2Ev>:
  3708bc:	4b0a      	ldr	r3, [pc, #40]	(3708e8 <_ZN12EventManagerC2Ev+0x2c>)
  3708be:	4a0b      	ldr	r2, [pc, #44]	(3708ec <_ZN12EventManagerC2Ev+0x30>)
  3708c0:	447b      	add	r3, pc
  3708c2:	589a      	ldr	r2, [r3, r2]
  3708c4:	2300      	movs	r3, #0
  3708c6:	6083      	str	r3, [r0, #8]
  3708c8:	3208      	adds	r2, #8
  3708ca:	6002      	str	r2, [r0, #0]
  3708cc:	1d02      	adds	r2, r0, #4
  3708ce:	60c2      	str	r2, [r0, #12]
  3708d0:	6102      	str	r2, [r0, #16]
  3708d2:	3218      	adds	r2, #24
  3708d4:	61c2      	str	r2, [r0, #28]
  3708d6:	6202      	str	r2, [r0, #32]
  3708d8:	3208      	adds	r2, #8
  3708da:	7103      	strb	r3, [r0, #4]
  3708dc:	6143      	str	r3, [r0, #20]
  3708de:	6242      	str	r2, [r0, #36]
  3708e0:	6282      	str	r2, [r0, #40]
  3708e2:	62c3      	str	r3, [r0, #44]
  3708e4:	4770      	bx	lr
  3708e6:	46c0      	nop			(mov r8, r8)
  3708e8:	003032c4 	.word	0x003032c4
  3708ec:	00003508 	.word	0x00003508
