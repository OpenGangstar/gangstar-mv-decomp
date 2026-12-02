/* _ZN11SideMission5startEv
 * SideMission::start()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69473
 * Address: 0x002e3c49  Size: 0x1c
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:SideMission
 * Source file candidate: SideMission.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69473
 * Status: analysis listing
 */

002e3c48 <_ZN11SideMission5startEv>:
  2e3c48:	b510      	push	{r4, lr}
  2e3c4a:	2300      	movs	r3, #0
  2e3c4c:	6143      	str	r3, [r0, #20]
  2e3c4e:	2301      	movs	r3, #1
  2e3c50:	6043      	str	r3, [r0, #4]
  2e3c52:	f025 f899 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  2e3c56:	2301      	movs	r3, #1
  2e3c58:	425b      	negs	r3, r3
  2e3c5a:	2100      	movs	r1, #0
  2e3c5c:	1c1a      	adds	r2, r3, #0
  2e3c5e:	f023 ff4b 	bl	307af8 <_ZN13ScriptManager20freezeRunningScriptsEPK6ScriptN6Player8eContextEi>
  2e3c62:	bd10      	pop	{r4, pc}
