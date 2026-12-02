/* _ZN11CHudManager18toggleAttackButtonEb
 * CHudManager::toggleAttackButton(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69179
 * Address: 0x002b5bd1  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager
 * Source file candidate: CHudManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69179
 * Status: analysis listing
 */

002b5bd0 <_ZN11CHudManager18toggleAttackButtonEb>:
  2b5bd0:	b570      	push	{r4, r5, r6, lr}
  2b5bd2:	1c04      	adds	r4, r0, #0
  2b5bd4:	6840      	ldr	r0, [r0, #4]
  2b5bd6:	1c0d      	adds	r5, r1, #0
  2b5bd8:	6803      	ldr	r3, [r0, #0]
  2b5bda:	691b      	ldr	r3, [r3, #16]
  2b5bdc:	4798      	blx	r3
  2b5bde:	2800      	cmp	r0, #0
  2b5be0:	d10b      	bne.n	2b5bfa <_ZN11CHudManager18toggleAttackButtonEb+0x2a>
  2b5be2:	6860      	ldr	r0, [r4, #4]
  2b5be4:	6803      	ldr	r3, [r0, #0]
  2b5be6:	695b      	ldr	r3, [r3, #20]
  2b5be8:	4798      	blx	r3
  2b5bea:	2800      	cmp	r0, #0
  2b5bec:	d100      	bne.n	2b5bf0 <_ZN11CHudManager18toggleAttackButtonEb+0x20>
  2b5bee:	bd70      	pop	{r4, r5, r6, pc}
  2b5bf0:	6920      	ldr	r0, [r4, #16]
  2b5bf2:	1c29      	adds	r1, r5, #0
  2b5bf4:	f7ff fbfa 	bl	2b53ec <_ZN10CFlyingHud18toggleAttackButtonEb>
  2b5bf8:	e7f9      	b.n	2b5bee <_ZN11CHudManager18toggleAttackButtonEb+0x1e>
  2b5bfa:	68e0      	ldr	r0, [r4, #12]
  2b5bfc:	1c29      	adds	r1, r5, #0
  2b5bfe:	f7ff f907 	bl	2b4e10 <_ZN11CDrivingHud18toggleAttackButtonEb>
  2b5c02:	e7f4      	b.n	2b5bee <_ZN11CHudManager18toggleAttackButtonEb+0x1e>
