/* _ZN11CHudManager9showRetroEb
 * CHudManager::showRetro(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47232
 * Address: 0x002b57a1  Size: 0x1e
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager
 * Source file candidate: CHudManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47232
 * Status: analysis listing
 */

002b57a0 <_ZN11CHudManager9showRetroEb>:
  2b57a0:	b510      	push	{r4, lr}
  2b57a2:	2900      	cmp	r1, #0
  2b57a4:	d105      	bne.n	2b57b2 <_ZN11CHudManager9showRetroEb+0x12>
  2b57a6:	2398      	movs	r3, #152
  2b57a8:	58c0      	ldr	r0, [r0, r3]
  2b57aa:	6803      	ldr	r3, [r0, #0]
  2b57ac:	68db      	ldr	r3, [r3, #12]
  2b57ae:	4798      	blx	r3
  2b57b0:	bd10      	pop	{r4, pc}
  2b57b2:	2398      	movs	r3, #152
  2b57b4:	58c0      	ldr	r0, [r0, r3]
  2b57b6:	6803      	ldr	r3, [r0, #0]
  2b57b8:	691b      	ldr	r3, [r3, #16]
  2b57ba:	4798      	blx	r3
  2b57bc:	e7f8      	b.n	2b57b0 <_ZN11CHudManager9showRetroEb+0x10>
