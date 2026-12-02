/* _ZNK7Vehicle13LightNodeInfo9IsVisibleEv
 * Vehicle::LightNodeInfo::IsVisible() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60751
 * Address: 0x00345aa1  Size: 0x1c
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60751
 * Status: analysis listing
 */

00345aa0 <_ZNK7Vehicle13LightNodeInfo9IsVisibleEv>:
  345aa0:	6842      	ldr	r2, [r0, #4]
  345aa2:	2a00      	cmp	r2, #0
  345aa4:	d005      	beq.n	345ab2 <_ZNK7Vehicle13LightNodeInfo9IsVisibleEv+0x12>
  345aa6:	238e      	movs	r3, #142
  345aa8:	005b      	lsls	r3, r3, #1
  345aaa:	58d0      	ldr	r0, [r2, r3]
  345aac:	2301      	movs	r3, #1
  345aae:	4018      	ands	r0, r3
  345ab0:	4770      	bx	lr
  345ab2:	6882      	ldr	r2, [r0, #8]
  345ab4:	2000      	movs	r0, #0
  345ab6:	2a00      	cmp	r2, #0
  345ab8:	d1f5      	bne.n	345aa6 <_ZNK7Vehicle13LightNodeInfo9IsVisibleEv+0x6>
  345aba:	e7f9      	b.n	345ab0 <_ZNK7Vehicle13LightNodeInfo9IsVisibleEv+0x10>
