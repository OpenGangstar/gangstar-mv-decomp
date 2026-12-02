/* _ZN14ScriptCommands11SystemDebugC2EP6Script
 * ScriptCommands::SystemDebug::SystemDebug(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57018
 * Address: 0x002eaf89  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57018
 * Status: analysis listing
 */

002eaf88 <_ZN14ScriptCommands11SystemDebugC2EP6Script>:
  2eaf88:	2200      	movs	r2, #0
  2eaf8a:	4b06      	ldr	r3, [pc, #24]	(2eafa4 <_ZN14ScriptCommands11SystemDebugC2EP6Script+0x1c>)
  2eaf8c:	6142      	str	r2, [r0, #20]
  2eaf8e:	4a06      	ldr	r2, [pc, #24]	(2eafa8 <_ZN14ScriptCommands11SystemDebugC2EP6Script+0x20>)
  2eaf90:	447b      	add	r3, pc
  2eaf92:	6041      	str	r1, [r0, #4]
  2eaf94:	589a      	ldr	r2, [r3, r2]
  2eaf96:	1c13      	adds	r3, r2, #0
  2eaf98:	3308      	adds	r3, #8
  2eaf9a:	323c      	adds	r2, #60
  2eaf9c:	6003      	str	r3, [r0, #0]
  2eaf9e:	6082      	str	r2, [r0, #8]
  2eafa0:	4770      	bx	lr
  2eafa2:	46c0      	nop			(mov r8, r8)
  2eafa4:	00388bf4 	.word	0x00388bf4
  2eafa8:	00002aa8 	.word	0x00002aa8
