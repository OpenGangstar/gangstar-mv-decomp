/* _ZN7Widgets9ObjectiveC2Ev
 * Widgets::Objective::Objective()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55681
 * Address: 0x0035fb4d  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Widgets
 * Source file candidate: MenuWidget.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55681
 * Status: analysis listing
 */

0035fb4c <_ZN7Widgets9ObjectiveC2Ev>:
  35fb4c:	b570      	push	{r4, r5, r6, lr}
  35fb4e:	4d09      	ldr	r5, [pc, #36]	(35fb74 <_ZN7Widgets9ObjectiveC2Ev+0x28>)
  35fb50:	4909      	ldr	r1, [pc, #36]	(35fb78 <_ZN7Widgets9ObjectiveC2Ev+0x2c>)
  35fb52:	1c04      	adds	r4, r0, #0
  35fb54:	447d      	add	r5, pc
  35fb56:	1869      	adds	r1, r5, r1
  35fb58:	f7ff fccc 	bl	35f4f4 <_ZN10MenuWidgetC2EPKc>
  35fb5c:	4b07      	ldr	r3, [pc, #28]	(35fb7c <_ZN7Widgets9ObjectiveC2Ev+0x30>)
  35fb5e:	1c20      	adds	r0, r4, #0
  35fb60:	58eb      	ldr	r3, [r5, r3]
  35fb62:	3308      	adds	r3, #8
  35fb64:	6023      	str	r3, [r4, #0]
  35fb66:	2301      	movs	r3, #1
  35fb68:	425b      	negs	r3, r3
  35fb6a:	6163      	str	r3, [r4, #20]
  35fb6c:	2300      	movs	r3, #0
  35fb6e:	7623      	strb	r3, [r4, #24]
  35fb70:	bd70      	pop	{r4, r5, r6, pc}
  35fb72:	46c0      	nop			(mov r8, r8)
  35fb74:	00314030 	.word	0x00314030
  35fb78:	fff50554 	.word	0xfff50554
  35fb7c:	00002868 	.word	0x00002868
