/* _ZN14ScriptCommands13ActorDriveBad6resumeEv
 * ScriptCommands::ActorDriveBad::resume()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65059
 * Address: 0x002f45b1  Size: 0x1c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65059
 * Status: analysis listing
 */

002f45b0 <_ZN14ScriptCommands13ActorDriveBad6resumeEv>:
  2f45b0:	b510      	push	{r4, lr}
  2f45b2:	4b04      	ldr	r3, [pc, #16]	(2f45c4 <_ZN14ScriptCommands13ActorDriveBad6resumeEv+0x14>)
  2f45b4:	4a04      	ldr	r2, [pc, #16]	(2f45c8 <_ZN14ScriptCommands13ActorDriveBad6resumeEv+0x18>)
  2f45b6:	2101      	movs	r1, #1
  2f45b8:	447b      	add	r3, pc
  2f45ba:	589b      	ldr	r3, [r3, r2]
  2f45bc:	6818      	ldr	r0, [r3, #0]
  2f45be:	f7c1 fbbf 	bl	2b5d40 <_ZN11CHudManager12showSpyGaugeEb>
  2f45c2:	bd10      	pop	{r4, pc}
  2f45c4:	0037f5cc 	.word	0x0037f5cc
  2f45c8:	000034a4 	.word	0x000034a4
