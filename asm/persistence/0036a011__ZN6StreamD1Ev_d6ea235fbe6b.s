/* _ZN6StreamD1Ev
 * Stream::~Stream()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59105
 * Address: 0x0036a011  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:Stream
 * Source file candidate: Stream.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59105
 * Status: analysis listing
 */

0036a010 <_ZN6StreamD1Ev>:
  36a010:	4b03      	ldr	r3, [pc, #12]	(36a020 <_ZN6StreamD1Ev+0x10>)
  36a012:	4a04      	ldr	r2, [pc, #16]	(36a024 <_ZN6StreamD1Ev+0x14>)
  36a014:	447b      	add	r3, pc
  36a016:	589a      	ldr	r2, [r3, r2]
  36a018:	3208      	adds	r2, #8
  36a01a:	6002      	str	r2, [r0, #0]
  36a01c:	4770      	bx	lr
  36a01e:	46c0      	nop			(mov r8, r8)
  36a020:	00309b70 	.word	0x00309b70
  36a024:	00002348 	.word	0x00002348
