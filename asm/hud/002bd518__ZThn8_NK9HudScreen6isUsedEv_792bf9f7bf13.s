/* _ZThn8_NK9HudScreen6isUsedEv
 * non-virtual thunk to HudScreen::isUsed() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56752
 * Address: 0x002bd518  Size: 0x14
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:HudScreen; source-marker subsystem differs:ui
 * Source file candidate: Screen.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56752
 * Status: analysis listing
 */

002bd518 <_ZThn8_NK9HudScreen6isUsedEv>:
  2bd518:	c008      	stmia	r0!, {r3}
  2bd51a:	e59f      	b.n	2bd05c <_ZN11RetroEffectD2Ev+0x1c>
  2bd51c:	c00c      	stmia	r0!, {r2, r3}
  2bd51e:	e08f      	b.n	2bd640 <_ZN9HudScreen16setupScreenZonesEv+0xb8>
  2bd520:	0008      	lsls	r0, r1, #0
  2bd522:	e240      	b.n	2bd9a6 <_ZNK9HudScreen16getClickedTargetEN6glitch4core6line3dIfEEb+0xaa>
  2bd524:	ff1c e12f 	vrhadd.u16	d14, d12, d31
  2bd528:	00000009 	.word	0x00000009
