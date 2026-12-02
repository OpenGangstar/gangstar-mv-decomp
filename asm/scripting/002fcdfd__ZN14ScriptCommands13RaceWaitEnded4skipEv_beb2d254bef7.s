/* _ZN14ScriptCommands13RaceWaitEnded4skipEv
 * ScriptCommands::RaceWaitEnded::skip()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62364
 * Address: 0x002fcdfd  Size: 0x14
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62364
 * Status: analysis listing
 */

002fcdfc <_ZN14ScriptCommands13RaceWaitEnded4skipEv>:
  2fcdfc:	b510      	push	{r4, lr}
  2fcdfe:	f78b fc0d 	bl	28861c <_ZN18WantedLevelManager11getInstanceEv>
  2fce02:	f7cd f88b 	bl	2c9f1c <_ZN18WantedLevelManager6unlockEv>
  2fce06:	f78b fc09 	bl	28861c <_ZN18WantedLevelManager11getInstanceEv>
  2fce0a:	f7cd f867 	bl	2c9edc <_ZN18WantedLevelManager18restoreWantedLevelEv>
  2fce0e:	bd10      	pop	{r4, pc}
