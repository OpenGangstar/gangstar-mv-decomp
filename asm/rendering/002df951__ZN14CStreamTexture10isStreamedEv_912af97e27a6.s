/* _ZN14CStreamTexture10isStreamedEv
 * CStreamTexture::isStreamed()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70324
 * Address: 0x002df951  Size: 0xa
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CStreamTexture
 * Source file candidate: CStreamTexture.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70324
 * Status: analysis listing
 */

002df950 <_ZN14CStreamTexture10isStreamedEv>:
  2df950:	6bc0      	ldr	r0, [r0, #60]
  2df952:	3801      	subs	r0, #1
  2df954:	4243      	negs	r3, r0
  2df956:	4158      	adcs	r0, r3
  2df958:	4770      	bx	lr
