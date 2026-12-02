/* _ZN10AdpcmStateC2Ev
 * AdpcmState::AdpcmState()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69509
 * Address: 0x00564091  Size: 0xc
 * Instruction mode: Thumb
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:AdpcmState
 * Source file candidate: unassigned
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69509
 * Status: analysis listing
 */

00564090 <_ZN10AdpcmStateC2Ev>:
  564090:	2301      	movs	r3, #1
  564092:	425b      	negs	r3, r3
  564094:	8003      	strh	r3, [r0, #0]
  564096:	2300      	movs	r3, #0
  564098:	7083      	strb	r3, [r0, #2]
  56409a:	4770      	bx	lr
