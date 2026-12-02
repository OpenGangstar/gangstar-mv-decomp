/* _ZN11CHudManager10pokeCarBarEb
 * CHudManager::pokeCarBar(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50574
 * Address: 0x002b5b71  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager
 * Source file candidate: CHudManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50574
 * Status: analysis listing
 */

002b5b70 <_ZN11CHudManager10pokeCarBarEb>:
  2b5b70:	b510      	push	{r4, lr}
  2b5b72:	22a8      	movs	r2, #168
  2b5b74:	5883      	ldr	r3, [r0, r2]
  2b5b76:	2400      	movs	r4, #0
  2b5b78:	641c      	str	r4, [r3, #64]
  2b5b7a:	24ff      	movs	r4, #255
  2b5b7c:	655c      	str	r4, [r3, #84]
  2b5b7e:	2900      	cmp	r1, #0
  2b5b80:	d005      	beq.n	2b5b8e <_ZN11CHudManager10pokeCarBarEb+0x1e>
  2b5b82:	5880      	ldr	r0, [r0, r2]
  2b5b84:	22fa      	movs	r2, #250
  2b5b86:	21fa      	movs	r1, #250
  2b5b88:	0092      	lsls	r2, r2, #2
  2b5b8a:	f004 f9ff 	bl	2b9f8c <_ZN5Gauge12triggerFlashEii>
  2b5b8e:	bd10      	pop	{r4, pc}
