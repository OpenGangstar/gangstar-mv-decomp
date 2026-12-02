/* _ZN7Widgets11AchievementC2Ev
 * Widgets::Achievement::Achievement()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62359
 * Address: 0x0035fd89  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Widgets
 * Source file candidate: MenuWidget.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62359
 * Status: analysis listing
 */

0035fd88 <_ZN7Widgets11AchievementC2Ev>:
  35fd88:	b570      	push	{r4, r5, r6, lr}
  35fd8a:	4c08      	ldr	r4, [pc, #32]	(35fdac <_ZN7Widgets11AchievementC2Ev+0x24>)
  35fd8c:	4908      	ldr	r1, [pc, #32]	(35fdb0 <_ZN7Widgets11AchievementC2Ev+0x28>)
  35fd8e:	1c05      	adds	r5, r0, #0
  35fd90:	447c      	add	r4, pc
  35fd92:	1861      	adds	r1, r4, r1
  35fd94:	f7ff fbae 	bl	35f4f4 <_ZN10MenuWidgetC2EPKc>
  35fd98:	4b06      	ldr	r3, [pc, #24]	(35fdb4 <_ZN7Widgets11AchievementC2Ev+0x2c>)
  35fd9a:	1c28      	adds	r0, r5, #0
  35fd9c:	58e3      	ldr	r3, [r4, r3]
  35fd9e:	3308      	adds	r3, #8
  35fda0:	602b      	str	r3, [r5, #0]
  35fda2:	2301      	movs	r3, #1
  35fda4:	425b      	negs	r3, r3
  35fda6:	616b      	str	r3, [r5, #20]
  35fda8:	bd70      	pop	{r4, r5, r6, pc}
  35fdaa:	46c0      	nop			(mov r8, r8)
  35fdac:	00313df4 	.word	0x00313df4
  35fdb0:	fff50584 	.word	0xfff50584
  35fdb4:	000025cc 	.word	0x000025cc
