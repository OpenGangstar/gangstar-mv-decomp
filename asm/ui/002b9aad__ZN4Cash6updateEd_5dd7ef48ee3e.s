/* _ZN4Cash6updateEd
 * Cash::update(double)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 72076
 * Address: 0x002b9aad  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Cash
 * Source file candidate: Cash.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 72076
 * Status: analysis listing
 */

002b9aac <_ZN4Cash6updateEd>:
  2b9aac:	b510      	push	{r4, lr}
  2b9aae:	4905      	ldr	r1, [pc, #20]	(2b9ac4 <_ZN4Cash6updateEd+0x18>)
  2b9ab0:	4c05      	ldr	r4, [pc, #20]	(2b9ac8 <_ZN4Cash6updateEd+0x1c>)
  2b9ab2:	4479      	add	r1, pc
  2b9ab4:	5909      	ldr	r1, [r1, r4]
  2b9ab6:	6809      	ldr	r1, [r1, #0]
  2b9ab8:	2900      	cmp	r1, #0
  2b9aba:	d001      	beq.n	2b9ac0 <_ZN4Cash6updateEd+0x14>
  2b9abc:	f7ff ff1c 	bl	2b98f8 <_ZN4Cash13updateCounterEd>
  2b9ac0:	bd10      	pop	{r4, pc}
  2b9ac2:	46c0      	nop			(mov r8, r8)
  2b9ac4:	003ba0d2 	.word	0x003ba0d2
  2b9ac8:	00002844 	.word	0x00002844
