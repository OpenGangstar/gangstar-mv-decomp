/* _ZN8RenderFX23SetRenderCachingEnabledEb
 * RenderFX::SetRenderCachingEnabled(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50545
 * Address: 0x003b09c5  Size: 0x8
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:RenderFX; source-marker subsystem differs:ui
 * Source file candidate: menufx.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50545
 * Status: analysis listing
 */

003b09c4 <_ZN8RenderFX23SetRenderCachingEnabledEb>:
  3b09c4:	6b82      	ldr	r2, [r0, #56]
  3b09c6:	2398      	movs	r3, #152
  3b09c8:	54d1      	strb	r1, [r2, r3]
  3b09ca:	4770      	bx	lr
