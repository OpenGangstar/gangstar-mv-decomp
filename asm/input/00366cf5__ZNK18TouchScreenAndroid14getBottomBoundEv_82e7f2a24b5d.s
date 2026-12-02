/* _ZNK18TouchScreenAndroid14getBottomBoundEv
 * TouchScreenAndroid::getBottomBound() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54946
 * Address: 0x00366cf5  Size: 0xc
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:TouchScreenAndroid
 * Source file candidate: TouchScreenAndroid.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54946
 * Status: analysis listing
 */

00366cf4 <_ZNK18TouchScreenAndroid14getBottomBoundEv>:
  366cf4:	23ef      	movs	r3, #239
  366cf6:	005b      	lsls	r3, r3, #1
  366cf8:	5ac0      	ldrh	r0, [r0, r3]
  366cfa:	0400      	lsls	r0, r0, #16
  366cfc:	1400      	asrs	r0, r0, #16
  366cfe:	4770      	bx	lr
