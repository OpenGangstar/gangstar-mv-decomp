/* _ZN9GSFailureC2Ev
 * GSFailure::GSFailure()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48236
 * Address: 0x002998d1  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:GSFailure
 * Source file candidate: GSFailure.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48236
 * Status: analysis listing
 */

002998d0 <_ZN9GSFailureC2Ev>:
  2998d0:	4b05      	ldr	r3, [pc, #20]	(2998e8 <_ZN9GSFailureC2Ev+0x18>)
  2998d2:	4a06      	ldr	r2, [pc, #24]	(2998ec <_ZN9GSFailureC2Ev+0x1c>)
  2998d4:	447b      	add	r3, pc
  2998d6:	589a      	ldr	r2, [r3, r2]
  2998d8:	2300      	movs	r3, #0
  2998da:	6043      	str	r3, [r0, #4]
  2998dc:	3208      	adds	r2, #8
  2998de:	6002      	str	r2, [r0, #0]
  2998e0:	6083      	str	r3, [r0, #8]
  2998e2:	60c3      	str	r3, [r0, #12]
  2998e4:	4770      	bx	lr
  2998e6:	46c0      	nop			(mov r8, r8)
  2998e8:	003da2b0 	.word	0x003da2b0
  2998ec:	00001260 	.word	0x00001260
