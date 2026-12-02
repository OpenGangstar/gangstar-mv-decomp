/* _ZN7Widgets5TitleC2Ev
 * Widgets::Title::Title()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49250
 * Address: 0x0035ff01  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Widgets
 * Source file candidate: MenuWidget.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49250
 * Status: analysis listing
 */

0035ff00 <_ZN7Widgets5TitleC2Ev>:
  35ff00:	b570      	push	{r4, r5, r6, lr}
  35ff02:	4c08      	ldr	r4, [pc, #32]	(35ff24 <_ZN7Widgets5TitleC2Ev+0x24>)
  35ff04:	4908      	ldr	r1, [pc, #32]	(35ff28 <_ZN7Widgets5TitleC2Ev+0x28>)
  35ff06:	1c05      	adds	r5, r0, #0
  35ff08:	447c      	add	r4, pc
  35ff0a:	1861      	adds	r1, r4, r1
  35ff0c:	f7ff faf2 	bl	35f4f4 <_ZN10MenuWidgetC2EPKc>
  35ff10:	4b06      	ldr	r3, [pc, #24]	(35ff2c <_ZN7Widgets5TitleC2Ev+0x2c>)
  35ff12:	1c28      	adds	r0, r5, #0
  35ff14:	58e3      	ldr	r3, [r4, r3]
  35ff16:	3308      	adds	r3, #8
  35ff18:	602b      	str	r3, [r5, #0]
  35ff1a:	2301      	movs	r3, #1
  35ff1c:	425b      	negs	r3, r3
  35ff1e:	616b      	str	r3, [r5, #20]
  35ff20:	bd70      	pop	{r4, r5, r6, pc}
  35ff22:	46c0      	nop			(mov r8, r8)
  35ff24:	00313c7c 	.word	0x00313c7c
  35ff28:	fff505bc 	.word	0xfff505bc
  35ff2c:	00001888 	.word	0x00001888
