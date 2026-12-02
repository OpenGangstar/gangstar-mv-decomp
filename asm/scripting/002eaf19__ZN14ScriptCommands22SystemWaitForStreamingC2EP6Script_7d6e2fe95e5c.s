/* _ZN14ScriptCommands22SystemWaitForStreamingC2EP6Script
 * ScriptCommands::SystemWaitForStreaming::SystemWaitForStreaming(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66568
 * Address: 0x002eaf19  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66568
 * Status: analysis listing
 */

002eaf18 <_ZN14ScriptCommands22SystemWaitForStreamingC2EP6Script>:
  2eaf18:	2200      	movs	r2, #0
  2eaf1a:	4b06      	ldr	r3, [pc, #24]	(2eaf34 <_ZN14ScriptCommands22SystemWaitForStreamingC2EP6Script+0x1c>)
  2eaf1c:	60c2      	str	r2, [r0, #12]
  2eaf1e:	7402      	strb	r2, [r0, #16]
  2eaf20:	4a05      	ldr	r2, [pc, #20]	(2eaf38 <_ZN14ScriptCommands22SystemWaitForStreamingC2EP6Script+0x20>)
  2eaf22:	447b      	add	r3, pc
  2eaf24:	6041      	str	r1, [r0, #4]
  2eaf26:	589a      	ldr	r2, [r3, r2]
  2eaf28:	1c13      	adds	r3, r2, #0
  2eaf2a:	3308      	adds	r3, #8
  2eaf2c:	3234      	adds	r2, #52
  2eaf2e:	6003      	str	r3, [r0, #0]
  2eaf30:	6082      	str	r2, [r0, #8]
  2eaf32:	4770      	bx	lr
  2eaf34:	00388c62 	.word	0x00388c62
  2eaf38:	000013cc 	.word	0x000013cc
