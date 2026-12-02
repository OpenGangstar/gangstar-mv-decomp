/* _ZN7Message7setAnimEi
 * Message::setAnim(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 72139
 * Address: 0x002bb405  Size: 0xe
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Message
 * Source file candidate: Message.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 72139
 * Status: analysis listing
 */

002bb404 <_ZN7Message7setAnimEi>:
  2bb404:	b510      	push	{r4, lr}
  2bb406:	66c1      	str	r1, [r0, #108]
  2bb408:	2200      	movs	r2, #0
  2bb40a:	6d80      	ldr	r0, [r0, #88]
  2bb40c:	f0a7 fe82 	bl	363114 <_ZN10AnimObject7SetAnimEii>
  2bb410:	bd10      	pop	{r4, pc}
