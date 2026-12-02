/* _ZN7Widgets9MapLegendC1Ev
 * Widgets::MapLegend::MapLegend()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48318
 * Address: 0x0035fa69  Size: 0x58
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Widgets
 * Source file candidate: MenuWidget.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48318
 * Status: analysis listing
 */

0035fa68 <_ZN7Widgets9MapLegendC1Ev>:
  35fa68:	b570      	push	{r4, r5, r6, lr}
  35fa6a:	4d10      	ldr	r5, [pc, #64]	(35faac <_ZN7Widgets9MapLegendC1Ev+0x44>)
  35fa6c:	4910      	ldr	r1, [pc, #64]	(35fab0 <_ZN7Widgets9MapLegendC1Ev+0x48>)
  35fa6e:	1c04      	adds	r4, r0, #0
  35fa70:	447d      	add	r5, pc
  35fa72:	1869      	adds	r1, r5, r1
  35fa74:	f7ff fd3e 	bl	35f4f4 <_ZN10MenuWidgetC2EPKc>
  35fa78:	4b0e      	ldr	r3, [pc, #56]	(35fab4 <_ZN7Widgets9MapLegendC1Ev+0x4c>)
  35fa7a:	2200      	movs	r2, #0
  35fa7c:	1c20      	adds	r0, r4, #0
  35fa7e:	58eb      	ldr	r3, [r5, r3]
  35fa80:	3308      	adds	r3, #8
  35fa82:	6023      	str	r3, [r4, #0]
  35fa84:	2334      	movs	r3, #52
  35fa86:	54e2      	strb	r2, [r4, r3]
  35fa88:	4b0b      	ldr	r3, [pc, #44]	(35fab8 <_ZN7Widgets9MapLegendC1Ev+0x50>)
  35fa8a:	6163      	str	r3, [r4, #20]
  35fa8c:	3b01      	subs	r3, #1
  35fa8e:	61a3      	str	r3, [r4, #24]
  35fa90:	3b07      	subs	r3, #7
  35fa92:	61e3      	str	r3, [r4, #28]
  35fa94:	2383      	movs	r3, #131
  35fa96:	015b      	lsls	r3, r3, #5
  35fa98:	6223      	str	r3, [r4, #32]
  35fa9a:	4b08      	ldr	r3, [pc, #32]	(35fabc <_ZN7Widgets9MapLegendC1Ev+0x54>)
  35fa9c:	6263      	str	r3, [r4, #36]
  35fa9e:	3303      	adds	r3, #3
  35faa0:	62a3      	str	r3, [r4, #40]
  35faa2:	3b01      	subs	r3, #1
  35faa4:	62e3      	str	r3, [r4, #44]
  35faa6:	3b01      	subs	r3, #1
  35faa8:	6323      	str	r3, [r4, #48]
  35faaa:	bd70      	pop	{r4, r5, r6, pc}
  35faac:	00314114 	.word	0x00314114
  35fab0:	fff50544 	.word	0xfff50544
  35fab4:	00001370 	.word	0x00001370
  35fab8:	00001066 	.word	0x00001066
  35fabc:	00001061 	.word	0x00001061
