/* _ZN3RctIiED0Ev
 * Rct<int>::~Rct()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66948
 * Address: 0x002e572d  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:Rct; source-marker subsystem differs:missions
 * Source file candidate: Mission.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66948
 * Status: analysis listing
 */

002e572c <_ZN3RctIiED0Ev>:
  2e572c:	b510      	push	{r4, lr}
  2e572e:	4b05      	ldr	r3, [pc, #20]	(2e5744 <_ZN3RctIiED0Ev+0x18>)
  2e5730:	4a05      	ldr	r2, [pc, #20]	(2e5748 <_ZN3RctIiED0Ev+0x1c>)
  2e5732:	1c04      	adds	r4, r0, #0
  2e5734:	447b      	add	r3, pc
  2e5736:	589a      	ldr	r2, [r3, r2]
  2e5738:	3208      	adds	r2, #8
  2e573a:	6002      	str	r2, [r0, #0]
  2e573c:	f79b fe72 	bl	281424 <_ZdlPv>
  2e5740:	1c20      	adds	r0, r4, #0
  2e5742:	bd10      	pop	{r4, pc}
  2e5744:	0038e450 	.word	0x0038e450
  2e5748:	000019bc 	.word	0x000019bc
