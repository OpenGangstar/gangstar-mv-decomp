/* _ZThn8_N10HudElement12processTouchEl
 * non-virtual thunk to HudElement::processTouch(long)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52947
 * Address: 0x002b9218  Size: 0x14
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:HudElement
 * Source file candidate: ArmorBar.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52947
 * Status: analysis listing
 */

002b9218 <_ZThn8_N10HudElement12processTouchEl>:
  2b9218:	c008      	stmia	r0!, {r3}
  2b921a:	e59f      	b.n	2b8d5c <_ZN11AnalogStickC2EP7ASpriteii+0x9c>
  2b921c:	c00c      	stmia	r0!, {r2, r3}
  2b921e:	e08f      	b.n	2b9340 <_ZN8ArmorBarD1Ev+0x8>
  2b9220:	0008      	lsls	r0, r1, #0
  2b9222:	e240      	b.n	2b96a6 <_ZN6CarBar6updateEd+0x36>
  2b9224:	ff1c e12f 	vrhadd.u16	d14, d12, d31
  2b9228:	00000009 	.word	0x00000009
