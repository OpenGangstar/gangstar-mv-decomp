/* _ZN14ScriptCommands15ActorRepositionC2EP6Script
 * ScriptCommands::ActorReposition::ActorReposition(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57274
 * Address: 0x002e9379  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57274
 * Status: analysis listing
 */

002e9378 <_ZN14ScriptCommands15ActorRepositionC2EP6Script>:
  2e9378:	2200      	movs	r2, #0
  2e937a:	4b06      	ldr	r3, [pc, #24]	(2e9394 <_ZN14ScriptCommands15ActorRepositionC2EP6Script+0x1c>)
  2e937c:	6142      	str	r2, [r0, #20]
  2e937e:	4a06      	ldr	r2, [pc, #24]	(2e9398 <_ZN14ScriptCommands15ActorRepositionC2EP6Script+0x20>)
  2e9380:	447b      	add	r3, pc
  2e9382:	6041      	str	r1, [r0, #4]
  2e9384:	589a      	ldr	r2, [r3, r2]
  2e9386:	1c13      	adds	r3, r2, #0
  2e9388:	3308      	adds	r3, #8
  2e938a:	323c      	adds	r2, #60
  2e938c:	6003      	str	r3, [r0, #0]
  2e938e:	6082      	str	r2, [r0, #8]
  2e9390:	4770      	bx	lr
  2e9392:	46c0      	nop			(mov r8, r8)
  2e9394:	0038a804 	.word	0x0038a804
  2e9398:	00003690 	.word	0x00003690
