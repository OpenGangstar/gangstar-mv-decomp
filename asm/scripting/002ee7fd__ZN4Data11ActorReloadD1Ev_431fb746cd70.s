/* _ZN4Data11ActorReloadD1Ev
 * Data::ActorReload::~ActorReload()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62155
 * Address: 0x002ee7fd  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorReload
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62155
 * Status: analysis listing
 */

002ee7fc <_ZN4Data11ActorReloadD1Ev>:
  2ee7fc:	b510      	push	{r4, lr}
  2ee7fe:	4b07      	ldr	r3, [pc, #28]	(2ee81c <_ZN4Data11ActorReloadD1Ev+0x20>)
  2ee800:	4a07      	ldr	r2, [pc, #28]	(2ee820 <_ZN4Data11ActorReloadD1Ev+0x24>)
  2ee802:	1c04      	adds	r4, r0, #0
  2ee804:	447b      	add	r3, pc
  2ee806:	589a      	ldr	r2, [r3, r2]
  2ee808:	3208      	adds	r2, #8
  2ee80a:	6002      	str	r2, [r0, #0]
  2ee80c:	68c0      	ldr	r0, [r0, #12]
  2ee80e:	2800      	cmp	r0, #0
  2ee810:	d001      	beq.n	2ee816 <_ZN4Data11ActorReloadD1Ev+0x1a>
  2ee812:	f792 fe01 	bl	281418 <_ZdaPv>
  2ee816:	1c20      	adds	r0, r4, #0
  2ee818:	bd10      	pop	{r4, pc}
  2ee81a:	46c0      	nop			(mov r8, r8)
  2ee81c:	00385380 	.word	0x00385380
  2ee820:	00002780 	.word	0x00002780
