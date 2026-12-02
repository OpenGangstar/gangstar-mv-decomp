/* _ZN14ScriptCommands13ActorMeleeHit5setupEv
 * ScriptCommands::ActorMeleeHit::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57995
 * Address: 0x002f3fcd  Size: 0x12
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57995
 * Status: analysis listing
 */

002f3fcc <_ZN14ScriptCommands13ActorMeleeHit5setupEv>:
  2f3fcc:	b510      	push	{r4, lr}
  2f3fce:	1c03      	adds	r3, r0, #0
  2f3fd0:	6959      	ldr	r1, [r3, #20]
  2f3fd2:	6840      	ldr	r0, [r0, #4]
  2f3fd4:	f7f3 ff50 	bl	2e7e78 <_ZNK6Script10findObjectEPKc>
  2f3fd8:	f023 f838 	bl	31704c <_ZN9Character8meleeHitEv>
  2f3fdc:	bd10      	pop	{r4, pc}
