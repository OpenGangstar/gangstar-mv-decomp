/* _ZN8RenderFX20SetControllerEnabledEib
 * RenderFX::SetControllerEnabled(int, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56148
 * Address: 0x003b0999  Size: 0xe
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:RenderFX; source-marker subsystem differs:ui
 * Source file candidate: menufx.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56148
 * Status: analysis listing
 */

003b0998 <_ZN8RenderFX20SetControllerEnabledEib>:
  3b0998:	008b      	lsls	r3, r1, #2
  3b099a:	1859      	adds	r1, r3, r1
  3b099c:	00c9      	lsls	r1, r1, #3
  3b099e:	1840      	adds	r0, r0, r1
  3b09a0:	3078      	adds	r0, #120
  3b09a2:	7102      	strb	r2, [r0, #4]
  3b09a4:	4770      	bx	lr
