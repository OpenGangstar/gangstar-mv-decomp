/* _ZN7MissionC2Ev
 * Mission::Mission()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63938
 * Address: 0x002e58c9  Size: 0x80
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:Mission
 * Source file candidate: Mission.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63938
 * Status: analysis listing
 */

002e58c8 <_ZN7MissionC2Ev>:
  2e58c8:	b570      	push	{r4, r5, r6, lr}
  2e58ca:	4b1d      	ldr	r3, [pc, #116]	(2e5940 <_ZN7MissionC2Ev+0x78>)
  2e58cc:	4a1d      	ldr	r2, [pc, #116]	(2e5944 <_ZN7MissionC2Ev+0x7c>)
  2e58ce:	2601      	movs	r6, #1
  2e58d0:	447b      	add	r3, pc
  2e58d2:	589a      	ldr	r2, [r3, r2]
  2e58d4:	2301      	movs	r3, #1
  2e58d6:	2500      	movs	r5, #0
  2e58d8:	4276      	negs	r6, r6
  2e58da:	3208      	adds	r2, #8
  2e58dc:	6103      	str	r3, [r0, #16]
  2e58de:	2320      	movs	r3, #32
  2e58e0:	1c04      	adds	r4, r0, #0
  2e58e2:	54c5      	strb	r5, [r0, r3]
  2e58e4:	6046      	str	r6, [r0, #4]
  2e58e6:	6086      	str	r6, [r0, #8]
  2e58e8:	60c5      	str	r5, [r0, #12]
  2e58ea:	6146      	str	r6, [r0, #20]
  2e58ec:	6186      	str	r6, [r0, #24]
  2e58ee:	61c5      	str	r5, [r0, #28]
  2e58f0:	6002      	str	r2, [r0, #0]
  2e58f2:	3024      	adds	r0, #36
  2e58f4:	f07d fba4 	bl	363040 <_ZN10AnimObjectC1Ev>
  2e58f8:	2380      	movs	r3, #128
  2e58fa:	50e5      	str	r5, [r4, r3]
  2e58fc:	2384      	movs	r3, #132
  2e58fe:	54e5      	strb	r5, [r4, r3]
  2e5900:	2385      	movs	r3, #133
  2e5902:	54e5      	strb	r5, [r4, r3]
  2e5904:	1c23      	adds	r3, r4, #0
  2e5906:	3390      	adds	r3, #144
  2e5908:	601d      	str	r5, [r3, #0]
  2e590a:	3304      	adds	r3, #4
  2e590c:	601d      	str	r5, [r3, #0]
  2e590e:	3304      	adds	r3, #4
  2e5910:	601d      	str	r5, [r3, #0]
  2e5912:	3304      	adds	r3, #4
  2e5914:	601d      	str	r5, [r3, #0]
  2e5916:	3304      	adds	r3, #4
  2e5918:	601d      	str	r5, [r3, #0]
  2e591a:	3304      	adds	r3, #4
  2e591c:	601d      	str	r5, [r3, #0]
  2e591e:	3304      	adds	r3, #4
  2e5920:	601d      	str	r5, [r3, #0]
  2e5922:	3304      	adds	r3, #4
  2e5924:	6525      	str	r5, [r4, #80]
  2e5926:	67a5      	str	r5, [r4, #120]
  2e5928:	67e6      	str	r6, [r4, #124]
  2e592a:	65a5      	str	r5, [r4, #88]
  2e592c:	65e5      	str	r5, [r4, #92]
  2e592e:	6625      	str	r5, [r4, #96]
  2e5930:	6665      	str	r5, [r4, #100]
  2e5932:	66a5      	str	r5, [r4, #104]
  2e5934:	66e5      	str	r5, [r4, #108]
  2e5936:	6725      	str	r5, [r4, #112]
  2e5938:	6765      	str	r5, [r4, #116]
  2e593a:	601d      	str	r5, [r3, #0]
  2e593c:	1c20      	adds	r0, r4, #0
  2e593e:	bd70      	pop	{r4, r5, r6, pc}
  2e5940:	0038e2b4 	.word	0x0038e2b4
  2e5944:	00002308 	.word	0x00002308
