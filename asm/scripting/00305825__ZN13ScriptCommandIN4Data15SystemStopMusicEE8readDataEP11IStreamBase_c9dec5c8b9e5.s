/* _ZN13ScriptCommandIN4Data15SystemStopMusicEE8readDataEP11IStreamBase
 * ScriptCommand<Data::SystemStopMusic>::readData(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48859
 * Address: 0x00305825  Size: 0xa
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48859
 * Status: analysis listing
 */

00305824 <_ZN13ScriptCommandIN4Data15SystemStopMusicEE8readDataEP11IStreamBase>:
  305824:	b510      	push	{r4, lr}
  305826:	3008      	adds	r0, #8
  305828:	f7ff ffc2 	bl	3057b0 <_ZN4Data15SystemStopMusic4readEP11IStreamBase>
  30582c:	bd10      	pop	{r4, pc}
