/* _ZN9GSFailureD1Ev
 * GSFailure::~GSFailure()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61671
 * Address: 0x00299929  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:GSFailure
 * Source file candidate: GSFailure.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61671
 * Status: analysis listing
 */

00299928 <_ZN9GSFailureD1Ev>:
  299928:	4b03      	ldr	r3, [pc, #12]	(299938 <_ZN9GSFailureD1Ev+0x10>)
  29992a:	4a04      	ldr	r2, [pc, #16]	(29993c <_ZN9GSFailureD1Ev+0x14>)
  29992c:	447b      	add	r3, pc
  29992e:	589a      	ldr	r2, [r3, r2]
  299930:	3208      	adds	r2, #8
  299932:	6002      	str	r2, [r0, #0]
  299934:	4770      	bx	lr
  299936:	46c0      	nop			(mov r8, r8)
  299938:	003da258 	.word	0x003da258
  29993c:	00000a94 	.word	0x00000a94
