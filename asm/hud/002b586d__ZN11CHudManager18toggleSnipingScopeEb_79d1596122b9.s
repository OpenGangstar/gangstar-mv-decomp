/* _ZN11CHudManager18toggleSnipingScopeEb
 * CHudManager::toggleSnipingScope(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50532
 * Address: 0x002b586d  Size: 0x1e
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager
 * Source file candidate: CHudManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50532
 * Status: analysis listing
 */

002b586c <_ZN11CHudManager18toggleSnipingScopeEb>:
  2b586c:	b510      	push	{r4, lr}
  2b586e:	2900      	cmp	r1, #0
  2b5870:	d105      	bne.n	2b587e <_ZN11CHudManager18toggleSnipingScopeEb+0x12>
  2b5872:	2380      	movs	r3, #128
  2b5874:	58c0      	ldr	r0, [r0, r3]
  2b5876:	6803      	ldr	r3, [r0, #0]
  2b5878:	68db      	ldr	r3, [r3, #12]
  2b587a:	4798      	blx	r3
  2b587c:	bd10      	pop	{r4, pc}
  2b587e:	2380      	movs	r3, #128
  2b5880:	58c0      	ldr	r0, [r0, r3]
  2b5882:	6803      	ldr	r3, [r0, #0]
  2b5884:	691b      	ldr	r3, [r3, #16]
  2b5886:	4798      	blx	r3
  2b5888:	e7f8      	b.n	2b587c <_ZN11CHudManager18toggleSnipingScopeEb+0x10>
