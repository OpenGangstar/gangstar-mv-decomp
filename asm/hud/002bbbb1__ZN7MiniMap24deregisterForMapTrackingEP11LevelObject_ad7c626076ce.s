/* _ZN7MiniMap24deregisterForMapTrackingEP11LevelObject
 * MiniMap::deregisterForMapTracking(LevelObject*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71734
 * Address: 0x002bbbb1  Size: 0x48
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:MiniMap
 * Source file candidate: MiniMap.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71734
 * Status: analysis listing
 */

002bbbb0 <_ZN7MiniMap24deregisterForMapTrackingEP11LevelObject>:
  2bbbb0:	b570      	push	{r4, r5, r6, lr}
  2bbbb2:	1c06      	adds	r6, r0, #0
  2bbbb4:	1c08      	adds	r0, r1, #0
  2bbbb6:	1c0d      	adds	r5, r1, #0
  2bbbb8:	f7e3 fcda 	bl	29f570 <_ZNK11LevelObject10getMapIconEv>
  2bbbbc:	3001      	adds	r0, #1
  2bbbbe:	d008      	beq.n	2bbbd2 <_ZN7MiniMap24deregisterForMapTrackingEP11LevelObject+0x22>
  2bbbc0:	6df4      	ldr	r4, [r6, #92]
  2bbbc2:	365c      	adds	r6, #92
  2bbbc4:	e003      	b.n	2bbbce <_ZN7MiniMap24deregisterForMapTrackingEP11LevelObject+0x1e>
  2bbbc6:	68a3      	ldr	r3, [r4, #8]
  2bbbc8:	429d      	cmp	r5, r3
  2bbbca:	d003      	beq.n	2bbbd4 <_ZN7MiniMap24deregisterForMapTrackingEP11LevelObject+0x24>
  2bbbcc:	6824      	ldr	r4, [r4, #0]
  2bbbce:	42a6      	cmp	r6, r4
  2bbbd0:	d1f9      	bne.n	2bbbc6 <_ZN7MiniMap24deregisterForMapTrackingEP11LevelObject+0x16>
  2bbbd2:	bd70      	pop	{r4, r5, r6, pc}
  2bbbd4:	68e5      	ldr	r5, [r4, #12]
  2bbbd6:	2d00      	cmp	r5, #0
  2bbbd8:	d005      	beq.n	2bbbe6 <_ZN7MiniMap24deregisterForMapTrackingEP11LevelObject+0x36>
  2bbbda:	1c28      	adds	r0, r5, #0
  2bbbdc:	f0a7 fa6c 	bl	3630b8 <_ZN10AnimObjectD1Ev>
  2bbbe0:	1c28      	adds	r0, r5, #0
  2bbbe2:	f7c5 fc1f 	bl	281424 <_ZdlPv>
  2bbbe6:	6823      	ldr	r3, [r4, #0]
  2bbbe8:	6862      	ldr	r2, [r4, #4]
  2bbbea:	1c20      	adds	r0, r4, #0
  2bbbec:	2100      	movs	r1, #0
  2bbbee:	6013      	str	r3, [r2, #0]
  2bbbf0:	605a      	str	r2, [r3, #4]
  2bbbf2:	f7c5 fbe1 	bl	2813b8 <_Z10CustomFreePvi>
  2bbbf6:	e7ec      	b.n	2bbbd2 <_ZN7MiniMap24deregisterForMapTrackingEP11LevelObject+0x22>
