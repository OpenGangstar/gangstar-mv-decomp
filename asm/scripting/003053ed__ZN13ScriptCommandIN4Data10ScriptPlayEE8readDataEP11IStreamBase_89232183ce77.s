/* _ZN13ScriptCommandIN4Data10ScriptPlayEE8readDataEP11IStreamBase
 * ScriptCommand<Data::ScriptPlay>::readData(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49980
 * Address: 0x003053ed  Size: 0xa
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49980
 * Status: analysis listing
 */

003053ec <_ZN13ScriptCommandIN4Data10ScriptPlayEE8readDataEP11IStreamBase>:
  3053ec:	b510      	push	{r4, lr}
  3053ee:	3008      	adds	r0, #8
  3053f0:	f7ff ffc2 	bl	305378 <_ZN4Data10ScriptPlay4readEP11IStreamBase>
  3053f4:	bd10      	pop	{r4, pc}
