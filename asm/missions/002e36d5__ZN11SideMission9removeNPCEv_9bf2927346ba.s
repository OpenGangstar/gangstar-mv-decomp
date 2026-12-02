/* _ZN11SideMission9removeNPCEv
 * SideMission::removeNPC()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62813
 * Address: 0x002e36d5  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:SideMission
 * Source file candidate: SideMission.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62813
 * Status: analysis listing
 */

002e36d4 <_ZN11SideMission9removeNPCEv>:
  2e36d4:	b510      	push	{r4, lr}
  2e36d6:	4b06      	ldr	r3, [pc, #24]	(2e36f0 <_ZN11SideMission9removeNPCEv+0x1c>)
  2e36d8:	4a06      	ldr	r2, [pc, #24]	(2e36f4 <_ZN11SideMission9removeNPCEv+0x20>)
  2e36da:	1c04      	adds	r4, r0, #0
  2e36dc:	447b      	add	r3, pc
  2e36de:	589b      	ldr	r3, [r3, r2]
  2e36e0:	69a1      	ldr	r1, [r4, #24]
  2e36e2:	6818      	ldr	r0, [r3, #0]
  2e36e4:	6803      	ldr	r3, [r0, #0]
  2e36e6:	68db      	ldr	r3, [r3, #12]
  2e36e8:	4798      	blx	r3
  2e36ea:	2300      	movs	r3, #0
  2e36ec:	61a3      	str	r3, [r4, #24]
  2e36ee:	bd10      	pop	{r4, pc}
  2e36f0:	003904a8 	.word	0x003904a8
  2e36f4:	000021ac 	.word	0x000021ac
