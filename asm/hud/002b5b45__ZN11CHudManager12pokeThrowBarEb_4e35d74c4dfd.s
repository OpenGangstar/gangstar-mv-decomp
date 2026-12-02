/* _ZN11CHudManager12pokeThrowBarEb
 * CHudManager::pokeThrowBar(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64451
 * Address: 0x002b5b45  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager
 * Source file candidate: CHudManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64451
 * Status: analysis listing
 */

002b5b44 <_ZN11CHudManager12pokeThrowBarEb>:
  2b5b44:	b510      	push	{r4, lr}
  2b5b46:	23ac      	movs	r3, #172
  2b5b48:	58c2      	ldr	r2, [r0, r3]
  2b5b4a:	2400      	movs	r4, #0
  2b5b4c:	6414      	str	r4, [r2, #64]
  2b5b4e:	24ff      	movs	r4, #255
  2b5b50:	6554      	str	r4, [r2, #84]
  2b5b52:	2900      	cmp	r1, #0
  2b5b54:	d105      	bne.n	2b5b62 <_ZN11CHudManager12pokeThrowBarEb+0x1e>
  2b5b56:	58c0      	ldr	r0, [r0, r3]
  2b5b58:	2100      	movs	r1, #0
  2b5b5a:	2200      	movs	r2, #0
  2b5b5c:	f004 fa16 	bl	2b9f8c <_ZN5Gauge12triggerFlashEii>
  2b5b60:	bd10      	pop	{r4, pc}
  2b5b62:	22fa      	movs	r2, #250
  2b5b64:	58c0      	ldr	r0, [r0, r3]
  2b5b66:	21fa      	movs	r1, #250
  2b5b68:	0092      	lsls	r2, r2, #2
  2b5b6a:	f004 fa0f 	bl	2b9f8c <_ZN5Gauge12triggerFlashEii>
  2b5b6e:	e7f7      	b.n	2b5b60 <_ZN11CHudManager12pokeThrowBarEb+0x1c>
