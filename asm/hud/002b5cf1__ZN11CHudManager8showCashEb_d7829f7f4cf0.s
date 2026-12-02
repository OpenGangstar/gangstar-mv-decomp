/* _ZN11CHudManager8showCashEb
 * CHudManager::showCash(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53661
 * Address: 0x002b5cf1  Size: 0x2a
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager
 * Source file candidate: CHudManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53661
 * Status: analysis listing
 */

002b5cf0 <_ZN11CHudManager8showCashEb>:
  2b5cf0:	b570      	push	{r4, r5, r6, lr}
  2b5cf2:	1c04      	adds	r4, r0, #0
  2b5cf4:	6840      	ldr	r0, [r0, #4]
  2b5cf6:	1c0d      	adds	r5, r1, #0
  2b5cf8:	6803      	ldr	r3, [r0, #0]
  2b5cfa:	68db      	ldr	r3, [r3, #12]
  2b5cfc:	4798      	blx	r3
  2b5cfe:	2800      	cmp	r0, #0
  2b5d00:	d106      	bne.n	2b5d10 <_ZN11CHudManager8showCashEb+0x20>
  2b5d02:	6860      	ldr	r0, [r4, #4]
  2b5d04:	2800      	cmp	r0, #0
  2b5d06:	d002      	beq.n	2b5d0e <_ZN11CHudManager8showCashEb+0x1e>
  2b5d08:	1c29      	adds	r1, r5, #0
  2b5d0a:	f7ff f871 	bl	2b4df0 <_ZN11CDrivingHud8showCashEb>
  2b5d0e:	bd70      	pop	{r4, r5, r6, pc}
  2b5d10:	6860      	ldr	r0, [r4, #4]
  2b5d12:	1c29      	adds	r1, r5, #0
  2b5d14:	f002 f900 	bl	2b7f18 <_ZN11CWalkingHud8showCashEb>
  2b5d18:	e7f9      	b.n	2b5d0e <_ZN11CHudManager8showCashEb+0x1e>
