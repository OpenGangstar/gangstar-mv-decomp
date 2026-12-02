/* _ZN8RenderFX13GetControllerEi
 * RenderFX::GetController(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52122
 * Address: 0x003b098d  Size: 0xc
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:RenderFX; source-marker subsystem differs:ui
 * Source file candidate: menufx.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52122
 * Status: analysis listing
 */

003b098c <_ZN8RenderFX13GetControllerEi>:
  3b098c:	008b      	lsls	r3, r1, #2
  3b098e:	1859      	adds	r1, r3, r1
  3b0990:	00c9      	lsls	r1, r1, #3
  3b0992:	3158      	adds	r1, #88
  3b0994:	1840      	adds	r0, r0, r1
  3b0996:	4770      	bx	lr
