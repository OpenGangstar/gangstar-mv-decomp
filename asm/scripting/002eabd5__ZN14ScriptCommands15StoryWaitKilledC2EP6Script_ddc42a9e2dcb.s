/* _ZN14ScriptCommands15StoryWaitKilledC2EP6Script
 * ScriptCommands::StoryWaitKilled::StoryWaitKilled(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50973
 * Address: 0x002eabd5  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50973
 * Status: analysis listing
 */

002eabd4 <_ZN14ScriptCommands15StoryWaitKilledC2EP6Script>:
  2eabd4:	2200      	movs	r2, #0
  2eabd6:	4b08      	ldr	r3, [pc, #32]	(2eabf8 <_ZN14ScriptCommands15StoryWaitKilledC2EP6Script+0x24>)
  2eabd8:	6142      	str	r2, [r0, #20]
  2eabda:	61c2      	str	r2, [r0, #28]
  2eabdc:	6242      	str	r2, [r0, #36]
  2eabde:	62c2      	str	r2, [r0, #44]
  2eabe0:	6342      	str	r2, [r0, #52]
  2eabe2:	4a06      	ldr	r2, [pc, #24]	(2eabfc <_ZN14ScriptCommands15StoryWaitKilledC2EP6Script+0x28>)
  2eabe4:	447b      	add	r3, pc
  2eabe6:	6041      	str	r1, [r0, #4]
  2eabe8:	589a      	ldr	r2, [r3, r2]
  2eabea:	1c13      	adds	r3, r2, #0
  2eabec:	3308      	adds	r3, #8
  2eabee:	323c      	adds	r2, #60
  2eabf0:	6003      	str	r3, [r0, #0]
  2eabf2:	6082      	str	r2, [r0, #8]
  2eabf4:	4770      	bx	lr
  2eabf6:	46c0      	nop			(mov r8, r8)
  2eabf8:	00388fa0 	.word	0x00388fa0
  2eabfc:	00002a04 	.word	0x00002a04
