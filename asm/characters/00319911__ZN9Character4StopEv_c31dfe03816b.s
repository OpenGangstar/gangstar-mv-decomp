/* _ZN9Character4StopEv
 * Character::Stop()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57195
 * Address: 0x00319911  Size: 0xc4
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57195
 * Status: analysis listing
 */

00319910 <_ZN9Character4StopEv>:
  319910:	b5f0      	push	{r4, r5, r6, r7, lr}
  319912:	4647      	mov	r7, r8
  319914:	b480      	push	{r7}
  319916:	b084      	sub	sp, #16
  319918:	1c04      	adds	r4, r0, #0
  31991a:	f785 feff 	bl	29f71c <_ZN11LevelObject4StopEv>
  31991e:	4b2c      	ldr	r3, [pc, #176]	(3199d0 <_ZN9Character4StopEv+0xc0>)
  319920:	1c20      	adds	r0, r4, #0
  319922:	58e2      	ldr	r2, [r4, r3]
  319924:	1212      	asrs	r2, r2, #8
  319926:	0212      	lsls	r2, r2, #8
  319928:	50e2      	str	r2, [r4, r3]
  31992a:	6822      	ldr	r2, [r4, #0]
  31992c:	2388      	movs	r3, #136
  31992e:	58d3      	ldr	r3, [r2, r3]
  319930:	4798      	blx	r3
  319932:	2800      	cmp	r0, #0
  319934:	d013      	beq.n	31995e <_ZN9Character4StopEv+0x4e>
  319936:	6823      	ldr	r3, [r4, #0]
  319938:	2586      	movs	r5, #134
  31993a:	006d      	lsls	r5, r5, #1
  31993c:	595b      	ldr	r3, [r3, r5]
  31993e:	1c20      	adds	r0, r4, #0
  319940:	4798      	blx	r3
  319942:	2800      	cmp	r0, #0
  319944:	d007      	beq.n	319956 <_ZN9Character4StopEv+0x46>
  319946:	6823      	ldr	r3, [r4, #0]
  319948:	1c20      	adds	r0, r4, #0
  31994a:	595b      	ldr	r3, [r3, r5]
  31994c:	4798      	blx	r3
  31994e:	6802      	ldr	r2, [r0, #0]
  319950:	23a4      	movs	r3, #164
  319952:	58d3      	ldr	r3, [r2, r3]
  319954:	4798      	blx	r3
  319956:	b004      	add	sp, #16
  319958:	bc04      	pop	{r2}
  31995a:	4690      	mov	r8, r2
  31995c:	bdf0      	pop	{r4, r5, r6, r7, pc}
  31995e:	1c20      	adds	r0, r4, #0
  319960:	f774 fef6 	bl	28e750 <_ZNK9Character12isInAVehicleEv>
  319964:	1e05      	subs	r5, r0, #0
  319966:	d1e6      	bne.n	319936 <_ZN9Character4StopEv+0x26>
  319968:	1c20      	adds	r0, r4, #0
  31996a:	f7f2 fbfb 	bl	30c164 <_ZNK9Character13isInDeepWaterEv>
  31996e:	1e06      	subs	r6, r0, #0
  319970:	d00f      	beq.n	319992 <_ZN9Character4StopEv+0x82>
  319972:	6822      	ldr	r2, [r4, #0]
  319974:	2106      	movs	r1, #6
  319976:	9100      	str	r1, [sp, #0]
  319978:	23c4      	movs	r3, #196
  31997a:	217d      	movs	r1, #125
  31997c:	9101      	str	r1, [sp, #4]
  31997e:	005b      	lsls	r3, r3, #1
  319980:	9502      	str	r5, [sp, #8]
  319982:	58d5      	ldr	r5, [r2, r3]
  319984:	22fe      	movs	r2, #254
  319986:	1c20      	adds	r0, r4, #0
  319988:	2186      	movs	r1, #134
  31998a:	0592      	lsls	r2, r2, #22
  31998c:	2300      	movs	r3, #0
  31998e:	47a8      	blx	r5
  319990:	e7e1      	b.n	319956 <_ZN9Character4StopEv+0x46>
  319992:	6823      	ldr	r3, [r4, #0]
  319994:	2706      	movs	r7, #6
  319996:	227d      	movs	r2, #125
  319998:	25c4      	movs	r5, #196
  31999a:	9201      	str	r2, [sp, #4]
  31999c:	9700      	str	r7, [sp, #0]
  31999e:	9602      	str	r6, [sp, #8]
  3199a0:	006d      	lsls	r5, r5, #1
  3199a2:	595b      	ldr	r3, [r3, r5]
  3199a4:	4690      	mov	r8, r2
  3199a6:	22fe      	movs	r2, #254
  3199a8:	469c      	mov	ip, r3
  3199aa:	1c20      	adds	r0, r4, #0
  3199ac:	2153      	movs	r1, #83
  3199ae:	0592      	lsls	r2, r2, #22
  3199b0:	2300      	movs	r3, #0
  3199b2:	47e0      	blx	ip
  3199b4:	6823      	ldr	r3, [r4, #0]
  3199b6:	4642      	mov	r2, r8
  3199b8:	9201      	str	r2, [sp, #4]
  3199ba:	9700      	str	r7, [sp, #0]
  3199bc:	9602      	str	r6, [sp, #8]
  3199be:	22fe      	movs	r2, #254
  3199c0:	595d      	ldr	r5, [r3, r5]
  3199c2:	1c20      	adds	r0, r4, #0
  3199c4:	215b      	movs	r1, #91
  3199c6:	0592      	lsls	r2, r2, #22
  3199c8:	2300      	movs	r3, #0
  3199ca:	47a8      	blx	r5
  3199cc:	e7c3      	b.n	319956 <_ZN9Character4StopEv+0x46>
  3199ce:	46c0      	nop			(mov r8, r8)
  3199d0:	00000584 	.word	0x00000584
