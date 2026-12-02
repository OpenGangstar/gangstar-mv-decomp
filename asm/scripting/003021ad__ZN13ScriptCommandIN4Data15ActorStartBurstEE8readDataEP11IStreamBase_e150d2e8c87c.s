/* _ZN13ScriptCommandIN4Data15ActorStartBurstEE8readDataEP11IStreamBase
 * ScriptCommand<Data::ActorStartBurst>::readData(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61479
 * Address: 0x003021ad  Size: 0xa
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61479
 * Status: analysis listing
 */

003021ac <_ZN13ScriptCommandIN4Data15ActorStartBurstEE8readDataEP11IStreamBase>:
  3021ac:	b510      	push	{r4, lr}
  3021ae:	3008      	adds	r0, #8
  3021b0:	f7ff ff98 	bl	3020e4 <_ZN4Data15ActorStartBurst4readEP11IStreamBase>
  3021b4:	bd10      	pop	{r4, pc}
