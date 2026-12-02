/* _ZThn4_NK11RetroEffect15getDrawingLayerEv
 * non-virtual thunk to RetroEffect::getDrawingLayer() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64108
 * Address: 0x002bcf9c  Size: 0x14
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:RetroEffect
 * Source file candidate: RetroEffect.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64108
 * Status: analysis listing
 */

002bcf9c <_ZThn4_NK11RetroEffect15getDrawingLayerEv>:
  2bcf9c:	c008      	stmia	r0!, {r3}
  2bcf9e:	e59f      	b.n	2bcae0 <_ZNK7MiniMap6draw2dEv+0x2e0>
  2bcfa0:	c00c      	stmia	r0!, {r2, r3}
  2bcfa2:	e08f      	b.n	2bd0c4 <_ZN11RetroEffectC1Ev+0x50>
  2bcfa4:	0004      	lsls	r4, r0, #0
  2bcfa6:	e240      	b.n	2bd42a <_ZNK11RetroEffect6draw2dEv+0x162>
  2bcfa8:	ff1c e12f 	vrhadd.u16	d14, d12, d31
  2bcfac:	00000009 	.word	0x00000009
