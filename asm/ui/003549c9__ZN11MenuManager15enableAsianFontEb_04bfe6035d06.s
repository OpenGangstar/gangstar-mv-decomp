/* _ZN11MenuManager15enableAsianFontEb
 * MenuManager::enableAsianFont(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60454
 * Address: 0x003549c9  Size: 0x16
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MenuManager
 * Source file candidate: MenuManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60454
 * Status: analysis listing
 */

003549c8 <_ZN11MenuManager15enableAsianFontEb>:
  3549c8:	b510      	push	{r4, lr}
  3549ca:	22ec      	movs	r2, #236
  3549cc:	0052      	lsls	r2, r2, #1
  3549ce:	5c84      	ldrb	r4, [r0, r2]
  3549d0:	1c03      	adds	r3, r0, #0
  3549d2:	2000      	movs	r0, #0
  3549d4:	428c      	cmp	r4, r1
  3549d6:	d001      	beq.n	3549dc <_ZN11MenuManager15enableAsianFontEb+0x14>
  3549d8:	5499      	strb	r1, [r3, r2]
  3549da:	2001      	movs	r0, #1
  3549dc:	bd10      	pop	{r4, pc}
