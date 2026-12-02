/* _ZN7Widgets9MapLegendC2Ev
 * Widgets::MapLegend::MapLegend()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49053
 * Address: 0x0035fac1  Size: 0x58
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Widgets
 * Source file candidate: MenuWidget.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49053
 * Status: analysis listing
 */

0035fac0 <_ZN7Widgets9MapLegendC2Ev>:
  35fac0:	b570      	push	{r4, r5, r6, lr}
  35fac2:	4d10      	ldr	r5, [pc, #64]	(35fb04 <_ZN7Widgets9MapLegendC2Ev+0x44>)
  35fac4:	4910      	ldr	r1, [pc, #64]	(35fb08 <_ZN7Widgets9MapLegendC2Ev+0x48>)
  35fac6:	1c04      	adds	r4, r0, #0
  35fac8:	447d      	add	r5, pc
  35faca:	1869      	adds	r1, r5, r1
  35facc:	f7ff fd12 	bl	35f4f4 <_ZN10MenuWidgetC2EPKc>
  35fad0:	4b0e      	ldr	r3, [pc, #56]	(35fb0c <_ZN7Widgets9MapLegendC2Ev+0x4c>)
  35fad2:	2200      	movs	r2, #0
  35fad4:	1c20      	adds	r0, r4, #0
  35fad6:	58eb      	ldr	r3, [r5, r3]
  35fad8:	3308      	adds	r3, #8
  35fada:	6023      	str	r3, [r4, #0]
  35fadc:	2334      	movs	r3, #52
  35fade:	54e2      	strb	r2, [r4, r3]
  35fae0:	4b0b      	ldr	r3, [pc, #44]	(35fb10 <_ZN7Widgets9MapLegendC2Ev+0x50>)
  35fae2:	6163      	str	r3, [r4, #20]
  35fae4:	3b01      	subs	r3, #1
  35fae6:	61a3      	str	r3, [r4, #24]
  35fae8:	3b07      	subs	r3, #7
  35faea:	61e3      	str	r3, [r4, #28]
  35faec:	2383      	movs	r3, #131
  35faee:	015b      	lsls	r3, r3, #5
  35faf0:	6223      	str	r3, [r4, #32]
  35faf2:	4b08      	ldr	r3, [pc, #32]	(35fb14 <_ZN7Widgets9MapLegendC2Ev+0x54>)
  35faf4:	6263      	str	r3, [r4, #36]
  35faf6:	3303      	adds	r3, #3
  35faf8:	62a3      	str	r3, [r4, #40]
  35fafa:	3b01      	subs	r3, #1
  35fafc:	62e3      	str	r3, [r4, #44]
  35fafe:	3b01      	subs	r3, #1
  35fb00:	6323      	str	r3, [r4, #48]
  35fb02:	bd70      	pop	{r4, r5, r6, pc}
  35fb04:	003140bc 	.word	0x003140bc
  35fb08:	fff50544 	.word	0xfff50544
  35fb0c:	00001370 	.word	0x00001370
  35fb10:	00001066 	.word	0x00001066
  35fb14:	00001061 	.word	0x00001061
