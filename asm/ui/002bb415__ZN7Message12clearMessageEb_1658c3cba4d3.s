/* _ZN7Message12clearMessageEb
 * Message::clearMessage(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66418
 * Address: 0x002bb415  Size: 0x1e
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Message
 * Source file candidate: Message.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66418
 * Status: analysis listing
 */

002bb414 <_ZN7Message12clearMessageEb>:
  2bb414:	b510      	push	{r4, lr}
  2bb416:	1c04      	adds	r4, r0, #0
  2bb418:	2900      	cmp	r1, #0
  2bb41a:	d107      	bne.n	2bb42c <_ZN7Message12clearMessageEb+0x18>
  2bb41c:	6e01      	ldr	r1, [r0, #96]
  2bb41e:	1c20      	adds	r0, r4, #0
  2bb420:	f7ff fff0 	bl	2bb404 <_ZN7Message7setAnimEi>
  2bb424:	2200      	movs	r2, #0
  2bb426:	2394      	movs	r3, #148
  2bb428:	54e2      	strb	r2, [r4, r3]
  2bb42a:	bd10      	pop	{r4, pc}
  2bb42c:	2101      	movs	r1, #1
  2bb42e:	4249      	negs	r1, r1
  2bb430:	e7f5      	b.n	2bb41e <_ZN7Message12clearMessageEb+0xa>
