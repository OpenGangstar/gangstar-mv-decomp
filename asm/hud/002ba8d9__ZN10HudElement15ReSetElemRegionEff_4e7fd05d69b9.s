/* _ZN10HudElement15ReSetElemRegionEff
 * HudElement::ReSetElemRegion(float, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64309
 * Address: 0x002ba8d9  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:HudElement
 * Source file candidate: HudElement.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64309
 * Status: analysis listing
 */

002ba8d8 <_ZN10HudElement15ReSetElemRegionEff>:
  2ba8d8:	b570      	push	{r4, r5, r6, lr}
  2ba8da:	1c04      	adds	r4, r0, #0
  2ba8dc:	6900      	ldr	r0, [r0, #16]
  2ba8de:	1c15      	adds	r5, r2, #0
  2ba8e0:	1c0e      	adds	r6, r1, #0
  2ba8e2:	f7c4 ec54 	blx	27f18c <_stack+0x1ff18c>
  2ba8e6:	1c29      	adds	r1, r5, #0
  2ba8e8:	6120      	str	r0, [r4, #16]
  2ba8ea:	6960      	ldr	r0, [r4, #20]
  2ba8ec:	f7c4 ec4e 	blx	27f18c <_stack+0x1ff18c>
  2ba8f0:	1c31      	adds	r1, r6, #0
  2ba8f2:	6160      	str	r0, [r4, #20]
  2ba8f4:	69a0      	ldr	r0, [r4, #24]
  2ba8f6:	f7c4 ec4a 	blx	27f18c <_stack+0x1ff18c>
  2ba8fa:	1c29      	adds	r1, r5, #0
  2ba8fc:	61a0      	str	r0, [r4, #24]
  2ba8fe:	69e0      	ldr	r0, [r4, #28]
  2ba900:	f7c4 ec44 	blx	27f18c <_stack+0x1ff18c>
  2ba904:	61e0      	str	r0, [r4, #28]
  2ba906:	bd70      	pop	{r4, r5, r6, pc}
