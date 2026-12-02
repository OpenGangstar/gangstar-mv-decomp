/* _ZN4Data16ActorMeleeFlinchD1Ev
 * Data::ActorMeleeFlinch::~ActorMeleeFlinch()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66228
 * Address: 0x002ee465  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorMeleeFlinch
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66228
 * Status: analysis listing
 */

002ee464 <_ZN4Data16ActorMeleeFlinchD1Ev>:
  2ee464:	b510      	push	{r4, lr}
  2ee466:	4b07      	ldr	r3, [pc, #28]	(2ee484 <_ZN4Data16ActorMeleeFlinchD1Ev+0x20>)
  2ee468:	4a07      	ldr	r2, [pc, #28]	(2ee488 <_ZN4Data16ActorMeleeFlinchD1Ev+0x24>)
  2ee46a:	1c04      	adds	r4, r0, #0
  2ee46c:	447b      	add	r3, pc
  2ee46e:	589a      	ldr	r2, [r3, r2]
  2ee470:	3208      	adds	r2, #8
  2ee472:	6002      	str	r2, [r0, #0]
  2ee474:	68c0      	ldr	r0, [r0, #12]
  2ee476:	2800      	cmp	r0, #0
  2ee478:	d001      	beq.n	2ee47e <_ZN4Data16ActorMeleeFlinchD1Ev+0x1a>
  2ee47a:	f792 ffcd 	bl	281418 <_ZdaPv>
  2ee47e:	1c20      	adds	r0, r4, #0
  2ee480:	bd10      	pop	{r4, pc}
  2ee482:	46c0      	nop			(mov r8, r8)
  2ee484:	00385718 	.word	0x00385718
  2ee488:	00000884 	.word	0x00000884
