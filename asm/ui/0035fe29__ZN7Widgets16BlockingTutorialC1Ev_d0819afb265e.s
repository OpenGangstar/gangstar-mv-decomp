/* _ZN7Widgets16BlockingTutorialC1Ev
 * Widgets::BlockingTutorial::BlockingTutorial()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58268
 * Address: 0x0035fe29  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Widgets
 * Source file candidate: MenuWidget.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58268
 * Status: analysis listing
 */

0035fe28 <_ZN7Widgets16BlockingTutorialC1Ev>:
  35fe28:	b570      	push	{r4, r5, r6, lr}
  35fe2a:	4c07      	ldr	r4, [pc, #28]	(35fe48 <_ZN7Widgets16BlockingTutorialC1Ev+0x20>)
  35fe2c:	4907      	ldr	r1, [pc, #28]	(35fe4c <_ZN7Widgets16BlockingTutorialC1Ev+0x24>)
  35fe2e:	1c05      	adds	r5, r0, #0
  35fe30:	447c      	add	r4, pc
  35fe32:	1861      	adds	r1, r4, r1
  35fe34:	f7ff ffdc 	bl	35fdf0 <_ZN7Widgets8TutorialC2EPKc>
  35fe38:	4b05      	ldr	r3, [pc, #20]	(35fe50 <_ZN7Widgets16BlockingTutorialC1Ev+0x28>)
  35fe3a:	1c28      	adds	r0, r5, #0
  35fe3c:	58e3      	ldr	r3, [r4, r3]
  35fe3e:	3308      	adds	r3, #8
  35fe40:	602b      	str	r3, [r5, #0]
  35fe42:	2359      	movs	r3, #89
  35fe44:	622b      	str	r3, [r5, #32]
  35fe46:	bd70      	pop	{r4, r5, r6, pc}
  35fe48:	00313d54 	.word	0x00313d54
  35fe4c:	fff50598 	.word	0xfff50598
  35fe50:	00003468 	.word	0x00003468
