/* _ZN4Data9ActorDownD1Ev
 * Data::ActorDown::~ActorDown()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62061
 * Address: 0x002edf5d  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorDown
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62061
 * Status: analysis listing
 */

002edf5c <_ZN4Data9ActorDownD1Ev>:
  2edf5c:	b510      	push	{r4, lr}
  2edf5e:	4b07      	ldr	r3, [pc, #28]	(2edf7c <_ZN4Data9ActorDownD1Ev+0x20>)
  2edf60:	4a07      	ldr	r2, [pc, #28]	(2edf80 <_ZN4Data9ActorDownD1Ev+0x24>)
  2edf62:	1c04      	adds	r4, r0, #0
  2edf64:	447b      	add	r3, pc
  2edf66:	589a      	ldr	r2, [r3, r2]
  2edf68:	3208      	adds	r2, #8
  2edf6a:	6002      	str	r2, [r0, #0]
  2edf6c:	68c0      	ldr	r0, [r0, #12]
  2edf6e:	2800      	cmp	r0, #0
  2edf70:	d001      	beq.n	2edf76 <_ZN4Data9ActorDownD1Ev+0x1a>
  2edf72:	f793 fa51 	bl	281418 <_ZdaPv>
  2edf76:	1c20      	adds	r0, r4, #0
  2edf78:	bd10      	pop	{r4, pc}
  2edf7a:	46c0      	nop			(mov r8, r8)
  2edf7c:	00385c20 	.word	0x00385c20
  2edf80:	000016d8 	.word	0x000016d8
