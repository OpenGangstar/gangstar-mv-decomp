/* _ZN17AccelerometerBaseD1Ev
 * AccelerometerBase::~AccelerometerBase()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57698
 * Address: 0x003685fd  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:AccelerometerBase
 * Source file candidate: AccelerometerBase.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57698
 * Status: analysis listing
 */

003685fc <_ZN17AccelerometerBaseD1Ev>:
  3685fc:	4b03      	ldr	r3, [pc, #12]	(36860c <_ZN17AccelerometerBaseD1Ev+0x10>)
  3685fe:	4a04      	ldr	r2, [pc, #16]	(368610 <_ZN17AccelerometerBaseD1Ev+0x14>)
  368600:	447b      	add	r3, pc
  368602:	589a      	ldr	r2, [r3, r2]
  368604:	3208      	adds	r2, #8
  368606:	6002      	str	r2, [r0, #0]
  368608:	4770      	bx	lr
  36860a:	46c0      	nop			(mov r8, r8)
  36860c:	0030b584 	.word	0x0030b584
  368610:	00001d04 	.word	0x00001d04
