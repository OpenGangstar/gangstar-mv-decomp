/* _ZN13ScriptCommandIN4Data9RaceStartEED1Ev
 * ScriptCommand<Data::RaceStart>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56216
 * Address: 0x002f1711  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56216
 * Status: analysis listing
 */

002f1710 <_ZN13ScriptCommandIN4Data9RaceStartEED1Ev>:
  2f1710:	b510      	push	{r4, lr}
  2f1712:	4b09      	ldr	r3, [pc, #36]	(2f1738 <_ZN13ScriptCommandIN4Data9RaceStartEED1Ev+0x28>)
  2f1714:	4a09      	ldr	r2, [pc, #36]	(2f173c <_ZN13ScriptCommandIN4Data9RaceStartEED1Ev+0x2c>)
  2f1716:	1c04      	adds	r4, r0, #0
  2f1718:	447b      	add	r3, pc
  2f171a:	589a      	ldr	r2, [r3, r2]
  2f171c:	3208      	adds	r2, #8
  2f171e:	6002      	str	r2, [r0, #0]
  2f1720:	4a07      	ldr	r2, [pc, #28]	(2f1740 <_ZN13ScriptCommandIN4Data9RaceStartEED1Ev+0x30>)
  2f1722:	589a      	ldr	r2, [r3, r2]
  2f1724:	3208      	adds	r2, #8
  2f1726:	6082      	str	r2, [r0, #8]
  2f1728:	6940      	ldr	r0, [r0, #20]
  2f172a:	2800      	cmp	r0, #0
  2f172c:	d001      	beq.n	2f1732 <_ZN13ScriptCommandIN4Data9RaceStartEED1Ev+0x22>
  2f172e:	f78f fe73 	bl	281418 <_ZdaPv>
  2f1732:	1c20      	adds	r0, r4, #0
  2f1734:	bd10      	pop	{r4, pc}
  2f1736:	46c0      	nop			(mov r8, r8)
  2f1738:	0038246c 	.word	0x0038246c
  2f173c:	000032f0 	.word	0x000032f0
  2f1740:	000013c8 	.word	0x000013c8
