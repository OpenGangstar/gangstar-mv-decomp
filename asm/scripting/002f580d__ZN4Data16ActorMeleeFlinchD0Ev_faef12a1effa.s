/* _ZN4Data16ActorMeleeFlinchD0Ev
 * Data::ActorMeleeFlinch::~ActorMeleeFlinch()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64094
 * Address: 0x002f580d  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorMeleeFlinch
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64094
 * Status: analysis listing
 */

002f580c <_ZN4Data16ActorMeleeFlinchD0Ev>:
  2f580c:	b510      	push	{r4, lr}
  2f580e:	4b08      	ldr	r3, [pc, #32]	(2f5830 <_ZN4Data16ActorMeleeFlinchD0Ev+0x24>)
  2f5810:	4a08      	ldr	r2, [pc, #32]	(2f5834 <_ZN4Data16ActorMeleeFlinchD0Ev+0x28>)
  2f5812:	1c04      	adds	r4, r0, #0
  2f5814:	447b      	add	r3, pc
  2f5816:	589a      	ldr	r2, [r3, r2]
  2f5818:	3208      	adds	r2, #8
  2f581a:	6002      	str	r2, [r0, #0]
  2f581c:	68c0      	ldr	r0, [r0, #12]
  2f581e:	2800      	cmp	r0, #0
  2f5820:	d001      	beq.n	2f5826 <_ZN4Data16ActorMeleeFlinchD0Ev+0x1a>
  2f5822:	f78b fdf9 	bl	281418 <_ZdaPv>
  2f5826:	1c20      	adds	r0, r4, #0
  2f5828:	f78b fdfc 	bl	281424 <_ZdlPv>
  2f582c:	1c20      	adds	r0, r4, #0
  2f582e:	bd10      	pop	{r4, pc}
  2f5830:	0037e370 	.word	0x0037e370
  2f5834:	00000884 	.word	0x00000884
