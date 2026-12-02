/* _ZN8RenderFX23SetTextBufferingEnabledEb
 * RenderFX::SetTextBufferingEnabled(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52636
 * Address: 0x003b09bd  Size: 0x8
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:RenderFX; source-marker subsystem differs:ui
 * Source file candidate: menufx.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52636
 * Status: analysis listing
 */

003b09bc <_ZN8RenderFX23SetTextBufferingEnabledEb>:
  3b09bc:	6bc2      	ldr	r2, [r0, #60]
  3b09be:	2385      	movs	r3, #133
  3b09c0:	54d1      	strb	r1, [r2, r3]
  3b09c2:	4770      	bx	lr
