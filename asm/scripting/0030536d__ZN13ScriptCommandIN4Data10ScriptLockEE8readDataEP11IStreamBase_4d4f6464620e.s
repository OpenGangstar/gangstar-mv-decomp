/* _ZN13ScriptCommandIN4Data10ScriptLockEE8readDataEP11IStreamBase
 * ScriptCommand<Data::ScriptLock>::readData(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46284
 * Address: 0x0030536d  Size: 0xa
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46284
 * Status: analysis listing
 */

0030536c <_ZN13ScriptCommandIN4Data10ScriptLockEE8readDataEP11IStreamBase>:
  30536c:	b510      	push	{r4, lr}
  30536e:	3008      	adds	r0, #8
  305370:	f7ff ffc2 	bl	3052f8 <_ZN4Data10ScriptLock4readEP11IStreamBase>
  305374:	bd10      	pop	{r4, pc}
