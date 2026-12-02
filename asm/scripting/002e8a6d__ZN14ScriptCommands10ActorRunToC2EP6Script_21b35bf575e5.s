/* _ZN14ScriptCommands10ActorRunToC2EP6Script
 * ScriptCommands::ActorRunTo::ActorRunTo(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48010
 * Address: 0x002e8a6d  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48010
 * Status: analysis listing
 */

002e8a6c <_ZN14ScriptCommands10ActorRunToC2EP6Script>:
  2e8a6c:	2200      	movs	r2, #0
  2e8a6e:	4b06      	ldr	r3, [pc, #24]	(2e8a88 <_ZN14ScriptCommands10ActorRunToC2EP6Script+0x1c>)
  2e8a70:	6142      	str	r2, [r0, #20]
  2e8a72:	61c2      	str	r2, [r0, #28]
  2e8a74:	4a05      	ldr	r2, [pc, #20]	(2e8a8c <_ZN14ScriptCommands10ActorRunToC2EP6Script+0x20>)
  2e8a76:	447b      	add	r3, pc
  2e8a78:	6041      	str	r1, [r0, #4]
  2e8a7a:	589a      	ldr	r2, [r3, r2]
  2e8a7c:	1c13      	adds	r3, r2, #0
  2e8a7e:	3308      	adds	r3, #8
  2e8a80:	323c      	adds	r2, #60
  2e8a82:	6003      	str	r3, [r0, #0]
  2e8a84:	6082      	str	r2, [r0, #8]
  2e8a86:	4770      	bx	lr
  2e8a88:	0038b10e 	.word	0x0038b10e
  2e8a8c:	0000096c 	.word	0x0000096c
