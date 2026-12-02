/* _ZN4Data12ActorStunnedD1Ev
 * Data::ActorStunned::~ActorStunned()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59110
 * Address: 0x002ee015  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorStunned
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59110
 * Status: analysis listing
 */

002ee014 <_ZN4Data12ActorStunnedD1Ev>:
  2ee014:	b510      	push	{r4, lr}
  2ee016:	4b07      	ldr	r3, [pc, #28]	(2ee034 <_ZN4Data12ActorStunnedD1Ev+0x20>)
  2ee018:	4a07      	ldr	r2, [pc, #28]	(2ee038 <_ZN4Data12ActorStunnedD1Ev+0x24>)
  2ee01a:	1c04      	adds	r4, r0, #0
  2ee01c:	447b      	add	r3, pc
  2ee01e:	589a      	ldr	r2, [r3, r2]
  2ee020:	3208      	adds	r2, #8
  2ee022:	6002      	str	r2, [r0, #0]
  2ee024:	68c0      	ldr	r0, [r0, #12]
  2ee026:	2800      	cmp	r0, #0
  2ee028:	d001      	beq.n	2ee02e <_ZN4Data12ActorStunnedD1Ev+0x1a>
  2ee02a:	f793 f9f5 	bl	281418 <_ZdaPv>
  2ee02e:	1c20      	adds	r0, r4, #0
  2ee030:	bd10      	pop	{r4, pc}
  2ee032:	46c0      	nop			(mov r8, r8)
  2ee034:	00385b68 	.word	0x00385b68
  2ee038:	00002a84 	.word	0x00002a84
