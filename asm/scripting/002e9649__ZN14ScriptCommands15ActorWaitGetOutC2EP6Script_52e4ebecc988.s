/* _ZN14ScriptCommands15ActorWaitGetOutC2EP6Script
 * ScriptCommands::ActorWaitGetOut::ActorWaitGetOut(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70275
 * Address: 0x002e9649  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70275
 * Status: analysis listing
 */

002e9648 <_ZN14ScriptCommands15ActorWaitGetOutC2EP6Script>:
  2e9648:	2200      	movs	r2, #0
  2e964a:	4b06      	ldr	r3, [pc, #24]	(2e9664 <_ZN14ScriptCommands15ActorWaitGetOutC2EP6Script+0x1c>)
  2e964c:	6142      	str	r2, [r0, #20]
  2e964e:	4a06      	ldr	r2, [pc, #24]	(2e9668 <_ZN14ScriptCommands15ActorWaitGetOutC2EP6Script+0x20>)
  2e9650:	447b      	add	r3, pc
  2e9652:	6041      	str	r1, [r0, #4]
  2e9654:	589a      	ldr	r2, [r3, r2]
  2e9656:	1c13      	adds	r3, r2, #0
  2e9658:	3308      	adds	r3, #8
  2e965a:	323c      	adds	r2, #60
  2e965c:	6003      	str	r3, [r0, #0]
  2e965e:	6082      	str	r2, [r0, #8]
  2e9660:	4770      	bx	lr
  2e9662:	46c0      	nop			(mov r8, r8)
  2e9664:	0038a534 	.word	0x0038a534
  2e9668:	00001044 	.word	0x00001044
