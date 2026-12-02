/* _ZN10DataStreamD1Ev
 * DataStream::~DataStream()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67666
 * Address: 0x003695d1  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:DataStream
 * Source file candidate: DataStream.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67666
 * Status: analysis listing
 */

003695d0 <_ZN10DataStreamD1Ev>:
  3695d0:	4b03      	ldr	r3, [pc, #12]	(3695e0 <_ZN10DataStreamD1Ev+0x10>)
  3695d2:	4a04      	ldr	r2, [pc, #16]	(3695e4 <_ZN10DataStreamD1Ev+0x14>)
  3695d4:	447b      	add	r3, pc
  3695d6:	589a      	ldr	r2, [r3, r2]
  3695d8:	3208      	adds	r2, #8
  3695da:	6002      	str	r2, [r0, #0]
  3695dc:	4770      	bx	lr
  3695de:	46c0      	nop			(mov r8, r8)
  3695e0:	0030a5b0 	.word	0x0030a5b0
  3695e4:	00002348 	.word	0x00002348
