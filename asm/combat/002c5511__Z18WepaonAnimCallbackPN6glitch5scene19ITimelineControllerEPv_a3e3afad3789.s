/* _Z18WepaonAnimCallbackPN6glitch5scene19ITimelineControllerEPv
 * WepaonAnimCallback(glitch::scene::ITimelineController*, void*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52005
 * Address: 0x002c5511  Size: 0xe
 * Instruction mode: Thumb
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:WepaonAnimCallback
 * Source file candidate: Weapon.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52005
 * Status: analysis listing
 */

002c5510 <_Z18WepaonAnimCallbackPN6glitch5scene19ITimelineControllerEPv>:
  2c5510:	b510      	push	{r4, lr}
  2c5512:	680b      	ldr	r3, [r1, #0]
  2c5514:	1c08      	adds	r0, r1, #0
  2c5516:	2100      	movs	r1, #0
  2c5518:	6c9b      	ldr	r3, [r3, #72]
  2c551a:	4798      	blx	r3
  2c551c:	bd10      	pop	{r4, pc}
