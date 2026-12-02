/* _ZN4Data12ActorCopStopD1Ev
 * Data::ActorCopStop::~ActorCopStop()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64546
 * Address: 0x002ed1ed  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorCopStop
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64546
 * Status: analysis listing
 */

002ed1ec <_ZN4Data12ActorCopStopD1Ev>:
  2ed1ec:	b510      	push	{r4, lr}
  2ed1ee:	4b07      	ldr	r3, [pc, #28]	(2ed20c <_ZN4Data12ActorCopStopD1Ev+0x20>)
  2ed1f0:	4a07      	ldr	r2, [pc, #28]	(2ed210 <_ZN4Data12ActorCopStopD1Ev+0x24>)
  2ed1f2:	1c04      	adds	r4, r0, #0
  2ed1f4:	447b      	add	r3, pc
  2ed1f6:	589a      	ldr	r2, [r3, r2]
  2ed1f8:	3208      	adds	r2, #8
  2ed1fa:	6002      	str	r2, [r0, #0]
  2ed1fc:	68c0      	ldr	r0, [r0, #12]
  2ed1fe:	2800      	cmp	r0, #0
  2ed200:	d001      	beq.n	2ed206 <_ZN4Data12ActorCopStopD1Ev+0x1a>
  2ed202:	f794 f909 	bl	281418 <_ZdaPv>
  2ed206:	1c20      	adds	r0, r4, #0
  2ed208:	bd10      	pop	{r4, pc}
  2ed20a:	46c0      	nop			(mov r8, r8)
  2ed20c:	00386990 	.word	0x00386990
  2ed210:	00002ce0 	.word	0x00002ce0
