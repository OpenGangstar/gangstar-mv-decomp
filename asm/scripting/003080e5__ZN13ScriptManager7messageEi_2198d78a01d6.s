/* _ZN13ScriptManager7messageEi
 * ScriptManager::message(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67588
 * Address: 0x003080e5  Size: 0x12
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67588
 * Status: analysis listing
 */

003080e4 <_ZN13ScriptManager7messageEi>:
  3080e4:	b510      	push	{r4, lr}
  3080e6:	1c0c      	adds	r4, r1, #0
  3080e8:	f7c5 fe36 	bl	2cdd58 <_ZN12StoryManager11getInstanceEv>
  3080ec:	1c21      	adds	r1, r4, #0
  3080ee:	6840      	ldr	r0, [r0, #4]
  3080f0:	f7dd f876 	bl	2e51e0 <_ZN7Mission7messageEi>
  3080f4:	bd10      	pop	{r4, pc}
