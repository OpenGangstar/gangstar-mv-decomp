/* _ZN12EventManagerC1Ev
 * EventManager::EventManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63883
 * Address: 0x003708f1  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:EventManager
 * Source file candidate: EventManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63883
 * Status: analysis listing
 */

003708f0 <_ZN12EventManagerC1Ev>:
  3708f0:	4b0a      	ldr	r3, [pc, #40]	(37091c <_ZN12EventManagerC1Ev+0x2c>)
  3708f2:	4a0b      	ldr	r2, [pc, #44]	(370920 <_ZN12EventManagerC1Ev+0x30>)
  3708f4:	447b      	add	r3, pc
  3708f6:	589a      	ldr	r2, [r3, r2]
  3708f8:	2300      	movs	r3, #0
  3708fa:	6083      	str	r3, [r0, #8]
  3708fc:	3208      	adds	r2, #8
  3708fe:	6002      	str	r2, [r0, #0]
  370900:	1d02      	adds	r2, r0, #4
  370902:	60c2      	str	r2, [r0, #12]
  370904:	6102      	str	r2, [r0, #16]
  370906:	3218      	adds	r2, #24
  370908:	61c2      	str	r2, [r0, #28]
  37090a:	6202      	str	r2, [r0, #32]
  37090c:	3208      	adds	r2, #8
  37090e:	7103      	strb	r3, [r0, #4]
  370910:	6143      	str	r3, [r0, #20]
  370912:	6242      	str	r2, [r0, #36]
  370914:	6282      	str	r2, [r0, #40]
  370916:	62c3      	str	r3, [r0, #44]
  370918:	4770      	bx	lr
  37091a:	46c0      	nop			(mov r8, r8)
  37091c:	00303290 	.word	0x00303290
  370920:	00003508 	.word	0x00003508
