/* _ZN4Data15ActorWaitAndSetD1Ev
 * Data::ActorWaitAndSet::~ActorWaitAndSet()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53337
 * Address: 0x002edc5d  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorWaitAndSet
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53337
 * Status: analysis listing
 */

002edc5c <_ZN4Data15ActorWaitAndSetD1Ev>:
  2edc5c:	b510      	push	{r4, lr}
  2edc5e:	4b07      	ldr	r3, [pc, #28]	(2edc7c <_ZN4Data15ActorWaitAndSetD1Ev+0x20>)
  2edc60:	4a07      	ldr	r2, [pc, #28]	(2edc80 <_ZN4Data15ActorWaitAndSetD1Ev+0x24>)
  2edc62:	1c04      	adds	r4, r0, #0
  2edc64:	447b      	add	r3, pc
  2edc66:	589a      	ldr	r2, [r3, r2]
  2edc68:	3208      	adds	r2, #8
  2edc6a:	6002      	str	r2, [r0, #0]
  2edc6c:	6900      	ldr	r0, [r0, #16]
  2edc6e:	2800      	cmp	r0, #0
  2edc70:	d001      	beq.n	2edc76 <_ZN4Data15ActorWaitAndSetD1Ev+0x1a>
  2edc72:	f793 fbd1 	bl	281418 <_ZdaPv>
  2edc76:	1c20      	adds	r0, r4, #0
  2edc78:	bd10      	pop	{r4, pc}
  2edc7a:	46c0      	nop			(mov r8, r8)
  2edc7c:	00385f20 	.word	0x00385f20
  2edc80:	00000ed0 	.word	0x00000ed0
