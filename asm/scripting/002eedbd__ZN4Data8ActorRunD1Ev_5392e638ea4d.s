/* _ZN4Data8ActorRunD1Ev
 * Data::ActorRun::~ActorRun()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65641
 * Address: 0x002eedbd  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorRun
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65641
 * Status: analysis listing
 */

002eedbc <_ZN4Data8ActorRunD1Ev>:
  2eedbc:	b510      	push	{r4, lr}
  2eedbe:	4b07      	ldr	r3, [pc, #28]	(2eeddc <_ZN4Data8ActorRunD1Ev+0x20>)
  2eedc0:	4a07      	ldr	r2, [pc, #28]	(2eede0 <_ZN4Data8ActorRunD1Ev+0x24>)
  2eedc2:	1c04      	adds	r4, r0, #0
  2eedc4:	447b      	add	r3, pc
  2eedc6:	589a      	ldr	r2, [r3, r2]
  2eedc8:	3208      	adds	r2, #8
  2eedca:	6002      	str	r2, [r0, #0]
  2eedcc:	6900      	ldr	r0, [r0, #16]
  2eedce:	2800      	cmp	r0, #0
  2eedd0:	d001      	beq.n	2eedd6 <_ZN4Data8ActorRunD1Ev+0x1a>
  2eedd2:	f792 fb21 	bl	281418 <_ZdaPv>
  2eedd6:	1c20      	adds	r0, r4, #0
  2eedd8:	bd10      	pop	{r4, pc}
  2eedda:	46c0      	nop			(mov r8, r8)
  2eeddc:	00384dc0 	.word	0x00384dc0
  2eede0:	00000ef8 	.word	0x00000ef8
