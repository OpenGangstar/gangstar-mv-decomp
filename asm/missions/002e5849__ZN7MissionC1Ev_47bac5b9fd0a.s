/* _ZN7MissionC1Ev
 * Mission::Mission()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67848
 * Address: 0x002e5849  Size: 0x80
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:Mission
 * Source file candidate: Mission.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67848
 * Status: analysis listing
 */

002e5848 <_ZN7MissionC1Ev>:
  2e5848:	b570      	push	{r4, r5, r6, lr}
  2e584a:	4b1d      	ldr	r3, [pc, #116]	(2e58c0 <_ZN7MissionC1Ev+0x78>)
  2e584c:	4a1d      	ldr	r2, [pc, #116]	(2e58c4 <_ZN7MissionC1Ev+0x7c>)
  2e584e:	2601      	movs	r6, #1
  2e5850:	447b      	add	r3, pc
  2e5852:	589a      	ldr	r2, [r3, r2]
  2e5854:	2301      	movs	r3, #1
  2e5856:	2500      	movs	r5, #0
  2e5858:	4276      	negs	r6, r6
  2e585a:	3208      	adds	r2, #8
  2e585c:	6103      	str	r3, [r0, #16]
  2e585e:	2320      	movs	r3, #32
  2e5860:	1c04      	adds	r4, r0, #0
  2e5862:	54c5      	strb	r5, [r0, r3]
  2e5864:	6046      	str	r6, [r0, #4]
  2e5866:	6086      	str	r6, [r0, #8]
  2e5868:	60c5      	str	r5, [r0, #12]
  2e586a:	6146      	str	r6, [r0, #20]
  2e586c:	6186      	str	r6, [r0, #24]
  2e586e:	61c5      	str	r5, [r0, #28]
  2e5870:	6002      	str	r2, [r0, #0]
  2e5872:	3024      	adds	r0, #36
  2e5874:	f07d fbe4 	bl	363040 <_ZN10AnimObjectC1Ev>
  2e5878:	2380      	movs	r3, #128
  2e587a:	50e5      	str	r5, [r4, r3]
  2e587c:	2384      	movs	r3, #132
  2e587e:	54e5      	strb	r5, [r4, r3]
  2e5880:	2385      	movs	r3, #133
  2e5882:	54e5      	strb	r5, [r4, r3]
  2e5884:	1c23      	adds	r3, r4, #0
  2e5886:	3390      	adds	r3, #144
  2e5888:	601d      	str	r5, [r3, #0]
  2e588a:	3304      	adds	r3, #4
  2e588c:	601d      	str	r5, [r3, #0]
  2e588e:	3304      	adds	r3, #4
  2e5890:	601d      	str	r5, [r3, #0]
  2e5892:	3304      	adds	r3, #4
  2e5894:	601d      	str	r5, [r3, #0]
  2e5896:	3304      	adds	r3, #4
  2e5898:	601d      	str	r5, [r3, #0]
  2e589a:	3304      	adds	r3, #4
  2e589c:	601d      	str	r5, [r3, #0]
  2e589e:	3304      	adds	r3, #4
  2e58a0:	601d      	str	r5, [r3, #0]
  2e58a2:	3304      	adds	r3, #4
  2e58a4:	6525      	str	r5, [r4, #80]
  2e58a6:	67a5      	str	r5, [r4, #120]
  2e58a8:	67e6      	str	r6, [r4, #124]
  2e58aa:	65a5      	str	r5, [r4, #88]
  2e58ac:	65e5      	str	r5, [r4, #92]
  2e58ae:	6625      	str	r5, [r4, #96]
  2e58b0:	6665      	str	r5, [r4, #100]
  2e58b2:	66a5      	str	r5, [r4, #104]
  2e58b4:	66e5      	str	r5, [r4, #108]
  2e58b6:	6725      	str	r5, [r4, #112]
  2e58b8:	6765      	str	r5, [r4, #116]
  2e58ba:	601d      	str	r5, [r3, #0]
  2e58bc:	1c20      	adds	r0, r4, #0
  2e58be:	bd70      	pop	{r4, r5, r6, pc}
  2e58c0:	0038e334 	.word	0x0038e334
  2e58c4:	00002308 	.word	0x00002308
