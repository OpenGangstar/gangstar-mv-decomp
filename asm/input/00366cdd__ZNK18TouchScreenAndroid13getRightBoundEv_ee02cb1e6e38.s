/* _ZNK18TouchScreenAndroid13getRightBoundEv
 * TouchScreenAndroid::getRightBound() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46472
 * Address: 0x00366cdd  Size: 0xc
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:TouchScreenAndroid
 * Source file candidate: TouchScreenAndroid.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46472
 * Status: analysis listing
 */

00366cdc <_ZNK18TouchScreenAndroid13getRightBoundEv>:
  366cdc:	23ed      	movs	r3, #237
  366cde:	005b      	lsls	r3, r3, #1
  366ce0:	5ac0      	ldrh	r0, [r0, r3]
  366ce2:	0400      	lsls	r0, r0, #16
  366ce4:	1400      	asrs	r0, r0, #16
  366ce6:	4770      	bx	lr
