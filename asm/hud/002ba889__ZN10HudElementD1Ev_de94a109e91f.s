/* _ZN10HudElementD1Ev
 * HudElement::~HudElement()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 72261
 * Address: 0x002ba889  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:HudElement
 * Source file candidate: HudElement.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 72261
 * Status: analysis listing
 */

002ba888 <_ZN10HudElementD1Ev>:
  2ba888:	4b07      	ldr	r3, [pc, #28]	(2ba8a8 <_ZN10HudElementD1Ev+0x20>)
  2ba88a:	4a08      	ldr	r2, [pc, #32]	(2ba8ac <_ZN10HudElementD1Ev+0x24>)
  2ba88c:	447b      	add	r3, pc
  2ba88e:	589a      	ldr	r2, [r3, r2]
  2ba890:	3270      	adds	r2, #112
  2ba892:	6082      	str	r2, [r0, #8]
  2ba894:	4a06      	ldr	r2, [pc, #24]	(2ba8b0 <_ZN10HudElementD1Ev+0x28>)
  2ba896:	589a      	ldr	r2, [r3, r2]
  2ba898:	3208      	adds	r2, #8
  2ba89a:	6042      	str	r2, [r0, #4]
  2ba89c:	4a05      	ldr	r2, [pc, #20]	(2ba8b4 <_ZN10HudElementD1Ev+0x2c>)
  2ba89e:	589a      	ldr	r2, [r3, r2]
  2ba8a0:	3208      	adds	r2, #8
  2ba8a2:	6002      	str	r2, [r0, #0]
  2ba8a4:	4770      	bx	lr
  2ba8a6:	46c0      	nop			(mov r8, r8)
  2ba8a8:	003b92f8 	.word	0x003b92f8
  2ba8ac:	00003484 	.word	0x00003484
  2ba8b0:	00002420 	.word	0x00002420
  2ba8b4:	00001d04 	.word	0x00001d04
