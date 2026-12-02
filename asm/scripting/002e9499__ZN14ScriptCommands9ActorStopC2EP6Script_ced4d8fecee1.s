/* _ZN14ScriptCommands9ActorStopC2EP6Script
 * ScriptCommands::ActorStop::ActorStop(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66218
 * Address: 0x002e9499  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66218
 * Status: analysis listing
 */

002e9498 <_ZN14ScriptCommands9ActorStopC2EP6Script>:
  2e9498:	2200      	movs	r2, #0
  2e949a:	4b06      	ldr	r3, [pc, #24]	(2e94b4 <_ZN14ScriptCommands9ActorStopC2EP6Script+0x1c>)
  2e949c:	6142      	str	r2, [r0, #20]
  2e949e:	4a06      	ldr	r2, [pc, #24]	(2e94b8 <_ZN14ScriptCommands9ActorStopC2EP6Script+0x20>)
  2e94a0:	447b      	add	r3, pc
  2e94a2:	6041      	str	r1, [r0, #4]
  2e94a4:	589a      	ldr	r2, [r3, r2]
  2e94a6:	1c13      	adds	r3, r2, #0
  2e94a8:	3308      	adds	r3, #8
  2e94aa:	323c      	adds	r2, #60
  2e94ac:	6003      	str	r3, [r0, #0]
  2e94ae:	6082      	str	r2, [r0, #8]
  2e94b0:	4770      	bx	lr
  2e94b2:	46c0      	nop			(mov r8, r8)
  2e94b4:	0038a6e4 	.word	0x0038a6e4
  2e94b8:	000030dc 	.word	0x000030dc
