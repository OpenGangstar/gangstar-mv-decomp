/* _ZN11CHudManager11retroEffectEf
 * CHudManager::retroEffect(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67909
 * Address: 0x002b57c1  Size: 0x16
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager
 * Source file candidate: CHudManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67909
 * Status: analysis listing
 */

002b57c0 <_ZN11CHudManager11retroEffectEf>:
  2b57c0:	b570      	push	{r4, r5, r6, lr}
  2b57c2:	2498      	movs	r4, #152
  2b57c4:	1c05      	adds	r5, r0, #0
  2b57c6:	5900      	ldr	r0, [r0, r4]
  2b57c8:	1c0e      	adds	r6, r1, #0
  2b57ca:	6803      	ldr	r3, [r0, #0]
  2b57cc:	691b      	ldr	r3, [r3, #16]
  2b57ce:	4798      	blx	r3
  2b57d0:	592b      	ldr	r3, [r5, r4]
  2b57d2:	65de      	str	r6, [r3, #92]
  2b57d4:	bd70      	pop	{r4, r5, r6, pc}
