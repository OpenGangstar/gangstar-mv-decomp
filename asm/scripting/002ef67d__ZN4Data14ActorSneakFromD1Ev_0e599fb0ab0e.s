/* _ZN4Data14ActorSneakFromD1Ev
 * Data::ActorSneakFrom::~ActorSneakFrom()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55063
 * Address: 0x002ef67d  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorSneakFrom
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55063
 * Status: analysis listing
 */

002ef67c <_ZN4Data14ActorSneakFromD1Ev>:
  2ef67c:	b510      	push	{r4, lr}
  2ef67e:	4b07      	ldr	r3, [pc, #28]	(2ef69c <_ZN4Data14ActorSneakFromD1Ev+0x20>)
  2ef680:	4a07      	ldr	r2, [pc, #28]	(2ef6a0 <_ZN4Data14ActorSneakFromD1Ev+0x24>)
  2ef682:	1c04      	adds	r4, r0, #0
  2ef684:	447b      	add	r3, pc
  2ef686:	589a      	ldr	r2, [r3, r2]
  2ef688:	3208      	adds	r2, #8
  2ef68a:	6002      	str	r2, [r0, #0]
  2ef68c:	6900      	ldr	r0, [r0, #16]
  2ef68e:	2800      	cmp	r0, #0
  2ef690:	d001      	beq.n	2ef696 <_ZN4Data14ActorSneakFromD1Ev+0x1a>
  2ef692:	f791 fec1 	bl	281418 <_ZdaPv>
  2ef696:	1c20      	adds	r0, r4, #0
  2ef698:	bd10      	pop	{r4, pc}
  2ef69a:	46c0      	nop			(mov r8, r8)
  2ef69c:	00384500 	.word	0x00384500
  2ef6a0:	00002130 	.word	0x00002130
