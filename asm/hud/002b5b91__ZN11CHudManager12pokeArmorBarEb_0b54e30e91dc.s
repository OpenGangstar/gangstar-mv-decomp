/* _ZN11CHudManager12pokeArmorBarEb
 * CHudManager::pokeArmorBar(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60881
 * Address: 0x002b5b91  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager
 * Source file candidate: CHudManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60881
 * Status: analysis listing
 */

002b5b90 <_ZN11CHudManager12pokeArmorBarEb>:
  2b5b90:	b510      	push	{r4, lr}
  2b5b92:	22a4      	movs	r2, #164
  2b5b94:	5883      	ldr	r3, [r0, r2]
  2b5b96:	2400      	movs	r4, #0
  2b5b98:	641c      	str	r4, [r3, #64]
  2b5b9a:	24ff      	movs	r4, #255
  2b5b9c:	655c      	str	r4, [r3, #84]
  2b5b9e:	2900      	cmp	r1, #0
  2b5ba0:	d005      	beq.n	2b5bae <_ZN11CHudManager12pokeArmorBarEb+0x1e>
  2b5ba2:	5880      	ldr	r0, [r0, r2]
  2b5ba4:	22fa      	movs	r2, #250
  2b5ba6:	21fa      	movs	r1, #250
  2b5ba8:	0092      	lsls	r2, r2, #2
  2b5baa:	f004 f9ef 	bl	2b9f8c <_ZN5Gauge12triggerFlashEii>
  2b5bae:	bd10      	pop	{r4, pc}
