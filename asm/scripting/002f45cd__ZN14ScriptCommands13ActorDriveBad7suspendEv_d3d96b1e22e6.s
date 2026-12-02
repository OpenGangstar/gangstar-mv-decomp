/* _ZN14ScriptCommands13ActorDriveBad7suspendEv
 * ScriptCommands::ActorDriveBad::suspend()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54952
 * Address: 0x002f45cd  Size: 0x1c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54952
 * Status: analysis listing
 */

002f45cc <_ZN14ScriptCommands13ActorDriveBad7suspendEv>:
  2f45cc:	b510      	push	{r4, lr}
  2f45ce:	4b04      	ldr	r3, [pc, #16]	(2f45e0 <_ZN14ScriptCommands13ActorDriveBad7suspendEv+0x14>)
  2f45d0:	4a04      	ldr	r2, [pc, #16]	(2f45e4 <_ZN14ScriptCommands13ActorDriveBad7suspendEv+0x18>)
  2f45d2:	2100      	movs	r1, #0
  2f45d4:	447b      	add	r3, pc
  2f45d6:	589b      	ldr	r3, [r3, r2]
  2f45d8:	6818      	ldr	r0, [r3, #0]
  2f45da:	f7c1 fbb1 	bl	2b5d40 <_ZN11CHudManager12showSpyGaugeEb>
  2f45de:	bd10      	pop	{r4, pc}
  2f45e0:	0037f5b0 	.word	0x0037f5b0
  2f45e4:	000034a4 	.word	0x000034a4
