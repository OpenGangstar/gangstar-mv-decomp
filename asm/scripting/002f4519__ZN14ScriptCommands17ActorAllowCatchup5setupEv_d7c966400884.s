/* _ZN14ScriptCommands17ActorAllowCatchup5setupEv
 * ScriptCommands::ActorAllowCatchup::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66390
 * Address: 0x002f4519  Size: 0xc
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66390
 * Status: analysis listing
 */

002f4518 <_ZN14ScriptCommands17ActorAllowCatchup5setupEv>:
  2f4518:	b510      	push	{r4, lr}
  2f451a:	6843      	ldr	r3, [r0, #4]
  2f451c:	6958      	ldr	r0, [r3, #20]
  2f451e:	f018 f9db 	bl	30c8d8 <_ZN9Character12allowCatchupEv>
  2f4522:	bd10      	pop	{r4, pc}
