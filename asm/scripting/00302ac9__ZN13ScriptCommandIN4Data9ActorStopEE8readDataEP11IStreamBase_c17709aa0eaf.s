/* _ZN13ScriptCommandIN4Data9ActorStopEE8readDataEP11IStreamBase
 * ScriptCommand<Data::ActorStop>::readData(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66592
 * Address: 0x00302ac9  Size: 0xa
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66592
 * Status: analysis listing
 */

00302ac8 <_ZN13ScriptCommandIN4Data9ActorStopEE8readDataEP11IStreamBase>:
  302ac8:	b510      	push	{r4, lr}
  302aca:	3008      	adds	r0, #8
  302acc:	f7ff ff98 	bl	302a00 <_ZN4Data9ActorStop4readEP11IStreamBase>
  302ad0:	bd10      	pop	{r4, pc}
