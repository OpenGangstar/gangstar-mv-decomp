/* _ZN14ScriptCommands6Dialog4skipEv
 * ScriptCommands::Dialog::skip()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61174
 * Address: 0x002fca19  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61174
 * Status: analysis listing
 */

002fca18 <_ZN14ScriptCommands6Dialog4skipEv>:
  2fca18:	b510      	push	{r4, lr}
  2fca1a:	f7ff ffcb 	bl	2fc9b4 <_ZN14ScriptCommands6Dialog3endEv>
  2fca1e:	f059 fa5d 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  2fca22:	2201      	movs	r2, #1
  2fca24:	1c04      	adds	r4, r0, #0
  2fca26:	4252      	negs	r2, r2
  2fca28:	2102      	movs	r1, #2
  2fca2a:	2300      	movs	r3, #0
  2fca2c:	f058 fc22 	bl	355274 <_ZN11MenuManager7setTextENS_5eTextEiPi>
  2fca30:	1c20      	adds	r0, r4, #0
  2fca32:	f058 f9c9 	bl	354dc8 <_ZN11MenuManager15hideDialogArrowEv>
  2fca36:	bd10      	pop	{r4, pc}
