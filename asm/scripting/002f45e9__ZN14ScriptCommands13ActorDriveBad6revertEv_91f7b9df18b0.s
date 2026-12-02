/* _ZN14ScriptCommands13ActorDriveBad6revertEv
 * ScriptCommands::ActorDriveBad::revert()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 72112
 * Address: 0x002f45e9  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 72112
 * Status: analysis listing
 */

002f45e8 <_ZN14ScriptCommands13ActorDriveBad6revertEv>:
  2f45e8:	b510      	push	{r4, lr}
  2f45ea:	2201      	movs	r2, #1
  2f45ec:	6900      	ldr	r0, [r0, #16]
  2f45ee:	2100      	movs	r1, #0
  2f45f0:	4c05      	ldr	r4, [pc, #20]	(2f4608 <_ZN14ScriptCommands13ActorDriveBad6revertEv+0x20>)
  2f45f2:	f7c2 f9a3 	bl	2b693c <_ZN11CHudManager16displayOnMinimapEP11LevelObjectbb>
  2f45f6:	4b05      	ldr	r3, [pc, #20]	(2f460c <_ZN14ScriptCommands13ActorDriveBad6revertEv+0x24>)
  2f45f8:	447c      	add	r4, pc
  2f45fa:	2100      	movs	r1, #0
  2f45fc:	58e3      	ldr	r3, [r4, r3]
  2f45fe:	6818      	ldr	r0, [r3, #0]
  2f4600:	f7c1 fb9e 	bl	2b5d40 <_ZN11CHudManager12showSpyGaugeEb>
  2f4604:	bd10      	pop	{r4, pc}
  2f4606:	46c0      	nop			(mov r8, r8)
  2f4608:	0037f58c 	.word	0x0037f58c
  2f460c:	000034a4 	.word	0x000034a4
