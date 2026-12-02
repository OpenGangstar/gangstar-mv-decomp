/* _ZN7Widgets8TutorialC1EPKc
 * Widgets::Tutorial::Tutorial(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63871
 * Address: 0x0035fdb9  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Widgets
 * Source file candidate: MenuWidget.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63871
 * Status: analysis listing
 */

0035fdb8 <_ZN7Widgets8TutorialC1EPKc>:
  35fdb8:	b570      	push	{r4, r5, r6, lr}
  35fdba:	4d0b      	ldr	r5, [pc, #44]	(35fde8 <_ZN7Widgets8TutorialC1EPKc+0x30>)
  35fdbc:	1c04      	adds	r4, r0, #0
  35fdbe:	f7ff fb99 	bl	35f4f4 <_ZN10MenuWidgetC2EPKc>
  35fdc2:	4b0a      	ldr	r3, [pc, #40]	(35fdec <_ZN7Widgets8TutorialC1EPKc+0x34>)
  35fdc4:	447d      	add	r5, pc
  35fdc6:	224b      	movs	r2, #75
  35fdc8:	58eb      	ldr	r3, [r5, r3]
  35fdca:	6222      	str	r2, [r4, #32]
  35fdcc:	2224      	movs	r2, #36
  35fdce:	3308      	adds	r3, #8
  35fdd0:	6023      	str	r3, [r4, #0]
  35fdd2:	2301      	movs	r3, #1
  35fdd4:	425b      	negs	r3, r3
  35fdd6:	6163      	str	r3, [r4, #20]
  35fdd8:	2300      	movs	r3, #0
  35fdda:	1c20      	adds	r0, r4, #0
  35fddc:	61a3      	str	r3, [r4, #24]
  35fdde:	61e3      	str	r3, [r4, #28]
  35fde0:	54a3      	strb	r3, [r4, r2]
  35fde2:	62a3      	str	r3, [r4, #40]
  35fde4:	bd70      	pop	{r4, r5, r6, pc}
  35fde6:	46c0      	nop			(mov r8, r8)
  35fde8:	00313dc0 	.word	0x00313dc0
  35fdec:	00002828 	.word	0x00002828
