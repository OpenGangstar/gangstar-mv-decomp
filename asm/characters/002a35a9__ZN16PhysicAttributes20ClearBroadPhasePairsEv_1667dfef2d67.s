/* _ZN16PhysicAttributes20ClearBroadPhasePairsEv
 * PhysicAttributes::ClearBroadPhasePairs()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50013
 * Address: 0x002a35a9  Size: 0x2a
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:PhysicAttributes
 * Source file candidate: PhysicAttributes.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50013
 * Status: analysis listing
 */

002a35a8 <_ZN16PhysicAttributes20ClearBroadPhasePairsEv>:
  2a35a8:	b5f0      	push	{r4, r5, r6, r7, lr}
  2a35aa:	6b43      	ldr	r3, [r0, #52]
  2a35ac:	2b00      	cmp	r3, #0
  2a35ae:	dd0f      	ble.n	2a35d0 <_ZN16PhysicAttributes20ClearBroadPhasePairsEv+0x28>
  2a35b0:	2400      	movs	r4, #0
  2a35b2:	2100      	movs	r1, #0
  2a35b4:	27a4      	movs	r7, #164
  2a35b6:	2200      	movs	r2, #0
  2a35b8:	26a8      	movs	r6, #168
  2a35ba:	25ac      	movs	r5, #172
  2a35bc:	6b03      	ldr	r3, [r0, #48]
  2a35be:	3101      	adds	r1, #1
  2a35c0:	191b      	adds	r3, r3, r4
  2a35c2:	51da      	str	r2, [r3, r7]
  2a35c4:	519a      	str	r2, [r3, r6]
  2a35c6:	515a      	str	r2, [r3, r5]
  2a35c8:	6b43      	ldr	r3, [r0, #52]
  2a35ca:	34d0      	adds	r4, #208
  2a35cc:	428b      	cmp	r3, r1
  2a35ce:	dcf5      	bgt.n	2a35bc <_ZN16PhysicAttributes20ClearBroadPhasePairsEv+0x14>
  2a35d0:	bdf0      	pop	{r4, r5, r6, r7, pc}
