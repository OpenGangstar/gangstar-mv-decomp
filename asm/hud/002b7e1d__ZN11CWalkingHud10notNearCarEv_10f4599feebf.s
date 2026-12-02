/* _ZN11CWalkingHud10notNearCarEv
 * CWalkingHud::notNearCar()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61172
 * Address: 0x002b7e1d  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CWalkingHud
 * Source file candidate: CWalkingHud.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61172
 * Status: analysis listing
 */

002b7e1c <_ZN11CWalkingHud10notNearCarEv>:
  2b7e1c:	b510      	push	{r4, lr}
  2b7e1e:	6903      	ldr	r3, [r0, #16]
  2b7e20:	1c04      	adds	r4, r0, #0
  2b7e22:	6c98      	ldr	r0, [r3, #72]
  2b7e24:	6803      	ldr	r3, [r0, #0]
  2b7e26:	68db      	ldr	r3, [r3, #12]
  2b7e28:	4798      	blx	r3
  2b7e2a:	68a3      	ldr	r3, [r4, #8]
  2b7e2c:	2220      	movs	r2, #32
  2b7e2e:	4393      	bics	r3, r2
  2b7e30:	60a3      	str	r3, [r4, #8]
  2b7e32:	bd10      	pop	{r4, pc}
