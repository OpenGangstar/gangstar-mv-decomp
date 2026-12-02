/* _ZN7Widgets16BlockingTutorialC2Ev
 * Widgets::BlockingTutorial::BlockingTutorial()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50251
 * Address: 0x0035fe55  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Widgets
 * Source file candidate: MenuWidget.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50251
 * Status: analysis listing
 */

0035fe54 <_ZN7Widgets16BlockingTutorialC2Ev>:
  35fe54:	b570      	push	{r4, r5, r6, lr}
  35fe56:	4c07      	ldr	r4, [pc, #28]	(35fe74 <_ZN7Widgets16BlockingTutorialC2Ev+0x20>)
  35fe58:	4907      	ldr	r1, [pc, #28]	(35fe78 <_ZN7Widgets16BlockingTutorialC2Ev+0x24>)
  35fe5a:	1c05      	adds	r5, r0, #0
  35fe5c:	447c      	add	r4, pc
  35fe5e:	1861      	adds	r1, r4, r1
  35fe60:	f7ff ffc6 	bl	35fdf0 <_ZN7Widgets8TutorialC2EPKc>
  35fe64:	4b05      	ldr	r3, [pc, #20]	(35fe7c <_ZN7Widgets16BlockingTutorialC2Ev+0x28>)
  35fe66:	1c28      	adds	r0, r5, #0
  35fe68:	58e3      	ldr	r3, [r4, r3]
  35fe6a:	3308      	adds	r3, #8
  35fe6c:	602b      	str	r3, [r5, #0]
  35fe6e:	2359      	movs	r3, #89
  35fe70:	622b      	str	r3, [r5, #32]
  35fe72:	bd70      	pop	{r4, r5, r6, pc}
  35fe74:	00313d28 	.word	0x00313d28
  35fe78:	fff50598 	.word	0xfff50598
  35fe7c:	00003468 	.word	0x00003468
