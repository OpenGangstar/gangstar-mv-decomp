/* _ZN14ScriptCommands12TutorialHide5setupEv
 * ScriptCommands::TutorialHide::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60109
 * Address: 0x002f1ac9  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60109
 * Status: analysis listing
 */

002f1ac8 <_ZN14ScriptCommands12TutorialHide5setupEv>:
  2f1ac8:	b510      	push	{r4, lr}
  2f1aca:	f064 fa07 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  2f1ace:	f062 ff53 	bl	354978 <_ZNK11MenuManager8getDepthEv>
  2f1ad2:	2800      	cmp	r0, #0
  2f1ad4:	dd03      	ble.n	2f1ade <_ZN14ScriptCommands12TutorialHide5setupEv+0x16>
  2f1ad6:	f064 fa01 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  2f1ada:	f063 fcab 	bl	355434 <_ZN11MenuManager13closeTutorialEv>
  2f1ade:	bd10      	pop	{r4, pc}
