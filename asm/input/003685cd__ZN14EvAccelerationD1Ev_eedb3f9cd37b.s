/* _ZN14EvAccelerationD1Ev
 * EvAcceleration::~EvAcceleration()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51004
 * Address: 0x003685cd  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:EvAcceleration
 * Source file candidate: AccelerometerBase.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51004
 * Status: analysis listing
 */

003685cc <_ZN14EvAccelerationD1Ev>:
  3685cc:	4b03      	ldr	r3, [pc, #12]	(3685dc <_ZN14EvAccelerationD1Ev+0x10>)
  3685ce:	4a04      	ldr	r2, [pc, #16]	(3685e0 <_ZN14EvAccelerationD1Ev+0x14>)
  3685d0:	447b      	add	r3, pc
  3685d2:	589a      	ldr	r2, [r3, r2]
  3685d4:	3208      	adds	r2, #8
  3685d6:	6002      	str	r2, [r0, #0]
  3685d8:	4770      	bx	lr
  3685da:	46c0      	nop			(mov r8, r8)
  3685dc:	0030b5b4 	.word	0x0030b5b4
  3685e0:	0000092c 	.word	0x0000092c
