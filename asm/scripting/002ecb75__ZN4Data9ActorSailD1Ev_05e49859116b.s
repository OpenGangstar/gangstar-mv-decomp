/* _ZN4Data9ActorSailD1Ev
 * Data::ActorSail::~ActorSail()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48198
 * Address: 0x002ecb75  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorSail
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48198
 * Status: analysis listing
 */

002ecb74 <_ZN4Data9ActorSailD1Ev>:
  2ecb74:	b510      	push	{r4, lr}
  2ecb76:	4b07      	ldr	r3, [pc, #28]	(2ecb94 <_ZN4Data9ActorSailD1Ev+0x20>)
  2ecb78:	4a07      	ldr	r2, [pc, #28]	(2ecb98 <_ZN4Data9ActorSailD1Ev+0x24>)
  2ecb7a:	1c04      	adds	r4, r0, #0
  2ecb7c:	447b      	add	r3, pc
  2ecb7e:	589a      	ldr	r2, [r3, r2]
  2ecb80:	3208      	adds	r2, #8
  2ecb82:	6002      	str	r2, [r0, #0]
  2ecb84:	68c0      	ldr	r0, [r0, #12]
  2ecb86:	2800      	cmp	r0, #0
  2ecb88:	d001      	beq.n	2ecb8e <_ZN4Data9ActorSailD1Ev+0x1a>
  2ecb8a:	f794 fc45 	bl	281418 <_ZdaPv>
  2ecb8e:	1c20      	adds	r0, r4, #0
  2ecb90:	bd10      	pop	{r4, pc}
  2ecb92:	46c0      	nop			(mov r8, r8)
  2ecb94:	00387008 	.word	0x00387008
  2ecb98:	00001fdc 	.word	0x00001fdc
