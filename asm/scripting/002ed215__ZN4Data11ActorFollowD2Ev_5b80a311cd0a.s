/* _ZN4Data11ActorFollowD2Ev
 * Data::ActorFollow::~ActorFollow()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71731
 * Address: 0x002ed215  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorFollow
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71731
 * Status: analysis listing
 */

002ed214 <_ZN4Data11ActorFollowD2Ev>:
  2ed214:	b510      	push	{r4, lr}
  2ed216:	4b09      	ldr	r3, [pc, #36]	(2ed23c <_ZN4Data11ActorFollowD2Ev+0x28>)
  2ed218:	4a09      	ldr	r2, [pc, #36]	(2ed240 <_ZN4Data11ActorFollowD2Ev+0x2c>)
  2ed21a:	1c04      	adds	r4, r0, #0
  2ed21c:	447b      	add	r3, pc
  2ed21e:	589a      	ldr	r2, [r3, r2]
  2ed220:	3208      	adds	r2, #8
  2ed222:	6002      	str	r2, [r0, #0]
  2ed224:	68c0      	ldr	r0, [r0, #12]
  2ed226:	2800      	cmp	r0, #0
  2ed228:	d001      	beq.n	2ed22e <_ZN4Data11ActorFollowD2Ev+0x1a>
  2ed22a:	f794 f8f5 	bl	281418 <_ZdaPv>
  2ed22e:	6960      	ldr	r0, [r4, #20]
  2ed230:	2800      	cmp	r0, #0
  2ed232:	d001      	beq.n	2ed238 <_ZN4Data11ActorFollowD2Ev+0x24>
  2ed234:	f794 f8f0 	bl	281418 <_ZdaPv>
  2ed238:	1c20      	adds	r0, r4, #0
  2ed23a:	bd10      	pop	{r4, pc}
  2ed23c:	00386968 	.word	0x00386968
  2ed240:	000011dc 	.word	0x000011dc
