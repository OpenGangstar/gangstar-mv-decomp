/* _ZN14ScriptCommands10ActorRunToC1EP6Script
 * ScriptCommands::ActorRunTo::ActorRunTo(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58842
 * Address: 0x002e8a91  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58842
 * Status: analysis listing
 */

002e8a90 <_ZN14ScriptCommands10ActorRunToC1EP6Script>:
  2e8a90:	2200      	movs	r2, #0
  2e8a92:	4b06      	ldr	r3, [pc, #24]	(2e8aac <_ZN14ScriptCommands10ActorRunToC1EP6Script+0x1c>)
  2e8a94:	6142      	str	r2, [r0, #20]
  2e8a96:	61c2      	str	r2, [r0, #28]
  2e8a98:	4a05      	ldr	r2, [pc, #20]	(2e8ab0 <_ZN14ScriptCommands10ActorRunToC1EP6Script+0x20>)
  2e8a9a:	447b      	add	r3, pc
  2e8a9c:	6041      	str	r1, [r0, #4]
  2e8a9e:	589a      	ldr	r2, [r3, r2]
  2e8aa0:	1c13      	adds	r3, r2, #0
  2e8aa2:	3308      	adds	r3, #8
  2e8aa4:	323c      	adds	r2, #60
  2e8aa6:	6003      	str	r3, [r0, #0]
  2e8aa8:	6082      	str	r2, [r0, #8]
  2e8aaa:	4770      	bx	lr
  2e8aac:	0038b0ea 	.word	0x0038b0ea
  2e8ab0:	0000096c 	.word	0x0000096c
