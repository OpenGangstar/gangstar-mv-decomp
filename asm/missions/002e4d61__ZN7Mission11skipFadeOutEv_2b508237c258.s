/* _ZN7Mission11skipFadeOutEv
 * Mission::skipFadeOut()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56163
 * Address: 0x002e4d61  Size: 0x8
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:Mission
 * Source file candidate: Mission.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56163
 * Status: analysis listing
 */

002e4d60 <_ZN7Mission11skipFadeOutEv>:
  2e4d60:	2201      	movs	r2, #1
  2e4d62:	2385      	movs	r3, #133
  2e4d64:	54c2      	strb	r2, [r0, r3]
  2e4d66:	4770      	bx	lr
