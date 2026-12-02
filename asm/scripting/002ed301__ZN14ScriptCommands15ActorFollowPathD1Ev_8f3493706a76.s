/* _ZN14ScriptCommands15ActorFollowPathD1Ev
 * ScriptCommands::ActorFollowPath::~ActorFollowPath()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53050
 * Address: 0x002ed301  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53050
 * Status: analysis listing
 */

002ed300 <_ZN14ScriptCommands15ActorFollowPathD1Ev>:
  2ed300:	b510      	push	{r4, lr}
  2ed302:	4b09      	ldr	r3, [pc, #36]	(2ed328 <_ZN14ScriptCommands15ActorFollowPathD1Ev+0x28>)
  2ed304:	4a09      	ldr	r2, [pc, #36]	(2ed32c <_ZN14ScriptCommands15ActorFollowPathD1Ev+0x2c>)
  2ed306:	1c04      	adds	r4, r0, #0
  2ed308:	447b      	add	r3, pc
  2ed30a:	589a      	ldr	r2, [r3, r2]
  2ed30c:	3208      	adds	r2, #8
  2ed30e:	6002      	str	r2, [r0, #0]
  2ed310:	4a07      	ldr	r2, [pc, #28]	(2ed330 <_ZN14ScriptCommands15ActorFollowPathD1Ev+0x30>)
  2ed312:	589a      	ldr	r2, [r3, r2]
  2ed314:	3208      	adds	r2, #8
  2ed316:	6082      	str	r2, [r0, #8]
  2ed318:	6940      	ldr	r0, [r0, #20]
  2ed31a:	2800      	cmp	r0, #0
  2ed31c:	d001      	beq.n	2ed322 <_ZN14ScriptCommands15ActorFollowPathD1Ev+0x22>
  2ed31e:	f794 f87b 	bl	281418 <_ZdaPv>
  2ed322:	1c20      	adds	r0, r4, #0
  2ed324:	bd10      	pop	{r4, pc}
  2ed326:	46c0      	nop			(mov r8, r8)
  2ed328:	0038687c 	.word	0x0038687c
  2ed32c:	00002734 	.word	0x00002734
  2ed330:	000024d0 	.word	0x000024d0
