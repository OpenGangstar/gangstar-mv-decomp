/* _ZN13ScriptCommandIN4Data12SystemRandomEE8readDataEP11IStreamBase
 * ScriptCommand<Data::SystemRandom>::readData(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55180
 * Address: 0x002fe511  Size: 0xa
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55180
 * Status: analysis listing
 */

002fe510 <_ZN13ScriptCommandIN4Data12SystemRandomEE8readDataEP11IStreamBase>:
  2fe510:	b510      	push	{r4, lr}
  2fe512:	3008      	adds	r0, #8
  2fe514:	f7ff ff8c 	bl	2fe430 <_ZN4Data12SystemRandom4readEP11IStreamBase>
  2fe518:	bd10      	pop	{r4, pc}
