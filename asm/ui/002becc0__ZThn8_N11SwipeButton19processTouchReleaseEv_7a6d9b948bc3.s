/* _ZThn8_N11SwipeButton19processTouchReleaseEv
 * non-virtual thunk to SwipeButton::processTouchRelease()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64299
 * Address: 0x002becc0  Size: 0x14
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:SwipeButton
 * Source file candidate: SwipeButton.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64299
 * Status: analysis listing
 */

002becc0 <_ZThn8_N11SwipeButton19processTouchReleaseEv>:
  2becc0:	c008      	stmia	r0!, {r3}
  2becc2:	e59f      	b.n	2be804 <_ZN12SlideControlC2EP7ASpriteiiNS_16SlideControlModeE+0x44>
  2becc4:	c00c      	stmia	r0!, {r2, r3}
  2becc6:	e08f      	b.n	2bede8 <_ZN11SwipeButton6updateEd+0x80>
  2becc8:	0008      	lsls	r0, r1, #0
  2becca:	e240      	b.n	2bf14e <_ZN6glitch4core8CMatrix4IfE18setRotationRadiansERKNS0_8vector3dIfEE+0xd6>
  2beccc:	ff1c e12f 	vrhadd.u16	d14, d12, d31
  2becd0:	00000009 	.word	0x00000009
