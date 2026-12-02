/* _ZN13ScriptCommandIN4Data10ActorShootEE8readDataEP11IStreamBase
 * ScriptCommand<Data::ActorShoot>::readData(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52954
 * Address: 0x00302009  Size: 0xa
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52954
 * Status: analysis listing
 */

00302008 <_ZN13ScriptCommandIN4Data10ActorShootEE8readDataEP11IStreamBase>:
  302008:	b510      	push	{r4, lr}
  30200a:	3008      	adds	r0, #8
  30200c:	f7ff ff98 	bl	301f40 <_ZN4Data10ActorShoot4readEP11IStreamBase>
  302010:	bd10      	pop	{r4, pc}
