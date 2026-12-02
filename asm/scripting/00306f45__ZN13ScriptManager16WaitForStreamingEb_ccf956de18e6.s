/* _ZN13ScriptManager16WaitForStreamingEb
 * ScriptManager::WaitForStreaming(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47247
 * Address: 0x00306f45  Size: 0xe
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47247
 * Status: analysis listing
 */

00306f44 <_ZN13ScriptManager16WaitForStreamingEb>:
  306f44:	b510      	push	{r4, lr}
  306f46:	23ee      	movs	r3, #238
  306f48:	009b      	lsls	r3, r3, #2
  306f4a:	54c1      	strb	r1, [r0, r3]
  306f4c:	f787 feb6 	bl	28ecbc <_ZN9GS3DStuff13streamingInitEv>
  306f50:	bd10      	pop	{r4, pc}
