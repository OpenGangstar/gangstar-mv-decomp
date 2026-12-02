/* _ZN7Widgets9ObjectiveC1Ev
 * Widgets::Objective::Objective()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50843
 * Address: 0x0035fb19  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Widgets
 * Source file candidate: MenuWidget.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50843
 * Status: analysis listing
 */

0035fb18 <_ZN7Widgets9ObjectiveC1Ev>:
  35fb18:	b570      	push	{r4, r5, r6, lr}
  35fb1a:	4d09      	ldr	r5, [pc, #36]	(35fb40 <_ZN7Widgets9ObjectiveC1Ev+0x28>)
  35fb1c:	4909      	ldr	r1, [pc, #36]	(35fb44 <_ZN7Widgets9ObjectiveC1Ev+0x2c>)
  35fb1e:	1c04      	adds	r4, r0, #0
  35fb20:	447d      	add	r5, pc
  35fb22:	1869      	adds	r1, r5, r1
  35fb24:	f7ff fce6 	bl	35f4f4 <_ZN10MenuWidgetC2EPKc>
  35fb28:	4b07      	ldr	r3, [pc, #28]	(35fb48 <_ZN7Widgets9ObjectiveC1Ev+0x30>)
  35fb2a:	1c20      	adds	r0, r4, #0
  35fb2c:	58eb      	ldr	r3, [r5, r3]
  35fb2e:	3308      	adds	r3, #8
  35fb30:	6023      	str	r3, [r4, #0]
  35fb32:	2301      	movs	r3, #1
  35fb34:	425b      	negs	r3, r3
  35fb36:	6163      	str	r3, [r4, #20]
  35fb38:	2300      	movs	r3, #0
  35fb3a:	7623      	strb	r3, [r4, #24]
  35fb3c:	bd70      	pop	{r4, r5, r6, pc}
  35fb3e:	46c0      	nop			(mov r8, r8)
  35fb40:	00314064 	.word	0x00314064
  35fb44:	fff50554 	.word	0xfff50554
  35fb48:	00002868 	.word	0x00002868
