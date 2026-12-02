/* _ZN18SideMissionManager4initEv
 * SideMissionManager::init()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59323
 * Address: 0x002e473d  Size: 0x80
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:SideMissionManager
 * Source file candidate: SideMissionManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59323
 * Status: analysis listing
 */

002e473c <_ZN18SideMissionManager4initEv>:
  2e473c:	b570      	push	{r4, r5, r6, lr}
  2e473e:	4c18      	ldr	r4, [pc, #96]	(2e47a0 <_ZN18SideMissionManager4initEv+0x64>)
  2e4740:	4d18      	ldr	r5, [pc, #96]	(2e47a4 <_ZN18SideMissionManager4initEv+0x68>)
  2e4742:	221b      	movs	r2, #27
  2e4744:	447c      	add	r4, pc
  2e4746:	1965      	adds	r5, r4, r5
  2e4748:	1c29      	adds	r1, r5, #0
  2e474a:	2301      	movs	r3, #1
  2e474c:	2038      	movs	r0, #56
  2e474e:	f79c fee7 	bl	281520 <_Z11CustomAllocjPKcii>
  2e4752:	1c06      	adds	r6, r0, #0
  2e4754:	f7fe fd92 	bl	2e327c <_ZN20AmbulanceSideMissionC1Ev>
  2e4758:	4b13      	ldr	r3, [pc, #76]	(2e47a8 <_ZN18SideMissionManager4initEv+0x6c>)
  2e475a:	1c29      	adds	r1, r5, #0
  2e475c:	221c      	movs	r2, #28
  2e475e:	58e3      	ldr	r3, [r4, r3]
  2e4760:	2030      	movs	r0, #48
  2e4762:	601e      	str	r6, [r3, #0]
  2e4764:	2301      	movs	r3, #1
  2e4766:	f79c fedb 	bl	281520 <_Z11CustomAllocjPKcii>
  2e476a:	1c06      	adds	r6, r0, #0
  2e476c:	f7fe ff28 	bl	2e35c0 <_ZN19DeliverySideMissionC1Ev>
  2e4770:	4b0e      	ldr	r3, [pc, #56]	(2e47ac <_ZN18SideMissionManager4initEv+0x70>)
  2e4772:	1c29      	adds	r1, r5, #0
  2e4774:	221d      	movs	r2, #29
  2e4776:	58e3      	ldr	r3, [r4, r3]
  2e4778:	202c      	movs	r0, #44
  2e477a:	601e      	str	r6, [r3, #0]
  2e477c:	2301      	movs	r3, #1
  2e477e:	f79c fecf 	bl	281520 <_Z11CustomAllocjPKcii>
  2e4782:	1c05      	adds	r5, r0, #0
  2e4784:	f000 fa42 	bl	2e4c0c <_ZN15TaxiSideMissionC1Ev>
  2e4788:	4b09      	ldr	r3, [pc, #36]	(2e47b0 <_ZN18SideMissionManager4initEv+0x74>)
  2e478a:	58e3      	ldr	r3, [r4, r3]
  2e478c:	601d      	str	r5, [r3, #0]
  2e478e:	4b09      	ldr	r3, [pc, #36]	(2e47b4 <_ZN18SideMissionManager4initEv+0x78>)
  2e4790:	58e2      	ldr	r2, [r4, r3]
  2e4792:	2300      	movs	r3, #0
  2e4794:	6013      	str	r3, [r2, #0]
  2e4796:	4a08      	ldr	r2, [pc, #32]	(2e47b8 <_ZN18SideMissionManager4initEv+0x7c>)
  2e4798:	58a2      	ldr	r2, [r4, r2]
  2e479a:	6013      	str	r3, [r2, #0]
  2e479c:	bd70      	pop	{r4, r5, r6, pc}
  2e479e:	46c0      	nop			(mov r8, r8)
  2e47a0:	0038f440 	.word	0x0038f440
  2e47a4:	fff47ef4 	.word	0xfff47ef4
  2e47a8:	00002ba0 	.word	0x00002ba0
  2e47ac:	000024a0 	.word	0x000024a0
  2e47b0:	00000644 	.word	0x00000644
  2e47b4:	00001bf4 	.word	0x00001bf4
  2e47b8:	00002410 	.word	0x00002410
