/* _ZN4Data10ActorRunToD2Ev
 * Data::ActorRunTo::~ActorRunTo()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61092
 * Address: 0x002ed45d  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorRunTo
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61092
 * Status: analysis listing
 */

002ed45c <_ZN4Data10ActorRunToD2Ev>:
  2ed45c:	b510      	push	{r4, lr}
  2ed45e:	4b09      	ldr	r3, [pc, #36]	(2ed484 <_ZN4Data10ActorRunToD2Ev+0x28>)
  2ed460:	4a09      	ldr	r2, [pc, #36]	(2ed488 <_ZN4Data10ActorRunToD2Ev+0x2c>)
  2ed462:	1c04      	adds	r4, r0, #0
  2ed464:	447b      	add	r3, pc
  2ed466:	589a      	ldr	r2, [r3, r2]
  2ed468:	3208      	adds	r2, #8
  2ed46a:	6002      	str	r2, [r0, #0]
  2ed46c:	68c0      	ldr	r0, [r0, #12]
  2ed46e:	2800      	cmp	r0, #0
  2ed470:	d001      	beq.n	2ed476 <_ZN4Data10ActorRunToD2Ev+0x1a>
  2ed472:	f793 ffd1 	bl	281418 <_ZdaPv>
  2ed476:	6960      	ldr	r0, [r4, #20]
  2ed478:	2800      	cmp	r0, #0
  2ed47a:	d001      	beq.n	2ed480 <_ZN4Data10ActorRunToD2Ev+0x24>
  2ed47c:	f793 ffcc 	bl	281418 <_ZdaPv>
  2ed480:	1c20      	adds	r0, r4, #0
  2ed482:	bd10      	pop	{r4, pc}
  2ed484:	00386720 	.word	0x00386720
  2ed488:	0000292c 	.word	0x0000292c
