/* _ZN7Widgets8ControlsC1Ev
 * Widgets::Controls::Controls()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67773
 * Address: 0x0035f761  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Widgets
 * Source file candidate: MenuWidget.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67773
 * Status: analysis listing
 */

0035f760 <_ZN7Widgets8ControlsC1Ev>:
  35f760:	b570      	push	{r4, r5, r6, lr}
  35f762:	4d08      	ldr	r5, [pc, #32]	(35f784 <_ZN7Widgets8ControlsC1Ev+0x24>)
  35f764:	4908      	ldr	r1, [pc, #32]	(35f788 <_ZN7Widgets8ControlsC1Ev+0x28>)
  35f766:	1c04      	adds	r4, r0, #0
  35f768:	447d      	add	r5, pc
  35f76a:	1869      	adds	r1, r5, r1
  35f76c:	f7ff fec2 	bl	35f4f4 <_ZN10MenuWidgetC2EPKc>
  35f770:	4b06      	ldr	r3, [pc, #24]	(35f78c <_ZN7Widgets8ControlsC1Ev+0x2c>)
  35f772:	1c20      	adds	r0, r4, #0
  35f774:	58eb      	ldr	r3, [r5, r3]
  35f776:	3308      	adds	r3, #8
  35f778:	6023      	str	r3, [r4, #0]
  35f77a:	2301      	movs	r3, #1
  35f77c:	425b      	negs	r3, r3
  35f77e:	6163      	str	r3, [r4, #20]
  35f780:	61a3      	str	r3, [r4, #24]
  35f782:	bd70      	pop	{r4, r5, r6, pc}
  35f784:	0031441c 	.word	0x0031441c
  35f788:	fff504d0 	.word	0xfff504d0
  35f78c:	00001168 	.word	0x00001168
