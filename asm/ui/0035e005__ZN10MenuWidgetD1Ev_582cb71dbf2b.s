/* _ZN10MenuWidgetD1Ev
 * MenuWidget::~MenuWidget()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63134
 * Address: 0x0035e005  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MenuWidget
 * Source file candidate: MenuWidget.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63134
 * Status: analysis listing
 */

0035e004 <_ZN10MenuWidgetD1Ev>:
  35e004:	4b03      	ldr	r3, [pc, #12]	(35e014 <_ZN10MenuWidgetD1Ev+0x10>)
  35e006:	4a04      	ldr	r2, [pc, #16]	(35e018 <_ZN10MenuWidgetD1Ev+0x14>)
  35e008:	447b      	add	r3, pc
  35e00a:	589a      	ldr	r2, [r3, r2]
  35e00c:	3208      	adds	r2, #8
  35e00e:	6002      	str	r2, [r0, #0]
  35e010:	4770      	bx	lr
  35e012:	46c0      	nop			(mov r8, r8)
  35e014:	00315b7c 	.word	0x00315b7c
  35e018:	000024cc 	.word	0x000024cc
