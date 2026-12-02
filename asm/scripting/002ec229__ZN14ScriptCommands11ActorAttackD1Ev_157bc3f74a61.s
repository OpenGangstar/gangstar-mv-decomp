/* _ZN14ScriptCommands11ActorAttackD1Ev
 * ScriptCommands::ActorAttack::~ActorAttack()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55029
 * Address: 0x002ec229  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55029
 * Status: analysis listing
 */

002ec228 <_ZN14ScriptCommands11ActorAttackD1Ev>:
  2ec228:	b510      	push	{r4, lr}
  2ec22a:	4b07      	ldr	r3, [pc, #28]	(2ec248 <_ZN14ScriptCommands11ActorAttackD1Ev+0x20>)
  2ec22c:	4a07      	ldr	r2, [pc, #28]	(2ec24c <_ZN14ScriptCommands11ActorAttackD1Ev+0x24>)
  2ec22e:	1c04      	adds	r4, r0, #0
  2ec230:	447b      	add	r3, pc
  2ec232:	589a      	ldr	r2, [r3, r2]
  2ec234:	1c13      	adds	r3, r2, #0
  2ec236:	3308      	adds	r3, #8
  2ec238:	323c      	adds	r2, #60
  2ec23a:	6003      	str	r3, [r0, #0]
  2ec23c:	6082      	str	r2, [r0, #8]
  2ec23e:	3008      	adds	r0, #8
  2ec240:	f7ff ffd0 	bl	2ec1e4 <_ZN4Data11ActorAttackD2Ev>
  2ec244:	1c20      	adds	r0, r4, #0
  2ec246:	bd10      	pop	{r4, pc}
  2ec248:	00387954 	.word	0x00387954
  2ec24c:	00000af8 	.word	0x00000af8
