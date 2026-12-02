/* _ZN13ScriptCommandIN4Data12PlayerSwitchEE8readDataEP11IStreamBase
 * ScriptCommand<Data::PlayerSwitch>::readData(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66640
 * Address: 0x00305da9  Size: 0xa
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66640
 * Status: analysis listing
 */

00305da8 <_ZN13ScriptCommandIN4Data12PlayerSwitchEE8readDataEP11IStreamBase>:
  305da8:	b510      	push	{r4, lr}
  305daa:	3008      	adds	r0, #8
  305dac:	f7ff ff98 	bl	305ce0 <_ZN4Data12PlayerSwitch4readEP11IStreamBase>
  305db0:	bd10      	pop	{r4, pc}
