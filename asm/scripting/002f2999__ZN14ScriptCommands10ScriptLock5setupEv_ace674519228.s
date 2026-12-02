/* _ZN14ScriptCommands10ScriptLock5setupEv
 * ScriptCommands::ScriptLock::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71553
 * Address: 0x002f2999  Size: 0x16
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71553
 * Status: analysis listing
 */

002f2998 <_ZN14ScriptCommands10ScriptLock5setupEv>:
  2f2998:	b510      	push	{r4, lr}
  2f299a:	1c04      	adds	r4, r0, #0
  2f299c:	f016 f9f4 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  2f29a0:	6921      	ldr	r1, [r4, #16]
  2f29a2:	2200      	movs	r2, #0
  2f29a4:	f014 f9be 	bl	306d24 <_ZNK13ScriptManager9getScriptEiN6Script5eTypeE>
  2f29a8:	f7f5 f900 	bl	2e7bac <_ZN6Script4lockEv>
  2f29ac:	bd10      	pop	{r4, pc}
