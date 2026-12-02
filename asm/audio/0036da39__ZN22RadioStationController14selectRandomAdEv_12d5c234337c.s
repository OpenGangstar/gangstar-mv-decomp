/* _ZN22RadioStationController14selectRandomAdEv
 * RadioStationController::selectRandomAd()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64494
 * Address: 0x0036da39  Size: 0x58
 * Instruction mode: Thumb
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:RadioStationController
 * Source file candidate: RadioStationController.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64494
 * Status: analysis listing
 */

0036da38 <_ZN22RadioStationController14selectRandomAdEv>:
  36da38:	b570      	push	{r4, r5, r6, lr}
  36da3a:	68c3      	ldr	r3, [r0, #12]
  36da3c:	1c04      	adds	r4, r0, #0
  36da3e:	2b00      	cmp	r3, #0
  36da40:	d10c      	bne.n	36da5c <_ZN22RadioStationController14selectRandomAdEv+0x24>
  36da42:	6902      	ldr	r2, [r0, #16]
  36da44:	2a00      	cmp	r2, #0
  36da46:	dd08      	ble.n	36da5a <_ZN22RadioStationController14selectRandomAdEv+0x22>
  36da48:	68a0      	ldr	r0, [r4, #8]
  36da4a:	009a      	lsls	r2, r3, #2
  36da4c:	6861      	ldr	r1, [r4, #4]
  36da4e:	5880      	ldr	r0, [r0, r2]
  36da50:	3301      	adds	r3, #1
  36da52:	5088      	str	r0, [r1, r2]
  36da54:	6922      	ldr	r2, [r4, #16]
  36da56:	4293      	cmp	r3, r2
  36da58:	dbf6      	blt.n	36da48 <_ZN22RadioStationController14selectRandomAdEv+0x10>
  36da5a:	60e2      	str	r2, [r4, #12]
  36da5c:	f135 fa6e 	bl	4a2f3c <_ZN6glitch2os10Randomizer4randEv>
  36da60:	68e5      	ldr	r5, [r4, #12]
  36da62:	1c29      	adds	r1, r5, #0
  36da64:	f711 e964 	blx	27ed30 <_stack+0x1fed30>
  36da68:	6862      	ldr	r2, [r4, #4]
  36da6a:	008b      	lsls	r3, r1, #2
  36da6c:	3d01      	subs	r5, #1
  36da6e:	58d0      	ldr	r0, [r2, r3]
  36da70:	60e5      	str	r5, [r4, #12]
  36da72:	42a9      	cmp	r1, r5
  36da74:	da0b      	bge.n	36da8e <_ZN22RadioStationController14selectRandomAdEv+0x56>
  36da76:	1c4d      	adds	r5, r1, #1
  36da78:	00ad      	lsls	r5, r5, #2
  36da7a:	e000      	b.n	36da7e <_ZN22RadioStationController14selectRandomAdEv+0x46>
  36da7c:	6862      	ldr	r2, [r4, #4]
  36da7e:	5956      	ldr	r6, [r2, r5]
  36da80:	3101      	adds	r1, #1
  36da82:	3504      	adds	r5, #4
  36da84:	50d6      	str	r6, [r2, r3]
  36da86:	68e2      	ldr	r2, [r4, #12]
  36da88:	3304      	adds	r3, #4
  36da8a:	428a      	cmp	r2, r1
  36da8c:	dcf6      	bgt.n	36da7c <_ZN22RadioStationController14selectRandomAdEv+0x44>
  36da8e:	bd70      	pop	{r4, r5, r6, pc}
