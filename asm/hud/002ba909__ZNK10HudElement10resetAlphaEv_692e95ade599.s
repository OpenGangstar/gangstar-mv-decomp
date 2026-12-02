/* _ZNK10HudElement10resetAlphaEv
 * HudElement::resetAlpha() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66424
 * Address: 0x002ba909  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:HudElement
 * Source file candidate: HudElement.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66424
 * Status: analysis listing
 */

002ba908 <_ZNK10HudElement10resetAlphaEv>:
  2ba908:	4b03      	ldr	r3, [pc, #12]	(2ba918 <_ZNK10HudElement10resetAlphaEv+0x10>)
  2ba90a:	4a04      	ldr	r2, [pc, #16]	(2ba91c <_ZNK10HudElement10resetAlphaEv+0x14>)
  2ba90c:	447b      	add	r3, pc
  2ba90e:	589b      	ldr	r3, [r3, r2]
  2ba910:	2200      	movs	r2, #0
  2ba912:	601a      	str	r2, [r3, #0]
  2ba914:	4770      	bx	lr
  2ba916:	46c0      	nop			(mov r8, r8)
  2ba918:	003b9278 	.word	0x003b9278
  2ba91c:	000017cc 	.word	0x000017cc
