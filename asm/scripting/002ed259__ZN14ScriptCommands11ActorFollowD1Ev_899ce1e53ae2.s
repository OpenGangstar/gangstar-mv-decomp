/* _ZN14ScriptCommands11ActorFollowD1Ev
 * ScriptCommands::ActorFollow::~ActorFollow()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61260
 * Address: 0x002ed259  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61260
 * Status: analysis listing
 */

002ed258 <_ZN14ScriptCommands11ActorFollowD1Ev>:
  2ed258:	b510      	push	{r4, lr}
  2ed25a:	4b07      	ldr	r3, [pc, #28]	(2ed278 <_ZN14ScriptCommands11ActorFollowD1Ev+0x20>)
  2ed25c:	4a07      	ldr	r2, [pc, #28]	(2ed27c <_ZN14ScriptCommands11ActorFollowD1Ev+0x24>)
  2ed25e:	1c04      	adds	r4, r0, #0
  2ed260:	447b      	add	r3, pc
  2ed262:	589a      	ldr	r2, [r3, r2]
  2ed264:	1c13      	adds	r3, r2, #0
  2ed266:	3308      	adds	r3, #8
  2ed268:	323c      	adds	r2, #60
  2ed26a:	6003      	str	r3, [r0, #0]
  2ed26c:	6082      	str	r2, [r0, #8]
  2ed26e:	3008      	adds	r0, #8
  2ed270:	f7ff ffd0 	bl	2ed214 <_ZN4Data11ActorFollowD2Ev>
  2ed274:	1c20      	adds	r0, r4, #0
  2ed276:	bd10      	pop	{r4, pc}
  2ed278:	00386924 	.word	0x00386924
  2ed27c:	00000e00 	.word	0x00000e00
