/* _ZN14ScriptCommands15StoryWaitKilledC1EP6Script
 * ScriptCommands::StoryWaitKilled::StoryWaitKilled(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66538
 * Address: 0x002eac01  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66538
 * Status: analysis listing
 */

002eac00 <_ZN14ScriptCommands15StoryWaitKilledC1EP6Script>:
  2eac00:	2200      	movs	r2, #0
  2eac02:	4b08      	ldr	r3, [pc, #32]	(2eac24 <_ZN14ScriptCommands15StoryWaitKilledC1EP6Script+0x24>)
  2eac04:	6142      	str	r2, [r0, #20]
  2eac06:	61c2      	str	r2, [r0, #28]
  2eac08:	6242      	str	r2, [r0, #36]
  2eac0a:	62c2      	str	r2, [r0, #44]
  2eac0c:	6342      	str	r2, [r0, #52]
  2eac0e:	4a06      	ldr	r2, [pc, #24]	(2eac28 <_ZN14ScriptCommands15StoryWaitKilledC1EP6Script+0x28>)
  2eac10:	447b      	add	r3, pc
  2eac12:	6041      	str	r1, [r0, #4]
  2eac14:	589a      	ldr	r2, [r3, r2]
  2eac16:	1c13      	adds	r3, r2, #0
  2eac18:	3308      	adds	r3, #8
  2eac1a:	323c      	adds	r2, #60
  2eac1c:	6003      	str	r3, [r0, #0]
  2eac1e:	6082      	str	r2, [r0, #8]
  2eac20:	4770      	bx	lr
  2eac22:	46c0      	nop			(mov r8, r8)
  2eac24:	00388f74 	.word	0x00388f74
  2eac28:	00002a04 	.word	0x00002a04
