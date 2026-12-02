/* _ZN4Moto13_processBrakeEi
 * Moto::_processBrake(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54672
 * Address: 0x003418c5  Size: 0xf4
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Moto
 * Source file candidate: Moto.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54672
 * Status: analysis listing
 */

003418c4 <_ZN4Moto13_processBrakeEi>:
  3418c4:	b570      	push	{r4, r5, r6, lr}
  3418c6:	4e38      	ldr	r6, [pc, #224]	(3419a8 <_ZN4Moto13_processBrakeEi+0xe4>)
  3418c8:	25d8      	movs	r5, #216
  3418ca:	006d      	lsls	r5, r5, #1
  3418cc:	1c04      	adds	r4, r0, #0
  3418ce:	b084      	sub	sp, #16
  3418d0:	5940      	ldr	r0, [r0, r5]
  3418d2:	1c31      	adds	r1, r6, #0
  3418d4:	f73d e984 	blx	27ebe0 <_stack+0x1febe0>
  3418d8:	2800      	cmp	r0, #0
  3418da:	d000      	beq.n	3418de <_ZN4Moto13_processBrakeEi+0x1a>
  3418dc:	5166      	str	r6, [r4, r5]
  3418de:	6e63      	ldr	r3, [r4, #100]
  3418e0:	2b01      	cmp	r3, #1
  3418e2:	d045      	beq.n	341970 <_ZN4Moto13_processBrakeEi+0xac>
  3418e4:	25a0      	movs	r5, #160
  3418e6:	00ad      	lsls	r5, r5, #2
  3418e8:	5960      	ldr	r0, [r4, r5]
  3418ea:	2800      	cmp	r0, #0
  3418ec:	d027      	beq.n	34193e <_ZN4Moto13_processBrakeEi+0x7a>
  3418ee:	f7ca fdbf 	bl	30c470 <_ZNK9Character15isCurrentPlayerEv>
  3418f2:	2800      	cmp	r0, #0
  3418f4:	d023      	beq.n	34193e <_ZN4Moto13_processBrakeEi+0x7a>
  3418f6:	23c0      	movs	r3, #192
  3418f8:	005b      	lsls	r3, r3, #1
  3418fa:	58e3      	ldr	r3, [r4, r3]
  3418fc:	065a      	lsls	r2, r3, #25
  3418fe:	d42d      	bmi.n	34195c <_ZN4Moto13_processBrakeEi+0x98>
  341900:	238b      	movs	r3, #139
  341902:	00db      	lsls	r3, r3, #3
  341904:	5ce3      	ldrb	r3, [r4, r3]
  341906:	2b00      	cmp	r3, #0
  341908:	d128      	bne.n	34195c <_ZN4Moto13_processBrakeEi+0x98>
  34190a:	5960      	ldr	r0, [r4, r5]
  34190c:	2800      	cmp	r0, #0
  34190e:	d003      	beq.n	341918 <_ZN4Moto13_processBrakeEi+0x54>
  341910:	4b26      	ldr	r3, [pc, #152]	(3419ac <_ZN4Moto13_processBrakeEi+0xe8>)
  341912:	58c3      	ldr	r3, [r0, r3]
  341914:	2b00      	cmp	r3, #0
  341916:	d039      	beq.n	34198c <_ZN4Moto13_processBrakeEi+0xc8>
  341918:	2290      	movs	r2, #144
  34191a:	58a2      	ldr	r2, [r4, r2]
  34191c:	2180      	movs	r1, #128
  34191e:	0609      	lsls	r1, r1, #24
  341920:	23d6      	movs	r3, #214
  341922:	1852      	adds	r2, r2, r1
  341924:	005b      	lsls	r3, r3, #1
  341926:	50e2      	str	r2, [r4, r3]
  341928:	2394      	movs	r3, #148
  34192a:	009b      	lsls	r3, r3, #2
  34192c:	58e3      	ldr	r3, [r4, r3]
  34192e:	2108      	movs	r1, #8
  341930:	881a      	ldrh	r2, [r3, #0]
  341932:	438a      	bics	r2, r1
  341934:	801a      	strh	r2, [r3, #0]
  341936:	2100      	movs	r1, #0
  341938:	228c      	movs	r2, #140
  34193a:	5099      	str	r1, [r3, r2]
  34193c:	e00c      	b.n	341958 <_ZN4Moto13_processBrakeEi+0x94>
  34193e:	4b1c      	ldr	r3, [pc, #112]	(3419b0 <_ZN4Moto13_processBrakeEi+0xec>)
  341940:	5ce2      	ldrb	r2, [r4, r3]
  341942:	2301      	movs	r3, #1
  341944:	421a      	tst	r2, r3
  341946:	d00d      	beq.n	341964 <_ZN4Moto13_processBrakeEi+0xa0>
  341948:	4a1a      	ldr	r2, [pc, #104]	(3419b4 <_ZN4Moto13_processBrakeEi+0xf0>)
  34194a:	54a3      	strb	r3, [r4, r2]
  34194c:	23c0      	movs	r3, #192
  34194e:	005b      	lsls	r3, r3, #1
  341950:	58e1      	ldr	r1, [r4, r3]
  341952:	2202      	movs	r2, #2
  341954:	430a      	orrs	r2, r1
  341956:	50e2      	str	r2, [r4, r3]
  341958:	b004      	add	sp, #16
  34195a:	bd70      	pop	{r4, r5, r6, pc}
  34195c:	4b15      	ldr	r3, [pc, #84]	(3419b4 <_ZN4Moto13_processBrakeEi+0xf0>)
  34195e:	2201      	movs	r2, #1
  341960:	54e2      	strb	r2, [r4, r3]
  341962:	e7f9      	b.n	341958 <_ZN4Moto13_processBrakeEi+0x94>
  341964:	6822      	ldr	r2, [r4, #0]
  341966:	23a4      	movs	r3, #164
  341968:	1c20      	adds	r0, r4, #0
  34196a:	58d3      	ldr	r3, [r2, r3]
  34196c:	4798      	blx	r3
  34196e:	e7ed      	b.n	34194c <_ZN4Moto13_processBrakeEi+0x88>
  341970:	2394      	movs	r3, #148
  341972:	58e0      	ldr	r0, [r4, r3]
  341974:	2180      	movs	r1, #128
  341976:	23c8      	movs	r3, #200
  341978:	0609      	lsls	r1, r1, #24
  34197a:	005b      	lsls	r3, r3, #1
  34197c:	1840      	adds	r0, r0, r1
  34197e:	58e1      	ldr	r1, [r4, r3]
  341980:	f73d ec04 	blx	27f18c <_stack+0x1ff18c>
  341984:	25d6      	movs	r5, #214
  341986:	006d      	lsls	r5, r5, #1
  341988:	5160      	str	r0, [r4, r5]
  34198a:	e7e5      	b.n	341958 <_ZN4Moto13_processBrakeEi+0x94>
  34198c:	6801      	ldr	r1, [r0, #0]
  34198e:	2506      	movs	r5, #6
  341990:	9500      	str	r5, [sp, #0]
  341992:	22c4      	movs	r2, #196
  341994:	257d      	movs	r5, #125
  341996:	0052      	lsls	r2, r2, #1
  341998:	9501      	str	r5, [sp, #4]
  34199a:	9302      	str	r3, [sp, #8]
  34199c:	588d      	ldr	r5, [r1, r2]
  34199e:	22fe      	movs	r2, #254
  3419a0:	219e      	movs	r1, #158
  3419a2:	0592      	lsls	r2, r2, #22
  3419a4:	47a8      	blx	r5
  3419a6:	e7b7      	b.n	341918 <_ZN4Moto13_processBrakeEi+0x54>
  3419a8:	42a00000 	.word	0x42a00000
  3419ac:	0000064c 	.word	0x0000064c
  3419b0:	00000225 	.word	0x00000225
  3419b4:	000001a9 	.word	0x000001a9
