/* _ZNK18TouchScreenAndroid11getTopBoundEv
 * TouchScreenAndroid::getTopBound() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63001
 * Address: 0x00366ce9  Size: 0xc
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:TouchScreenAndroid
 * Source file candidate: TouchScreenAndroid.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63001
 * Status: analysis listing
 */

00366ce8 <_ZNK18TouchScreenAndroid11getTopBoundEv>:
  366ce8:	23ee      	movs	r3, #238
  366cea:	005b      	lsls	r3, r3, #1
  366cec:	5ac0      	ldrh	r0, [r0, r3]
  366cee:	0400      	lsls	r0, r0, #16
  366cf0:	1400      	asrs	r0, r0, #16
  366cf2:	4770      	bx	lr
