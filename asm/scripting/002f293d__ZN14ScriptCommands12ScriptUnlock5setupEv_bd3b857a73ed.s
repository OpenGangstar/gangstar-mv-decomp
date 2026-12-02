/* _ZN14ScriptCommands12ScriptUnlock5setupEv
 * ScriptCommands::ScriptUnlock::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67763
 * Address: 0x002f293d  Size: 0x16
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67763
 * Status: analysis listing
 */

002f293c <_ZN14ScriptCommands12ScriptUnlock5setupEv>:
  2f293c:	b510      	push	{r4, lr}
  2f293e:	1c04      	adds	r4, r0, #0
  2f2940:	f016 fa22 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  2f2944:	6921      	ldr	r1, [r4, #16]
  2f2946:	2200      	movs	r2, #0
  2f2948:	f014 f9ec 	bl	306d24 <_ZNK13ScriptManager9getScriptEiN6Script5eTypeE>
  2f294c:	f7f5 f948 	bl	2e7be0 <_ZN6Script3runEv>
  2f2950:	bd10      	pop	{r4, pc}
