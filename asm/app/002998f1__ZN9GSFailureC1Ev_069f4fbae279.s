/* _ZN9GSFailureC1Ev
 * GSFailure::GSFailure()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54583
 * Address: 0x002998f1  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:GSFailure
 * Source file candidate: GSFailure.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54583
 * Status: analysis listing
 */

002998f0 <_ZN9GSFailureC1Ev>:
  2998f0:	4b05      	ldr	r3, [pc, #20]	(299908 <_ZN9GSFailureC1Ev+0x18>)
  2998f2:	4a06      	ldr	r2, [pc, #24]	(29990c <_ZN9GSFailureC1Ev+0x1c>)
  2998f4:	447b      	add	r3, pc
  2998f6:	589a      	ldr	r2, [r3, r2]
  2998f8:	2300      	movs	r3, #0
  2998fa:	6043      	str	r3, [r0, #4]
  2998fc:	3208      	adds	r2, #8
  2998fe:	6002      	str	r2, [r0, #0]
  299900:	6083      	str	r3, [r0, #8]
  299902:	60c3      	str	r3, [r0, #12]
  299904:	4770      	bx	lr
  299906:	46c0      	nop			(mov r8, r8)
  299908:	003da290 	.word	0x003da290
  29990c:	00001260 	.word	0x00001260
