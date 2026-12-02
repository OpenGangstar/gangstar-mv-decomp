/* _ZN11CHudManager13toggleRadioCBEb
 * CHudManager::toggleRadioCB(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65704
 * Address: 0x002b5cd1  Size: 0x1e
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager
 * Source file candidate: CHudManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65704
 * Status: analysis listing
 */

002b5cd0 <_ZN11CHudManager13toggleRadioCBEb>:
  2b5cd0:	b510      	push	{r4, lr}
  2b5cd2:	2900      	cmp	r1, #0
  2b5cd4:	d105      	bne.n	2b5ce2 <_ZN11CHudManager13toggleRadioCBEb+0x12>
  2b5cd6:	2394      	movs	r3, #148
  2b5cd8:	58c0      	ldr	r0, [r0, r3]
  2b5cda:	212a      	movs	r1, #42
  2b5cdc:	f003 f966 	bl	2b8fac <_ZN14AnimatedButton7setAnimEi>
  2b5ce0:	bd10      	pop	{r4, pc}
  2b5ce2:	2394      	movs	r3, #148
  2b5ce4:	58c0      	ldr	r0, [r0, r3]
  2b5ce6:	212b      	movs	r1, #43
  2b5ce8:	f003 f960 	bl	2b8fac <_ZN14AnimatedButton7setAnimEi>
  2b5cec:	e7f8      	b.n	2b5ce0 <_ZN11CHudManager13toggleRadioCBEb+0x10>
