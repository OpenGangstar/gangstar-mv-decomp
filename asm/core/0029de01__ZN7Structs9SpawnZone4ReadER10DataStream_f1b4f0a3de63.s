/* _ZN7Structs9SpawnZone4ReadER10DataStream
 * Structs::SpawnZone::Read(DataStream&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 45933
 * Address: 0x0029de01  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:Structs; source-marker subsystem differs:world
 * Source file candidate: GameObjectManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 45933
 * Status: analysis listing
 */

0029de00 <_ZN7Structs9SpawnZone4ReadER10DataStream>:
  29de00:	b570      	push	{r4, r5, r6, lr}
  29de02:	1c0c      	adds	r4, r1, #0
  29de04:	1c05      	adds	r5, r0, #0
  29de06:	f7ff ffc5 	bl	29dd94 <_ZN7Structs10SpawnPoint4ReadER10DataStream>
  29de0a:	1c20      	adds	r0, r4, #0
  29de0c:	f0cb fc2a 	bl	369664 <_ZN10DataStream7ReadIntEv>
  29de10:	6568      	str	r0, [r5, #84]
  29de12:	1c20      	adds	r0, r4, #0
  29de14:	f0cb fc26 	bl	369664 <_ZN10DataStream7ReadIntEv>
  29de18:	65a8      	str	r0, [r5, #88]
  29de1a:	1c28      	adds	r0, r5, #0
  29de1c:	1c21      	adds	r1, r4, #0
  29de1e:	305c      	adds	r0, #92
  29de20:	f7ff fe74 	bl	29db0c <_ZN7Structs8SVector34ReadER10DataStream>
  29de24:	1c28      	adds	r0, r5, #0
  29de26:	3068      	adds	r0, #104
  29de28:	1c21      	adds	r1, r4, #0
  29de2a:	f7ff fe6f 	bl	29db0c <_ZN7Structs8SVector34ReadER10DataStream>
  29de2e:	bd70      	pop	{r4, r5, r6, pc}
