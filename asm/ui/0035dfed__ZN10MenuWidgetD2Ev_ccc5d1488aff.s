/* _ZN10MenuWidgetD2Ev
 * MenuWidget::~MenuWidget()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52546
 * Address: 0x0035dfed  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MenuWidget
 * Source file candidate: MenuWidget.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52546
 * Status: analysis listing
 */

0035dfec <_ZN10MenuWidgetD2Ev>:
  35dfec:	4b03      	ldr	r3, [pc, #12]	(35dffc <_ZN10MenuWidgetD2Ev+0x10>)
  35dfee:	4a04      	ldr	r2, [pc, #16]	(35e000 <_ZN10MenuWidgetD2Ev+0x14>)
  35dff0:	447b      	add	r3, pc
  35dff2:	589a      	ldr	r2, [r3, r2]
  35dff4:	3208      	adds	r2, #8
  35dff6:	6002      	str	r2, [r0, #0]
  35dff8:	4770      	bx	lr
  35dffa:	46c0      	nop			(mov r8, r8)
  35dffc:	00315b94 	.word	0x00315b94
  35e000:	000024cc 	.word	0x000024cc
