/* _ZN13ScriptCommandIN4Data12HudHighlightEE8readDataEP11IStreamBase
 * ScriptCommand<Data::HudHighlight>::readData(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55235
 * Address: 0x003050ed  Size: 0xa
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55235
 * Status: analysis listing
 */

003050ec <_ZN13ScriptCommandIN4Data12HudHighlightEE8readDataEP11IStreamBase>:
  3050ec:	b510      	push	{r4, lr}
  3050ee:	3008      	adds	r0, #8
  3050f0:	f7ff ffc2 	bl	305078 <_ZN4Data12HudHighlight4readEP11IStreamBase>
  3050f4:	bd10      	pop	{r4, pc}
