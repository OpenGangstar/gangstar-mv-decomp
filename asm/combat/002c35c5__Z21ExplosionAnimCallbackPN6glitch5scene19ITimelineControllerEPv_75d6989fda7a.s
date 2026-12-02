/* _Z21ExplosionAnimCallbackPN6glitch5scene19ITimelineControllerEPv
 * ExplosionAnimCallback(glitch::scene::ITimelineController*, void*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63998
 * Address: 0x002c35c5  Size: 0xe
 * Instruction mode: Thumb
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:ExplosionAnimCallback
 * Source file candidate: Explosion.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63998
 * Status: analysis listing
 */

002c35c4 <_Z21ExplosionAnimCallbackPN6glitch5scene19ITimelineControllerEPv>:
  2c35c4:	b510      	push	{r4, lr}
  2c35c6:	680b      	ldr	r3, [r1, #0]
  2c35c8:	1c08      	adds	r0, r1, #0
  2c35ca:	2100      	movs	r1, #0
  2c35cc:	6c9b      	ldr	r3, [r3, #72]
  2c35ce:	4798      	blx	r3
  2c35d0:	bd10      	pop	{r4, pc}
