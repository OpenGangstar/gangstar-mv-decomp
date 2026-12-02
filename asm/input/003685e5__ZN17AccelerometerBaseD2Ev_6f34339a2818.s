/* _ZN17AccelerometerBaseD2Ev
 * AccelerometerBase::~AccelerometerBase()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52548
 * Address: 0x003685e5  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:AccelerometerBase
 * Source file candidate: AccelerometerBase.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52548
 * Status: analysis listing
 */

003685e4 <_ZN17AccelerometerBaseD2Ev>:
  3685e4:	4b03      	ldr	r3, [pc, #12]	(3685f4 <_ZN17AccelerometerBaseD2Ev+0x10>)
  3685e6:	4a04      	ldr	r2, [pc, #16]	(3685f8 <_ZN17AccelerometerBaseD2Ev+0x14>)
  3685e8:	447b      	add	r3, pc
  3685ea:	589a      	ldr	r2, [r3, r2]
  3685ec:	3208      	adds	r2, #8
  3685ee:	6002      	str	r2, [r0, #0]
  3685f0:	4770      	bx	lr
  3685f2:	46c0      	nop			(mov r8, r8)
  3685f4:	0030b59c 	.word	0x0030b59c
  3685f8:	00001d04 	.word	0x00001d04
