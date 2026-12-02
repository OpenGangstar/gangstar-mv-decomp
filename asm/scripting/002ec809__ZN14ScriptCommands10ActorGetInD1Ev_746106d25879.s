/* _ZN14ScriptCommands10ActorGetInD1Ev
 * ScriptCommands::ActorGetIn::~ActorGetIn()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63223
 * Address: 0x002ec809  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63223
 * Status: analysis listing
 */

002ec808 <_ZN14ScriptCommands10ActorGetInD1Ev>:
  2ec808:	b510      	push	{r4, lr}
  2ec80a:	4b07      	ldr	r3, [pc, #28]	(2ec828 <_ZN14ScriptCommands10ActorGetInD1Ev+0x20>)
  2ec80c:	4a07      	ldr	r2, [pc, #28]	(2ec82c <_ZN14ScriptCommands10ActorGetInD1Ev+0x24>)
  2ec80e:	1c04      	adds	r4, r0, #0
  2ec810:	447b      	add	r3, pc
  2ec812:	589a      	ldr	r2, [r3, r2]
  2ec814:	1c13      	adds	r3, r2, #0
  2ec816:	3308      	adds	r3, #8
  2ec818:	323c      	adds	r2, #60
  2ec81a:	6003      	str	r3, [r0, #0]
  2ec81c:	6082      	str	r2, [r0, #8]
  2ec81e:	3008      	adds	r0, #8
  2ec820:	f7ff ffd0 	bl	2ec7c4 <_ZN4Data10ActorGetInD2Ev>
  2ec824:	1c20      	adds	r0, r4, #0
  2ec826:	bd10      	pop	{r4, pc}
  2ec828:	00387374 	.word	0x00387374
  2ec82c:	00002580 	.word	0x00002580
