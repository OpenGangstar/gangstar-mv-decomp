/* _ZN11CWalkingHud7nearCarEv
 * CWalkingHud::nearCar()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47940
 * Address: 0x002b7df9  Size: 0x22
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CWalkingHud
 * Source file candidate: CWalkingHud.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47940
 * Status: analysis listing
 */

002b7df8 <_ZN11CWalkingHud7nearCarEv>:
  2b7df8:	b510      	push	{r4, lr}
  2b7dfa:	6803      	ldr	r3, [r0, #0]
  2b7dfc:	1c04      	adds	r4, r0, #0
  2b7dfe:	689b      	ldr	r3, [r3, #8]
  2b7e00:	4798      	blx	r3
  2b7e02:	2800      	cmp	r0, #0
  2b7e04:	d004      	beq.n	2b7e10 <_ZN11CWalkingHud7nearCarEv+0x18>
  2b7e06:	6923      	ldr	r3, [r4, #16]
  2b7e08:	6c98      	ldr	r0, [r3, #72]
  2b7e0a:	6803      	ldr	r3, [r0, #0]
  2b7e0c:	691b      	ldr	r3, [r3, #16]
  2b7e0e:	4798      	blx	r3
  2b7e10:	68a2      	ldr	r2, [r4, #8]
  2b7e12:	2320      	movs	r3, #32
  2b7e14:	4313      	orrs	r3, r2
  2b7e16:	60a3      	str	r3, [r4, #8]
  2b7e18:	bd10      	pop	{r4, pc}
