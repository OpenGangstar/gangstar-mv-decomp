/* _ZN14ScriptCommands12PlayerSwitch5setupEv
 * ScriptCommands::PlayerSwitch::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56488
 * Address: 0x002f2cc1  Size: 0x1e
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56488
 * Status: analysis listing
 */

002f2cc0 <_ZN14ScriptCommands12PlayerSwitch5setupEv>:
  2f2cc0:	b510      	push	{r4, lr}
  2f2cc2:	1c03      	adds	r3, r0, #0
  2f2cc4:	6959      	ldr	r1, [r3, #20]
  2f2cc6:	6840      	ldr	r0, [r0, #4]
  2f2cc8:	f7f5 f8d6 	bl	2e7e78 <_ZNK6Script10findObjectEPKc>
  2f2ccc:	1f03      	subs	r3, r0, #4
  2f2cce:	1e42      	subs	r2, r0, #1
  2f2cd0:	4190      	sbcs	r0, r2
  2f2cd2:	4240      	negs	r0, r0
  2f2cd4:	4003      	ands	r3, r0
  2f2cd6:	1c18      	adds	r0, r3, #0
  2f2cd8:	f035 ff94 	bl	328c04 <_ZN6Player12switchPlayerEPS_>
  2f2cdc:	bd10      	pop	{r4, pc}
