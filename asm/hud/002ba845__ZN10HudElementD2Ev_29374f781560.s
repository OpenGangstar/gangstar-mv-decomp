/* _ZN10HudElementD2Ev
 * HudElement::~HudElement()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57495
 * Address: 0x002ba845  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:HudElement
 * Source file candidate: HudElement.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57495
 * Status: analysis listing
 */

002ba844 <_ZN10HudElementD2Ev>:
  2ba844:	4b07      	ldr	r3, [pc, #28]	(2ba864 <_ZN10HudElementD2Ev+0x20>)
  2ba846:	4a08      	ldr	r2, [pc, #32]	(2ba868 <_ZN10HudElementD2Ev+0x24>)
  2ba848:	447b      	add	r3, pc
  2ba84a:	589a      	ldr	r2, [r3, r2]
  2ba84c:	3270      	adds	r2, #112
  2ba84e:	6082      	str	r2, [r0, #8]
  2ba850:	4a06      	ldr	r2, [pc, #24]	(2ba86c <_ZN10HudElementD2Ev+0x28>)
  2ba852:	589a      	ldr	r2, [r3, r2]
  2ba854:	3208      	adds	r2, #8
  2ba856:	6042      	str	r2, [r0, #4]
  2ba858:	4a05      	ldr	r2, [pc, #20]	(2ba870 <_ZN10HudElementD2Ev+0x2c>)
  2ba85a:	589a      	ldr	r2, [r3, r2]
  2ba85c:	3208      	adds	r2, #8
  2ba85e:	6002      	str	r2, [r0, #0]
  2ba860:	4770      	bx	lr
  2ba862:	46c0      	nop			(mov r8, r8)
  2ba864:	003b933c 	.word	0x003b933c
  2ba868:	00003484 	.word	0x00003484
  2ba86c:	00002420 	.word	0x00002420
  2ba870:	00001d04 	.word	0x00001d04
