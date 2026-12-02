/* _ZN7Widgets11AchievementC1Ev
 * Widgets::Achievement::Achievement()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57562
 * Address: 0x0035fd59  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Widgets
 * Source file candidate: MenuWidget.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57562
 * Status: analysis listing
 */

0035fd58 <_ZN7Widgets11AchievementC1Ev>:
  35fd58:	b570      	push	{r4, r5, r6, lr}
  35fd5a:	4c08      	ldr	r4, [pc, #32]	(35fd7c <_ZN7Widgets11AchievementC1Ev+0x24>)
  35fd5c:	4908      	ldr	r1, [pc, #32]	(35fd80 <_ZN7Widgets11AchievementC1Ev+0x28>)
  35fd5e:	1c05      	adds	r5, r0, #0
  35fd60:	447c      	add	r4, pc
  35fd62:	1861      	adds	r1, r4, r1
  35fd64:	f7ff fbc6 	bl	35f4f4 <_ZN10MenuWidgetC2EPKc>
  35fd68:	4b06      	ldr	r3, [pc, #24]	(35fd84 <_ZN7Widgets11AchievementC1Ev+0x2c>)
  35fd6a:	1c28      	adds	r0, r5, #0
  35fd6c:	58e3      	ldr	r3, [r4, r3]
  35fd6e:	3308      	adds	r3, #8
  35fd70:	602b      	str	r3, [r5, #0]
  35fd72:	2301      	movs	r3, #1
  35fd74:	425b      	negs	r3, r3
  35fd76:	616b      	str	r3, [r5, #20]
  35fd78:	bd70      	pop	{r4, r5, r6, pc}
  35fd7a:	46c0      	nop			(mov r8, r8)
  35fd7c:	00313e24 	.word	0x00313e24
  35fd80:	fff50584 	.word	0xfff50584
  35fd84:	000025cc 	.word	0x000025cc
