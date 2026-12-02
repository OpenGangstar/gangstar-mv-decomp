/* _ZN7Widgets8TutorialC2EPKc
 * Widgets::Tutorial::Tutorial(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50413
 * Address: 0x0035fdf1  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Widgets
 * Source file candidate: MenuWidget.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50413
 * Status: analysis listing
 */

0035fdf0 <_ZN7Widgets8TutorialC2EPKc>:
  35fdf0:	b570      	push	{r4, r5, r6, lr}
  35fdf2:	4d0b      	ldr	r5, [pc, #44]	(35fe20 <_ZN7Widgets8TutorialC2EPKc+0x30>)
  35fdf4:	1c04      	adds	r4, r0, #0
  35fdf6:	f7ff fb7d 	bl	35f4f4 <_ZN10MenuWidgetC2EPKc>
  35fdfa:	4b0a      	ldr	r3, [pc, #40]	(35fe24 <_ZN7Widgets8TutorialC2EPKc+0x34>)
  35fdfc:	447d      	add	r5, pc
  35fdfe:	224b      	movs	r2, #75
  35fe00:	58eb      	ldr	r3, [r5, r3]
  35fe02:	6222      	str	r2, [r4, #32]
  35fe04:	2224      	movs	r2, #36
  35fe06:	3308      	adds	r3, #8
  35fe08:	6023      	str	r3, [r4, #0]
  35fe0a:	2301      	movs	r3, #1
  35fe0c:	425b      	negs	r3, r3
  35fe0e:	6163      	str	r3, [r4, #20]
  35fe10:	2300      	movs	r3, #0
  35fe12:	1c20      	adds	r0, r4, #0
  35fe14:	61a3      	str	r3, [r4, #24]
  35fe16:	61e3      	str	r3, [r4, #28]
  35fe18:	54a3      	strb	r3, [r4, r2]
  35fe1a:	62a3      	str	r3, [r4, #40]
  35fe1c:	bd70      	pop	{r4, r5, r6, pc}
  35fe1e:	46c0      	nop			(mov r8, r8)
  35fe20:	00313d88 	.word	0x00313d88
  35fe24:	00002828 	.word	0x00002828
