/* _ZN7Widgets8ControlsC2Ev
 * Widgets::Controls::Controls()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49681
 * Address: 0x0035f791  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Widgets
 * Source file candidate: MenuWidget.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49681
 * Status: analysis listing
 */

0035f790 <_ZN7Widgets8ControlsC2Ev>:
  35f790:	b570      	push	{r4, r5, r6, lr}
  35f792:	4d08      	ldr	r5, [pc, #32]	(35f7b4 <_ZN7Widgets8ControlsC2Ev+0x24>)
  35f794:	4908      	ldr	r1, [pc, #32]	(35f7b8 <_ZN7Widgets8ControlsC2Ev+0x28>)
  35f796:	1c04      	adds	r4, r0, #0
  35f798:	447d      	add	r5, pc
  35f79a:	1869      	adds	r1, r5, r1
  35f79c:	f7ff feaa 	bl	35f4f4 <_ZN10MenuWidgetC2EPKc>
  35f7a0:	4b06      	ldr	r3, [pc, #24]	(35f7bc <_ZN7Widgets8ControlsC2Ev+0x2c>)
  35f7a2:	1c20      	adds	r0, r4, #0
  35f7a4:	58eb      	ldr	r3, [r5, r3]
  35f7a6:	3308      	adds	r3, #8
  35f7a8:	6023      	str	r3, [r4, #0]
  35f7aa:	2301      	movs	r3, #1
  35f7ac:	425b      	negs	r3, r3
  35f7ae:	6163      	str	r3, [r4, #20]
  35f7b0:	61a3      	str	r3, [r4, #24]
  35f7b2:	bd70      	pop	{r4, r5, r6, pc}
  35f7b4:	003143ec 	.word	0x003143ec
  35f7b8:	fff504d0 	.word	0xfff504d0
  35f7bc:	00001168 	.word	0x00001168
