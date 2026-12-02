/* _ZNK18TouchScreenAndroid12getLeftBoundEv
 * TouchScreenAndroid::getLeftBound() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60199
 * Address: 0x00366cd1  Size: 0xc
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:TouchScreenAndroid
 * Source file candidate: TouchScreenAndroid.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60199
 * Status: analysis listing
 */

00366cd0 <_ZNK18TouchScreenAndroid12getLeftBoundEv>:
  366cd0:	23ec      	movs	r3, #236
  366cd2:	005b      	lsls	r3, r3, #1
  366cd4:	5ac0      	ldrh	r0, [r0, r3]
  366cd6:	0400      	lsls	r0, r0, #16
  366cd8:	1400      	asrs	r0, r0, #16
  366cda:	4770      	bx	lr
