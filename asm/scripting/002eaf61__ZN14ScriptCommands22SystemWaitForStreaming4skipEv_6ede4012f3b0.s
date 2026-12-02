/* _ZN14ScriptCommands22SystemWaitForStreaming4skipEv
 * ScriptCommands::SystemWaitForStreaming::skip()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61578
 * Address: 0x002eaf61  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61578
 * Status: analysis listing
 */

002eaf60 <_ZN14ScriptCommands22SystemWaitForStreaming4skipEv>:
  2eaf60:	4b06      	ldr	r3, [pc, #24]	(2eaf7c <_ZN14ScriptCommands22SystemWaitForStreaming4skipEv+0x1c>)
  2eaf62:	4a07      	ldr	r2, [pc, #28]	(2eaf80 <_ZN14ScriptCommands22SystemWaitForStreaming4skipEv+0x20>)
  2eaf64:	447b      	add	r3, pc
  2eaf66:	589a      	ldr	r2, [r3, r2]
  2eaf68:	6811      	ldr	r1, [r2, #0]
  2eaf6a:	2900      	cmp	r1, #0
  2eaf6c:	d004      	beq.n	2eaf78 <_ZN14ScriptCommands22SystemWaitForStreaming4skipEv+0x18>
  2eaf6e:	4805      	ldr	r0, [pc, #20]	(2eaf84 <_ZN14ScriptCommands22SystemWaitForStreaming4skipEv+0x24>)
  2eaf70:	581b      	ldr	r3, [r3, r0]
  2eaf72:	6019      	str	r1, [r3, #0]
  2eaf74:	2300      	movs	r3, #0
  2eaf76:	6013      	str	r3, [r2, #0]
  2eaf78:	4770      	bx	lr
  2eaf7a:	46c0      	nop			(mov r8, r8)
  2eaf7c:	00388c20 	.word	0x00388c20
  2eaf80:	00001944 	.word	0x00001944
  2eaf84:	0000366c 	.word	0x0000366c
