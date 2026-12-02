/* _ZN25MissionConditionSneakFromD2Ev
 * MissionConditionSneakFrom::~MissionConditionSneakFrom()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46313
 * Address: 0x002e670d  Size: 0x3c
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:MissionConditionSneakFrom
 * Source file candidate: MissionConditionSneakFrom.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46313
 * Status: analysis listing
 */

002e670c <_ZN25MissionConditionSneakFromD2Ev>:
  2e670c:	b570      	push	{r4, r5, r6, lr}
  2e670e:	4d0b      	ldr	r5, [pc, #44]	(2e673c <_ZN25MissionConditionSneakFromD2Ev+0x30>)
  2e6710:	4b0b      	ldr	r3, [pc, #44]	(2e6740 <_ZN25MissionConditionSneakFromD2Ev+0x34>)
  2e6712:	1c04      	adds	r4, r0, #0
  2e6714:	447d      	add	r5, pc
  2e6716:	58eb      	ldr	r3, [r5, r3]
  2e6718:	2201      	movs	r2, #1
  2e671a:	2100      	movs	r1, #0
  2e671c:	3308      	adds	r3, #8
  2e671e:	6003      	str	r3, [r0, #0]
  2e6720:	6840      	ldr	r0, [r0, #4]
  2e6722:	f7d0 f90b 	bl	2b693c <_ZN11CHudManager16displayOnMinimapEP11LevelObjectbb>
  2e6726:	2101      	movs	r1, #1
  2e6728:	6860      	ldr	r0, [r4, #4]
  2e672a:	4249      	negs	r1, r1
  2e672c:	f7bb fad0 	bl	2a1cd0 <_ZN11LevelObject13showHighlightEi>
  2e6730:	4b04      	ldr	r3, [pc, #16]	(2e6744 <_ZN25MissionConditionSneakFromD2Ev+0x38>)
  2e6732:	1c20      	adds	r0, r4, #0
  2e6734:	58eb      	ldr	r3, [r5, r3]
  2e6736:	3308      	adds	r3, #8
  2e6738:	6023      	str	r3, [r4, #0]
  2e673a:	bd70      	pop	{r4, r5, r6, pc}
  2e673c:	0038d470 	.word	0x0038d470
  2e6740:	00003210 	.word	0x00003210
  2e6744:	00001f1c 	.word	0x00001f1c
