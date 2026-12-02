/* _ZNK8RenderFX8GetAlphaEPN7gameswf9characterE
 * RenderFX::GetAlpha(gameswf::character*) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57890
 * Address: 0x003b09cd  Size: 0xc
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:RenderFX; source-marker subsystem differs:ui
 * Source file candidate: menufx.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57890
 * Status: analysis listing
 */

003b09cc <_ZNK8RenderFX8GetAlphaEPN7gameswf9characterE>:
  3b09cc:	2000      	movs	r0, #0
  3b09ce:	2900      	cmp	r1, #0
  3b09d0:	d001      	beq.n	3b09d6 <_ZNK8RenderFX8GetAlphaEPN7gameswf9characterE+0xa>
  3b09d2:	6d8b      	ldr	r3, [r1, #88]
  3b09d4:	6998      	ldr	r0, [r3, #24]
  3b09d6:	4770      	bx	lr
