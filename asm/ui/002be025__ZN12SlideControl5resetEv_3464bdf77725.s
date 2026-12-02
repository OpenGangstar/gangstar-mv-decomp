/* _ZN12SlideControl5resetEv
 * SlideControl::reset()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47922
 * Address: 0x002be025  Size: 0x12
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:SlideControl
 * Source file candidate: SlideControl.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47922
 * Status: analysis listing
 */

002be024 <_ZN12SlideControl5resetEv>:
  2be024:	68c3      	ldr	r3, [r0, #12]
  2be026:	2202      	movs	r2, #2
  2be028:	4393      	bics	r3, r2
  2be02a:	60c3      	str	r3, [r0, #12]
  2be02c:	2300      	movs	r3, #0
  2be02e:	66c3      	str	r3, [r0, #108]
  2be030:	6703      	str	r3, [r0, #112]
  2be032:	6743      	str	r3, [r0, #116]
  2be034:	4770      	bx	lr
