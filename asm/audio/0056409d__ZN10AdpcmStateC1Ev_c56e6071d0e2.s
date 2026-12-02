/* _ZN10AdpcmStateC1Ev
 * AdpcmState::AdpcmState()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58340
 * Address: 0x0056409d  Size: 0xc
 * Instruction mode: Thumb
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:AdpcmState
 * Source file candidate: AdpcmState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58340
 * Status: analysis listing
 */

0056409c <_ZN10AdpcmStateC1Ev>:
  56409c:	2301      	movs	r3, #1
  56409e:	425b      	negs	r3, r3
  5640a0:	8003      	strh	r3, [r0, #0]
  5640a2:	2300      	movs	r3, #0
  5640a4:	7083      	strb	r3, [r0, #2]
  5640a6:	4770      	bx	lr
