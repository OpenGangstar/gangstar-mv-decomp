/* _ZN14CStreamTexture11isStreamingEv
 * CStreamTexture::isStreaming()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62539
 * Address: 0x002df949  Size: 0x8
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CStreamTexture
 * Source file candidate: CStreamTexture.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62539
 * Status: analysis listing
 */

002df948 <_ZN14CStreamTexture11isStreamingEv>:
  2df948:	6bc0      	ldr	r0, [r0, #60]
  2df94a:	4243      	negs	r3, r0
  2df94c:	4158      	adcs	r0, r3
  2df94e:	4770      	bx	lr
