/* _ZNK7Message6draw2dEv
 * Message::draw2d() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50231
 * Address: 0x002bb571  Size: 0x16
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Message
 * Source file candidate: Message.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50231
 * Status: analysis listing
 */

002bb570 <_ZNK7Message6draw2dEv>:
  2bb570:	b510      	push	{r4, lr}
  2bb572:	6ec3      	ldr	r3, [r0, #108]
  2bb574:	3301      	adds	r3, #1
  2bb576:	d005      	beq.n	2bb584 <_ZNK7Message6draw2dEv+0x14>
  2bb578:	6f03      	ldr	r3, [r0, #112]
  2bb57a:	3301      	adds	r3, #1
  2bb57c:	d002      	beq.n	2bb584 <_ZNK7Message6draw2dEv+0x14>
  2bb57e:	6d80      	ldr	r0, [r0, #88]
  2bb580:	f0a7 fe3e 	bl	363200 <_ZN10AnimObject4DrawEv>
  2bb584:	bd10      	pop	{r4, pc}
