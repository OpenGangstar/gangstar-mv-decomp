/* _ZN11CHudManager13pokeHealthBarEb
 * CHudManager::pokeHealthBar(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51612
 * Address: 0x002b5bb1  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager
 * Source file candidate: CHudManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51612
 * Status: analysis listing
 */

002b5bb0 <_ZN11CHudManager13pokeHealthBarEb>:
  2b5bb0:	b510      	push	{r4, lr}
  2b5bb2:	22a0      	movs	r2, #160
  2b5bb4:	5883      	ldr	r3, [r0, r2]
  2b5bb6:	2400      	movs	r4, #0
  2b5bb8:	641c      	str	r4, [r3, #64]
  2b5bba:	24ff      	movs	r4, #255
  2b5bbc:	655c      	str	r4, [r3, #84]
  2b5bbe:	2900      	cmp	r1, #0
  2b5bc0:	d005      	beq.n	2b5bce <_ZN11CHudManager13pokeHealthBarEb+0x1e>
  2b5bc2:	5880      	ldr	r0, [r0, r2]
  2b5bc4:	22fa      	movs	r2, #250
  2b5bc6:	21fa      	movs	r1, #250
  2b5bc8:	0092      	lsls	r2, r2, #2
  2b5bca:	f004 f9df 	bl	2b9f8c <_ZN5Gauge12triggerFlashEii>
  2b5bce:	bd10      	pop	{r4, pc}
