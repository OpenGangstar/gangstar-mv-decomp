/* _ZN14ScriptCommands15ActorWaitGetOutC1EP6Script
 * ScriptCommands::ActorWaitGetOut::ActorWaitGetOut(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60131
 * Address: 0x002e966d  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60131
 * Status: analysis listing
 */

002e966c <_ZN14ScriptCommands15ActorWaitGetOutC1EP6Script>:
  2e966c:	2200      	movs	r2, #0
  2e966e:	4b06      	ldr	r3, [pc, #24]	(2e9688 <_ZN14ScriptCommands15ActorWaitGetOutC1EP6Script+0x1c>)
  2e9670:	6142      	str	r2, [r0, #20]
  2e9672:	4a06      	ldr	r2, [pc, #24]	(2e968c <_ZN14ScriptCommands15ActorWaitGetOutC1EP6Script+0x20>)
  2e9674:	447b      	add	r3, pc
  2e9676:	6041      	str	r1, [r0, #4]
  2e9678:	589a      	ldr	r2, [r3, r2]
  2e967a:	1c13      	adds	r3, r2, #0
  2e967c:	3308      	adds	r3, #8
  2e967e:	323c      	adds	r2, #60
  2e9680:	6003      	str	r3, [r0, #0]
  2e9682:	6082      	str	r2, [r0, #8]
  2e9684:	4770      	bx	lr
  2e9686:	46c0      	nop			(mov r8, r8)
  2e9688:	0038a510 	.word	0x0038a510
  2e968c:	00001044 	.word	0x00001044
