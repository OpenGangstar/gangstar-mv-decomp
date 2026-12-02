/* _ZN14ScriptCommands10ScriptPlay5setupEv
 * ScriptCommands::ScriptPlay::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48727
 * Address: 0x002f2989  Size: 0xe
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48727
 * Status: analysis listing
 */

002f2988 <_ZN14ScriptCommands10ScriptPlay5setupEv>:
  2f2988:	b510      	push	{r4, lr}
  2f298a:	1c03      	adds	r3, r0, #0
  2f298c:	6919      	ldr	r1, [r3, #16]
  2f298e:	6840      	ldr	r0, [r0, #4]
  2f2990:	f7f5 f9be 	bl	2e7d10 <_ZN6Script10playScriptEi>
  2f2994:	bd10      	pop	{r4, pc}
