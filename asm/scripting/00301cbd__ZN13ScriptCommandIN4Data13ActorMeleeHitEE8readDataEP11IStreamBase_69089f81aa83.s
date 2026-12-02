/* _ZN13ScriptCommandIN4Data13ActorMeleeHitEE8readDataEP11IStreamBase
 * ScriptCommand<Data::ActorMeleeHit>::readData(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55799
 * Address: 0x00301cbd  Size: 0xa
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55799
 * Status: analysis listing
 */

00301cbc <_ZN13ScriptCommandIN4Data13ActorMeleeHitEE8readDataEP11IStreamBase>:
  301cbc:	b510      	push	{r4, lr}
  301cbe:	3008      	adds	r0, #8
  301cc0:	f7ff ff98 	bl	301bf4 <_ZN4Data13ActorMeleeHit4readEP11IStreamBase>
  301cc4:	bd10      	pop	{r4, pc}
