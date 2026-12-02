/* _ZN10MenuWidget11SetListenerEP9MenuState
 * MenuWidget::SetListener(MenuState*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49807
 * Address: 0x0035e031  Size: 0x1e
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MenuWidget
 * Source file candidate: MenuWidget.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49807
 * Status: analysis listing
 */

0035e030 <_ZN10MenuWidget11SetListenerEP9MenuState>:
  35e030:	b570      	push	{r4, r5, r6, lr}
  35e032:	1c04      	adds	r4, r0, #0
  35e034:	68c0      	ldr	r0, [r0, #12]
  35e036:	1c0d      	adds	r5, r1, #0
  35e038:	2800      	cmp	r0, #0
  35e03a:	d006      	beq.n	35e04a <_ZN10MenuWidget11SetListenerEP9MenuState+0x1a>
  35e03c:	42a8      	cmp	r0, r5
  35e03e:	d004      	beq.n	35e04a <_ZN10MenuWidget11SetListenerEP9MenuState+0x1a>
  35e040:	6803      	ldr	r3, [r0, #0]
  35e042:	1c21      	adds	r1, r4, #0
  35e044:	2200      	movs	r2, #0
  35e046:	6bdb      	ldr	r3, [r3, #60]
  35e048:	4798      	blx	r3
  35e04a:	60e5      	str	r5, [r4, #12]
  35e04c:	bd70      	pop	{r4, r5, r6, pc}
