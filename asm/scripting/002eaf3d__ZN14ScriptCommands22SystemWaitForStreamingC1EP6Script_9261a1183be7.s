/* _ZN14ScriptCommands22SystemWaitForStreamingC1EP6Script
 * ScriptCommands::SystemWaitForStreaming::SystemWaitForStreaming(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49948
 * Address: 0x002eaf3d  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49948
 * Status: analysis listing
 */

002eaf3c <_ZN14ScriptCommands22SystemWaitForStreamingC1EP6Script>:
  2eaf3c:	2200      	movs	r2, #0
  2eaf3e:	4b06      	ldr	r3, [pc, #24]	(2eaf58 <_ZN14ScriptCommands22SystemWaitForStreamingC1EP6Script+0x1c>)
  2eaf40:	60c2      	str	r2, [r0, #12]
  2eaf42:	7402      	strb	r2, [r0, #16]
  2eaf44:	4a05      	ldr	r2, [pc, #20]	(2eaf5c <_ZN14ScriptCommands22SystemWaitForStreamingC1EP6Script+0x20>)
  2eaf46:	447b      	add	r3, pc
  2eaf48:	6041      	str	r1, [r0, #4]
  2eaf4a:	589a      	ldr	r2, [r3, r2]
  2eaf4c:	1c13      	adds	r3, r2, #0
  2eaf4e:	3308      	adds	r3, #8
  2eaf50:	3234      	adds	r2, #52
  2eaf52:	6003      	str	r3, [r0, #0]
  2eaf54:	6082      	str	r2, [r0, #8]
  2eaf56:	4770      	bx	lr
  2eaf58:	00388c3e 	.word	0x00388c3e
  2eaf5c:	000013cc 	.word	0x000013cc
