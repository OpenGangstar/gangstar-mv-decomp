/* _ZN9Character15getNextWaypointERN6glitch4core8vector3dIfEE
 * Character::getNextWaypoint(glitch::core::vector3d<float>&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46208
 * Address: 0x00312261  Size: 0x64
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46208
 * Status: analysis listing
 */

00312260 <_ZN9Character15getNextWaypointERN6glitch4core8vector3dIfEE>:
  312260:	b510      	push	{r4, lr}
  312262:	23bc      	movs	r3, #188
  312264:	00db      	lsls	r3, r3, #3
  312266:	58c3      	ldr	r3, [r0, r3]
  312268:	1c0a      	adds	r2, r1, #0
  31226a:	2b00      	cmp	r3, #0
  31226c:	d01e      	beq.n	3122ac <_ZN9Character15getNextWaypointERN6glitch4core8vector3dIfEE+0x4c>
  31226e:	4912      	ldr	r1, [pc, #72]	(3122b8 <_ZN9Character15getNextWaypointERN6glitch4core8vector3dIfEE+0x58>)
  312270:	5c41      	ldrb	r1, [r0, r1]
  312272:	2900      	cmp	r1, #0
  312274:	d00f      	beq.n	312296 <_ZN9Character15getNextWaypointERN6glitch4core8vector3dIfEE+0x36>
  312276:	4911      	ldr	r1, [pc, #68]	(3122bc <_ZN9Character15getNextWaypointERN6glitch4core8vector3dIfEE+0x5c>)
  312278:	6edc      	ldr	r4, [r3, #108]
  31227a:	5841      	ldr	r1, [r0, r1]
  31227c:	6e98      	ldr	r0, [r3, #104]
  31227e:	3101      	adds	r1, #1
  312280:	1a20      	subs	r0, r4, r0
  312282:	4c0f      	ldr	r4, [pc, #60]	(3122c0 <_ZN9Character15getNextWaypointERN6glitch4core8vector3dIfEE+0x60>)
  312284:	1080      	asrs	r0, r0, #2
  312286:	4360      	muls	r0, r4
  312288:	4281      	cmp	r1, r0
  31228a:	db11      	blt.n	3122b0 <_ZN9Character15getNextWaypointERN6glitch4core8vector3dIfEE+0x50>
  31228c:	1c18      	adds	r0, r3, #0
  31228e:	2100      	movs	r1, #0
  312290:	f014 fd82 	bl	326d98 <_ZNK4Path11getWaypointEiRN6glitch4core8vector3dIfEE>
  312294:	bd10      	pop	{r4, pc}
  312296:	4909      	ldr	r1, [pc, #36]	(3122bc <_ZN9Character15getNextWaypointERN6glitch4core8vector3dIfEE+0x5c>)
  312298:	6edc      	ldr	r4, [r3, #108]
  31229a:	5841      	ldr	r1, [r0, r1]
  31229c:	6e98      	ldr	r0, [r3, #104]
  31229e:	3101      	adds	r1, #1
  3122a0:	1a20      	subs	r0, r4, r0
  3122a2:	4c07      	ldr	r4, [pc, #28]	(3122c0 <_ZN9Character15getNextWaypointERN6glitch4core8vector3dIfEE+0x60>)
  3122a4:	1080      	asrs	r0, r0, #2
  3122a6:	4360      	muls	r0, r4
  3122a8:	4281      	cmp	r1, r0
  3122aa:	db01      	blt.n	3122b0 <_ZN9Character15getNextWaypointERN6glitch4core8vector3dIfEE+0x50>
  3122ac:	2000      	movs	r0, #0
  3122ae:	e7f1      	b.n	312294 <_ZN9Character15getNextWaypointERN6glitch4core8vector3dIfEE+0x34>
  3122b0:	1c18      	adds	r0, r3, #0
  3122b2:	f014 fd71 	bl	326d98 <_ZNK4Path11getWaypointEiRN6glitch4core8vector3dIfEE>
  3122b6:	e7ed      	b.n	312294 <_ZN9Character15getNextWaypointERN6glitch4core8vector3dIfEE+0x34>
  3122b8:	000005e4 	.word	0x000005e4
  3122bc:	000005ec 	.word	0x000005ec
  3122c0:	aaaaaaab 	.word	0xaaaaaaab
