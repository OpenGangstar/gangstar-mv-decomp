/* _ZN4Data17ActorCorrectCrashD1Ev
 * Data::ActorCorrectCrash::~ActorCorrectCrash()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71666
 * Address: 0x002ece55  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorCorrectCrash
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71666
 * Status: analysis listing
 */

002ece54 <_ZN4Data17ActorCorrectCrashD1Ev>:
  2ece54:	b510      	push	{r4, lr}
  2ece56:	4b07      	ldr	r3, [pc, #28]	(2ece74 <_ZN4Data17ActorCorrectCrashD1Ev+0x20>)
  2ece58:	4a07      	ldr	r2, [pc, #28]	(2ece78 <_ZN4Data17ActorCorrectCrashD1Ev+0x24>)
  2ece5a:	1c04      	adds	r4, r0, #0
  2ece5c:	447b      	add	r3, pc
  2ece5e:	589a      	ldr	r2, [r3, r2]
  2ece60:	3208      	adds	r2, #8
  2ece62:	6002      	str	r2, [r0, #0]
  2ece64:	68c0      	ldr	r0, [r0, #12]
  2ece66:	2800      	cmp	r0, #0
  2ece68:	d001      	beq.n	2ece6e <_ZN4Data17ActorCorrectCrashD1Ev+0x1a>
  2ece6a:	f794 fad5 	bl	281418 <_ZdaPv>
  2ece6e:	1c20      	adds	r0, r4, #0
  2ece70:	bd10      	pop	{r4, pc}
  2ece72:	46c0      	nop			(mov r8, r8)
  2ece74:	00386d28 	.word	0x00386d28
  2ece78:	00001770 	.word	0x00001770
