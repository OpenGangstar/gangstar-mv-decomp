/* _ZN7MiniMap22cleanCarForMapTrackingEv
 * MiniMap::cleanCarForMapTracking()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49839
 * Address: 0x002bbbf9  Size: 0x4c
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:MiniMap
 * Source file candidate: MiniMap.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49839
 * Status: analysis listing
 */

002bbbf8 <_ZN7MiniMap22cleanCarForMapTrackingEv>:
  2bbbf8:	b570      	push	{r4, r5, r6, lr}
  2bbbfa:	6dc4      	ldr	r4, [r0, #92]
  2bbbfc:	1c05      	adds	r5, r0, #0
  2bbbfe:	355c      	adds	r5, #92
  2bbc00:	42a5      	cmp	r5, r4
  2bbc02:	d008      	beq.n	2bbc16 <_ZN7MiniMap22cleanCarForMapTrackingEv+0x1e>
  2bbc04:	68a0      	ldr	r0, [r4, #8]
  2bbc06:	2800      	cmp	r0, #0
  2bbc08:	d002      	beq.n	2bbc10 <_ZN7MiniMap22cleanCarForMapTrackingEv+0x18>
  2bbc0a:	6903      	ldr	r3, [r0, #16]
  2bbc0c:	2b00      	cmp	r3, #0
  2bbc0e:	d003      	beq.n	2bbc18 <_ZN7MiniMap22cleanCarForMapTrackingEv+0x20>
  2bbc10:	6824      	ldr	r4, [r4, #0]
  2bbc12:	42a5      	cmp	r5, r4
  2bbc14:	d1f6      	bne.n	2bbc04 <_ZN7MiniMap22cleanCarForMapTrackingEv+0xc>
  2bbc16:	bd70      	pop	{r4, r5, r6, pc}
  2bbc18:	f7e1 fdac 	bl	29d774 <_ZN17GameObjectManager9isVehicleEPK11LevelObject>
  2bbc1c:	2800      	cmp	r0, #0
  2bbc1e:	d0f7      	beq.n	2bbc10 <_ZN7MiniMap22cleanCarForMapTrackingEv+0x18>
  2bbc20:	68e5      	ldr	r5, [r4, #12]
  2bbc22:	2d00      	cmp	r5, #0
  2bbc24:	d005      	beq.n	2bbc32 <_ZN7MiniMap22cleanCarForMapTrackingEv+0x3a>
  2bbc26:	1c28      	adds	r0, r5, #0
  2bbc28:	f0a7 fa46 	bl	3630b8 <_ZN10AnimObjectD1Ev>
  2bbc2c:	1c28      	adds	r0, r5, #0
  2bbc2e:	f7c5 fbf9 	bl	281424 <_ZdlPv>
  2bbc32:	6823      	ldr	r3, [r4, #0]
  2bbc34:	6862      	ldr	r2, [r4, #4]
  2bbc36:	1c20      	adds	r0, r4, #0
  2bbc38:	2100      	movs	r1, #0
  2bbc3a:	6013      	str	r3, [r2, #0]
  2bbc3c:	605a      	str	r2, [r3, #4]
  2bbc3e:	f7c5 fbbb 	bl	2813b8 <_Z10CustomFreePvi>
  2bbc42:	e7e8      	b.n	2bbc16 <_ZN7MiniMap22cleanCarForMapTrackingEv+0x1e>
