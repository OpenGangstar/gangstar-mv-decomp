/* _ZN4Data26ObjectSetRandomDestinationD1Ev
 * Data::ObjectSetRandomDestination::~ObjectSetRandomDestination()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54073
 * Address: 0x002f0655  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ObjectSetRandomDestination
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54073
 * Status: analysis listing
 */

002f0654 <_ZN4Data26ObjectSetRandomDestinationD1Ev>:
  2f0654:	b510      	push	{r4, lr}
  2f0656:	4b07      	ldr	r3, [pc, #28]	(2f0674 <_ZN4Data26ObjectSetRandomDestinationD1Ev+0x20>)
  2f0658:	4a07      	ldr	r2, [pc, #28]	(2f0678 <_ZN4Data26ObjectSetRandomDestinationD1Ev+0x24>)
  2f065a:	1c04      	adds	r4, r0, #0
  2f065c:	447b      	add	r3, pc
  2f065e:	589a      	ldr	r2, [r3, r2]
  2f0660:	3208      	adds	r2, #8
  2f0662:	6002      	str	r2, [r0, #0]
  2f0664:	68c0      	ldr	r0, [r0, #12]
  2f0666:	2800      	cmp	r0, #0
  2f0668:	d001      	beq.n	2f066e <_ZN4Data26ObjectSetRandomDestinationD1Ev+0x1a>
  2f066a:	f790 fed5 	bl	281418 <_ZdaPv>
  2f066e:	1c20      	adds	r0, r4, #0
  2f0670:	bd10      	pop	{r4, pc}
  2f0672:	46c0      	nop			(mov r8, r8)
  2f0674:	00383528 	.word	0x00383528
  2f0678:	00002970 	.word	0x00002970
