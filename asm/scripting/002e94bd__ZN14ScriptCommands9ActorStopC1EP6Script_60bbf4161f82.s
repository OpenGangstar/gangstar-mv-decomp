/* _ZN14ScriptCommands9ActorStopC1EP6Script
 * ScriptCommands::ActorStop::ActorStop(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50697
 * Address: 0x002e94bd  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50697
 * Status: analysis listing
 */

002e94bc <_ZN14ScriptCommands9ActorStopC1EP6Script>:
  2e94bc:	2200      	movs	r2, #0
  2e94be:	4b06      	ldr	r3, [pc, #24]	(2e94d8 <_ZN14ScriptCommands9ActorStopC1EP6Script+0x1c>)
  2e94c0:	6142      	str	r2, [r0, #20]
  2e94c2:	4a06      	ldr	r2, [pc, #24]	(2e94dc <_ZN14ScriptCommands9ActorStopC1EP6Script+0x20>)
  2e94c4:	447b      	add	r3, pc
  2e94c6:	6041      	str	r1, [r0, #4]
  2e94c8:	589a      	ldr	r2, [r3, r2]
  2e94ca:	1c13      	adds	r3, r2, #0
  2e94cc:	3308      	adds	r3, #8
  2e94ce:	323c      	adds	r2, #60
  2e94d0:	6003      	str	r3, [r0, #0]
  2e94d2:	6082      	str	r2, [r0, #8]
  2e94d4:	4770      	bx	lr
  2e94d6:	46c0      	nop			(mov r8, r8)
  2e94d8:	0038a6c0 	.word	0x0038a6c0
  2e94dc:	000030dc 	.word	0x000030dc
