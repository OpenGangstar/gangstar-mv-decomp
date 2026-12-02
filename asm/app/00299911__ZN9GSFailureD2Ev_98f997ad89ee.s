/* _ZN9GSFailureD2Ev
 * GSFailure::~GSFailure()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69737
 * Address: 0x00299911  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:GSFailure
 * Source file candidate: GSFailure.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69737
 * Status: analysis listing
 */

00299910 <_ZN9GSFailureD2Ev>:
  299910:	4b03      	ldr	r3, [pc, #12]	(299920 <_ZN9GSFailureD2Ev+0x10>)
  299912:	4a04      	ldr	r2, [pc, #16]	(299924 <_ZN9GSFailureD2Ev+0x14>)
  299914:	447b      	add	r3, pc
  299916:	589a      	ldr	r2, [r3, r2]
  299918:	3208      	adds	r2, #8
  29991a:	6002      	str	r2, [r0, #0]
  29991c:	4770      	bx	lr
  29991e:	46c0      	nop			(mov r8, r8)
  299920:	003da270 	.word	0x003da270
  299924:	00000a94 	.word	0x00000a94
