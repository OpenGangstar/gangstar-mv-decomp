/* _ZN20SniperControlHandler19handleStickReleasedEv
 * SniperControlHandler::handleStickReleased()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70971
 * Address: 0x002c328d  Size: 0x14
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:SniperControlHandler
 * Source file candidate: SniperControlHandler.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70971
 * Status: analysis listing
 */

002c328c <_ZN20SniperControlHandler19handleStickReleasedEv>:
  2c328c:	b510      	push	{r4, lr}
  2c328e:	6840      	ldr	r0, [r0, #4]
  2c3290:	23be      	movs	r3, #190
  2c3292:	2200      	movs	r2, #0
  2c3294:	6801      	ldr	r1, [r0, #0]
  2c3296:	005b      	lsls	r3, r3, #1
  2c3298:	58cb      	ldr	r3, [r1, r3]
  2c329a:	1c11      	adds	r1, r2, #0
  2c329c:	4798      	blx	r3
  2c329e:	bd10      	pop	{r4, pc}
