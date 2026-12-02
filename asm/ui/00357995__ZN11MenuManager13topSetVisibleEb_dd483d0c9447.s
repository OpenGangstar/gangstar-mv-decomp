/* _ZN11MenuManager13topSetVisibleEb
 * MenuManager::topSetVisible(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60715
 * Address: 0x00357995  Size: 0x44
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MenuManager
 * Source file candidate: MenuManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60715
 * Status: analysis listing
 */

00357994 <_ZN11MenuManager13topSetVisibleEb>:
  357994:	b570      	push	{r4, r5, r6, lr}
  357996:	1c04      	adds	r4, r0, #0
  357998:	1c0d      	adds	r5, r1, #0
  35799a:	f7fc ffed 	bl	354978 <_ZNK11MenuManager8getDepthEv>
  35799e:	2800      	cmp	r0, #0
  3579a0:	dd0d      	ble.n	3579be <_ZN11MenuManager13topSetVisibleEb+0x2a>
  3579a2:	23b4      	movs	r3, #180
  3579a4:	58e0      	ldr	r0, [r4, r3]
  3579a6:	f059 f8d3 	bl	3b0b50 <_ZN6MenuFX15GetCurrentStateEv>
  3579aa:	6cc3      	ldr	r3, [r0, #76]
  3579ac:	1c04      	adds	r4, r0, #0
  3579ae:	2b00      	cmp	r3, #0
  3579b0:	d003      	beq.n	3579ba <_ZN11MenuManager13topSetVisibleEb+0x26>
  3579b2:	6c80      	ldr	r0, [r0, #72]
  3579b4:	7902      	ldrb	r2, [r0, #4]
  3579b6:	2a00      	cmp	r2, #0
  3579b8:	d002      	beq.n	3579c0 <_ZN11MenuManager13topSetVisibleEb+0x2c>
  3579ba:	22ab      	movs	r2, #171
  3579bc:	549d      	strb	r5, [r3, r2]
  3579be:	bd70      	pop	{r4, r5, r6, pc}
  3579c0:	6803      	ldr	r3, [r0, #0]
  3579c2:	3b01      	subs	r3, #1
  3579c4:	6003      	str	r3, [r0, #0]
  3579c6:	2b00      	cmp	r3, #0
  3579c8:	d102      	bne.n	3579d0 <_ZN11MenuManager13topSetVisibleEb+0x3c>
  3579ca:	2100      	movs	r1, #0
  3579cc:	f01f ff4a 	bl	377864 <_ZN7gameswf13free_internalEPvj>
  3579d0:	2300      	movs	r3, #0
  3579d2:	64a3      	str	r3, [r4, #72]
  3579d4:	64e3      	str	r3, [r4, #76]
  3579d6:	e7f0      	b.n	3579ba <_ZN11MenuManager13topSetVisibleEb+0x26>
