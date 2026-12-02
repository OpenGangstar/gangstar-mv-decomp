/* _ZNK11MenuManager19GetCurrentStateNameEv
 * MenuManager::GetCurrentStateName() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63598
 * Address: 0x003552d5  Size: 0x1e
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MenuManager
 * Source file candidate: MenuManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63598
 * Status: analysis listing
 */

003552d4 <_ZNK11MenuManager19GetCurrentStateNameEv>:
  3552d4:	b570      	push	{r4, r5, r6, lr}
  3552d6:	24b4      	movs	r4, #180
  3552d8:	1c05      	adds	r5, r0, #0
  3552da:	5900      	ldr	r0, [r0, r4]
  3552dc:	f05b fc38 	bl	3b0b50 <_ZN6MenuFX15GetCurrentStateEv>
  3552e0:	1c03      	adds	r3, r0, #0
  3552e2:	2000      	movs	r0, #0
  3552e4:	2b00      	cmp	r3, #0
  3552e6:	d003      	beq.n	3552f0 <_ZNK11MenuManager19GetCurrentStateNameEv+0x1c>
  3552e8:	5928      	ldr	r0, [r5, r4]
  3552ea:	f05b fc31 	bl	3b0b50 <_ZN6MenuFX15GetCurrentStateEv>
  3552ee:	3008      	adds	r0, #8
  3552f0:	bd70      	pop	{r4, r5, r6, pc}
