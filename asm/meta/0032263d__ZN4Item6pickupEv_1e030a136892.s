/* _ZN4Item6pickupEv
 * Item::pickup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54153
 * Address: 0x0032263d  Size: 0x32
 * Instruction mode: Thumb
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:Item
 * Source file candidate: Item.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54153
 * Status: analysis listing
 */

0032263c <_ZN4Item6pickupEv>:
  32263c:	b510      	push	{r4, lr}
  32263e:	1c04      	adds	r4, r0, #0
  322640:	f7ff fcc2 	bl	321fc8 <_ZNK4Item8unlockedEv>
  322644:	2800      	cmp	r0, #0
  322646:	d100      	bne.n	32264a <_ZN4Item6pickupEv+0xe>
  322648:	bd10      	pop	{r4, pc}
  32264a:	1c20      	adds	r0, r4, #0
  32264c:	f7ff fe84 	bl	322358 <_ZN4Item8isUsableEv>
  322650:	2800      	cmp	r0, #0
  322652:	d0f9      	beq.n	322648 <_ZN4Item6pickupEv+0xc>
  322654:	1c20      	adds	r0, r4, #0
  322656:	f7ff fdbf 	bl	3221d8 <_ZN4Item3addEv>
  32265a:	1c20      	adds	r0, r4, #0
  32265c:	f7ff febc 	bl	3223d8 <_ZN4Item15playPickupSoundEv>
  322660:	1c20      	adds	r0, r4, #0
  322662:	f7ff ffcd 	bl	322600 <_ZN4Item4lockEv>
  322666:	1c20      	adds	r0, r4, #0
  322668:	f7ff fefe 	bl	322468 <_ZN4Item14displayCounterEv>
  32266c:	e7ec      	b.n	322648 <_ZN4Item6pickupEv+0xc>
