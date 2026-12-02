/* _ZN4Data17ActorStopShootingD1Ev
 * Data::ActorStopShooting::~ActorStopShooting()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64875
 * Address: 0x002ee68d  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorStopShooting
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64875
 * Status: analysis listing
 */

002ee68c <_ZN4Data17ActorStopShootingD1Ev>:
  2ee68c:	b510      	push	{r4, lr}
  2ee68e:	4b07      	ldr	r3, [pc, #28]	(2ee6ac <_ZN4Data17ActorStopShootingD1Ev+0x20>)
  2ee690:	4a07      	ldr	r2, [pc, #28]	(2ee6b0 <_ZN4Data17ActorStopShootingD1Ev+0x24>)
  2ee692:	1c04      	adds	r4, r0, #0
  2ee694:	447b      	add	r3, pc
  2ee696:	589a      	ldr	r2, [r3, r2]
  2ee698:	3208      	adds	r2, #8
  2ee69a:	6002      	str	r2, [r0, #0]
  2ee69c:	68c0      	ldr	r0, [r0, #12]
  2ee69e:	2800      	cmp	r0, #0
  2ee6a0:	d001      	beq.n	2ee6a6 <_ZN4Data17ActorStopShootingD1Ev+0x1a>
  2ee6a2:	f792 feb9 	bl	281418 <_ZdaPv>
  2ee6a6:	1c20      	adds	r0, r4, #0
  2ee6a8:	bd10      	pop	{r4, pc}
  2ee6aa:	46c0      	nop			(mov r8, r8)
  2ee6ac:	003854f0 	.word	0x003854f0
  2ee6b0:	000014a4 	.word	0x000014a4
