/* _ZN7Widgets10StatisticsC2Ev
 * Widgets::Statistics::Statistics()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50450
 * Address: 0x00360085  Size: 0x64
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Widgets
 * Source file candidate: MenuWidget.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50450
 * Status: analysis listing
 */

00360084 <_ZN7Widgets10StatisticsC2Ev>:
  360084:	b570      	push	{r4, r5, r6, lr}
  360086:	4d14      	ldr	r5, [pc, #80]	(3600d8 <_ZN7Widgets10StatisticsC2Ev+0x54>)
  360088:	4914      	ldr	r1, [pc, #80]	(3600dc <_ZN7Widgets10StatisticsC2Ev+0x58>)
  36008a:	1c04      	adds	r4, r0, #0
  36008c:	447d      	add	r5, pc
  36008e:	1869      	adds	r1, r5, r1
  360090:	f7ff fa30 	bl	35f4f4 <_ZN10MenuWidgetC2EPKc>
  360094:	4b12      	ldr	r3, [pc, #72]	(3600e0 <_ZN7Widgets10StatisticsC2Ev+0x5c>)
  360096:	2101      	movs	r1, #1
  360098:	4249      	negs	r1, r1
  36009a:	58eb      	ldr	r3, [r5, r3]
  36009c:	1c20      	adds	r0, r4, #0
  36009e:	2280      	movs	r2, #128
  3600a0:	3308      	adds	r3, #8
  3600a2:	6023      	str	r3, [r4, #0]
  3600a4:	2300      	movs	r3, #0
  3600a6:	6163      	str	r3, [r4, #20]
  3600a8:	61e3      	str	r3, [r4, #28]
  3600aa:	6223      	str	r3, [r4, #32]
  3600ac:	6263      	str	r3, [r4, #36]
  3600ae:	6623      	str	r3, [r4, #96]
  3600b0:	61a1      	str	r1, [r4, #24]
  3600b2:	0052      	lsls	r2, r2, #1
  3600b4:	3064      	adds	r0, #100
  3600b6:	f71e ec50 	blx	27e958 <_stack+0x1fe958>
  3600ba:	490a      	ldr	r1, [pc, #40]	(3600e4 <_ZN7Widgets10StatisticsC2Ev+0x60>)
  3600bc:	68a0      	ldr	r0, [r4, #8]
  3600be:	1869      	adds	r1, r5, r1
  3600c0:	f051 fbd6 	bl	3b1870 <_ZN8RenderFX4FindEPKc>
  3600c4:	2200      	movs	r2, #0
  3600c6:	1c01      	adds	r1, r0, #0
  3600c8:	6260      	str	r0, [r4, #36]
  3600ca:	2300      	movs	r3, #0
  3600cc:	68a0      	ldr	r0, [r4, #8]
  3600ce:	f050 fc9d 	bl	3b0a0c <_ZN8RenderFX9GotoFrameEPN7gameswf9characterEib>
  3600d2:	1c20      	adds	r0, r4, #0
  3600d4:	bd70      	pop	{r4, r5, r6, pc}
  3600d6:	46c0      	nop			(mov r8, r8)
  3600d8:	00313af8 	.word	0x00313af8
  3600dc:	fff505dc 	.word	0xfff505dc
  3600e0:	00001264 	.word	0x00001264
  3600e4:	fff505f0 	.word	0xfff505f0
