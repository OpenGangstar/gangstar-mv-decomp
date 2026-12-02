/* _ZN9HudScreen10resetTouchEv
 * HudScreen::resetTouch()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62708
 * Address: 0x002bd535  Size: 0xa
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:HudScreen; source-marker subsystem differs:ui
 * Source file candidate: Screen.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62708
 * Status: analysis listing
 */

002bd534 <_ZN9HudScreen10resetTouchEv>:
  2bd534:	2300      	movs	r3, #0
  2bd536:	225a      	movs	r2, #90
  2bd538:	65c3      	str	r3, [r0, #92]
  2bd53a:	5483      	strb	r3, [r0, r2]
  2bd53c:	4770      	bx	lr
