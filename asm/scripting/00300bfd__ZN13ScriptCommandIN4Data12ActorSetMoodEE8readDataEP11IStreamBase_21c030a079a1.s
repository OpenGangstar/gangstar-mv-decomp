/* _ZN13ScriptCommandIN4Data12ActorSetMoodEE8readDataEP11IStreamBase
 * ScriptCommand<Data::ActorSetMood>::readData(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52041
 * Address: 0x00300bfd  Size: 0xa
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52041
 * Status: analysis listing
 */

00300bfc <_ZN13ScriptCommandIN4Data12ActorSetMoodEE8readDataEP11IStreamBase>:
  300bfc:	b510      	push	{r4, lr}
  300bfe:	3008      	adds	r0, #8
  300c00:	f7ff ff7c 	bl	300afc <_ZN4Data12ActorSetMood4readEP11IStreamBase>
  300c04:	bd10      	pop	{r4, pc}
