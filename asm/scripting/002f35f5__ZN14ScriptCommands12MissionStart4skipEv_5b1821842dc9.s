/* _ZN14ScriptCommands12MissionStart4skipEv
 * ScriptCommands::MissionStart::skip()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66031
 * Address: 0x002f35f5  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66031
 * Status: analysis listing
 */

002f35f4 <_ZN14ScriptCommands12MissionStart4skipEv>:
  2f35f4:	b510      	push	{r4, lr}
  2f35f6:	1c04      	adds	r4, r0, #0
  2f35f8:	f7da fbae 	bl	2cdd58 <_ZN12StoryManager11getInstanceEv>
  2f35fc:	6921      	ldr	r1, [r4, #16]
  2f35fe:	2200      	movs	r2, #0
  2f3600:	2301      	movs	r3, #1
  2f3602:	f7da fcf5 	bl	2cdff0 <_ZN12StoryManager12missionStartEiib>
  2f3606:	f015 fbbf 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  2f360a:	2301      	movs	r3, #1
  2f360c:	425b      	negs	r3, r3
  2f360e:	6861      	ldr	r1, [r4, #4]
  2f3610:	1c1a      	adds	r2, r3, #0
  2f3612:	f014 fa71 	bl	307af8 <_ZN13ScriptManager20freezeRunningScriptsEPK6ScriptN6Player8eContextEi>
  2f3616:	bd10      	pop	{r4, pc}
