/* _ZN14ScriptCommands8CineStop4skipEv
 * ScriptCommands::CineStop::skip()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62698
 * Address: 0x002f3a65  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62698
 * Status: analysis listing
 */

002f3a64 <_ZN14ScriptCommands8CineStop4skipEv>:
  2f3a64:	b510      	push	{r4, lr}
  2f3a66:	f015 f98f 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  2f3a6a:	2103      	movs	r1, #3
  2f3a6c:	f014 f8f8 	bl	307c60 <_ZN13ScriptManager8setStateENS_5StateE>
  2f3a70:	f015 f98a 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  2f3a74:	2100      	movs	r1, #0
  2f3a76:	f014 f8f3 	bl	307c60 <_ZN13ScriptManager8setStateENS_5StateE>
  2f3a7a:	bd10      	pop	{r4, pc}
