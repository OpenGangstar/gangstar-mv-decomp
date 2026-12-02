/* _ZN4Data13ActorSetAnim2D1Ev
 * Data::ActorSetAnim2::~ActorSetAnim2()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56542
 * Address: 0x002ed67d  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorSetAnim2
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56542
 * Status: analysis listing
 */

002ed67c <_ZN4Data13ActorSetAnim2D1Ev>:
  2ed67c:	b510      	push	{r4, lr}
  2ed67e:	4b07      	ldr	r3, [pc, #28]	(2ed69c <_ZN4Data13ActorSetAnim2D1Ev+0x20>)
  2ed680:	4a07      	ldr	r2, [pc, #28]	(2ed6a0 <_ZN4Data13ActorSetAnim2D1Ev+0x24>)
  2ed682:	1c04      	adds	r4, r0, #0
  2ed684:	447b      	add	r3, pc
  2ed686:	589a      	ldr	r2, [r3, r2]
  2ed688:	3208      	adds	r2, #8
  2ed68a:	6002      	str	r2, [r0, #0]
  2ed68c:	6940      	ldr	r0, [r0, #20]
  2ed68e:	2800      	cmp	r0, #0
  2ed690:	d001      	beq.n	2ed696 <_ZN4Data13ActorSetAnim2D1Ev+0x1a>
  2ed692:	f793 fec1 	bl	281418 <_ZdaPv>
  2ed696:	1c20      	adds	r0, r4, #0
  2ed698:	bd10      	pop	{r4, pc}
  2ed69a:	46c0      	nop			(mov r8, r8)
  2ed69c:	00386500 	.word	0x00386500
  2ed6a0:	00002c40 	.word	0x00002c40
