/* _ZN4Data20ActorSearchForWantedD1Ev
 * Data::ActorSearchForWanted::~ActorSearchForWanted()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59471
 * Address: 0x002ef155  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorSearchForWanted
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59471
 * Status: analysis listing
 */

002ef154 <_ZN4Data20ActorSearchForWantedD1Ev>:
  2ef154:	b510      	push	{r4, lr}
  2ef156:	4b07      	ldr	r3, [pc, #28]	(2ef174 <_ZN4Data20ActorSearchForWantedD1Ev+0x20>)
  2ef158:	4a07      	ldr	r2, [pc, #28]	(2ef178 <_ZN4Data20ActorSearchForWantedD1Ev+0x24>)
  2ef15a:	1c04      	adds	r4, r0, #0
  2ef15c:	447b      	add	r3, pc
  2ef15e:	589a      	ldr	r2, [r3, r2]
  2ef160:	3208      	adds	r2, #8
  2ef162:	6002      	str	r2, [r0, #0]
  2ef164:	68c0      	ldr	r0, [r0, #12]
  2ef166:	2800      	cmp	r0, #0
  2ef168:	d001      	beq.n	2ef16e <_ZN4Data20ActorSearchForWantedD1Ev+0x1a>
  2ef16a:	f792 f955 	bl	281418 <_ZdaPv>
  2ef16e:	1c20      	adds	r0, r4, #0
  2ef170:	bd10      	pop	{r4, pc}
  2ef172:	46c0      	nop			(mov r8, r8)
  2ef174:	00384a28 	.word	0x00384a28
  2ef178:	000010f4 	.word	0x000010f4
