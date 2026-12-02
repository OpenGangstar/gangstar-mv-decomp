/* _ZN16AccelerometerGlf6updateEd
 * AccelerometerGlf::update(double)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49999
 * Address: 0x003688d1  Size: 0xd4
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:AccelerometerGlf
 * Source file candidate: AccelerometerBase.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49999
 * Status: analysis listing
 */

003688d0 <_ZN16AccelerometerGlf6updateEd>:
  3688d0:	b5f0      	push	{r4, r5, r6, r7, lr}
  3688d2:	4657      	mov	r7, sl
  3688d4:	4646      	mov	r6, r8
  3688d6:	b4c0      	push	{r6, r7}
  3688d8:	b083      	sub	sp, #12
  3688da:	1c1f      	adds	r7, r3, #0
  3688dc:	1c05      	adds	r5, r0, #0
  3688de:	1c16      	adds	r6, r2, #0
  3688e0:	2400      	movs	r4, #0
  3688e2:	f719 fd91 	bl	282408 <_ZN11Application11GetInstanceEv>
  3688e6:	a901      	add	r1, sp, #4
  3688e8:	466a      	mov	r2, sp
  3688ea:	9401      	str	r4, [sp, #4]
  3688ec:	9400      	str	r4, [sp, #0]
  3688ee:	f71a fefb 	bl	2836e8 <_ZNK11Application21GetScreenScaleFactorsERfS0_>
  3688f2:	6ce8      	ldr	r0, [r5, #76]
  3688f4:	2100      	movs	r1, #0
  3688f6:	f1a9 fd51 	bl	51239c <_ZN3glf12InputManager11GetKeyboardEj>
  3688fa:	23d9      	movs	r3, #217
  3688fc:	005b      	lsls	r3, r3, #1
  3688fe:	5cc3      	ldrb	r3, [r0, r3]
  368900:	07d9      	lsls	r1, r3, #31
  368902:	d538      	bpl.n	368976 <_ZN16AccelerometerGlf6updateEd+0xa6>
  368904:	2100      	movs	r1, #0
  368906:	6ce8      	ldr	r0, [r5, #76]
  368908:	f1a9 fd4e 	bl	5123a8 <_ZN3glf12InputManager8GetMouseEj>
  36890c:	2382      	movs	r3, #130
  36890e:	4680      	mov	r8, r0
  368910:	5ec0      	ldrsh	r0, [r0, r3]
  368912:	f716 ea3e 	blx	27ed90 <_stack+0x1fed90>
  368916:	9901      	ldr	r1, [sp, #4]
  368918:	f716 ebcc 	blx	27f0b4 <_stack+0x1ff0b4>
  36891c:	f716 e83a 	blx	27e994 <_stack+0x1fe994>
  368920:	0400      	lsls	r0, r0, #16
  368922:	1400      	asrs	r0, r0, #16
  368924:	38f0      	subs	r0, #240
  368926:	f716 ea34 	blx	27ed90 <_stack+0x1fed90>
  36892a:	491c      	ldr	r1, [pc, #112]	(36899c <_ZN16AccelerometerGlf6updateEd+0xcc>)
  36892c:	f716 ebc2 	blx	27f0b4 <_stack+0x1ff0b4>
  368930:	2384      	movs	r3, #132
  368932:	4642      	mov	r2, r8
  368934:	4682      	mov	sl, r0
  368936:	5ed0      	ldrsh	r0, [r2, r3]
  368938:	f716 ea2a 	blx	27ed90 <_stack+0x1fed90>
  36893c:	9900      	ldr	r1, [sp, #0]
  36893e:	f716 ebba 	blx	27f0b4 <_stack+0x1ff0b4>
  368942:	f716 e828 	blx	27e994 <_stack+0x1fe994>
  368946:	0400      	lsls	r0, r0, #16
  368948:	1400      	asrs	r0, r0, #16
  36894a:	38a0      	subs	r0, #160
  36894c:	f716 ea20 	blx	27ed90 <_stack+0x1fed90>
  368950:	4913      	ldr	r1, [pc, #76]	(3689a0 <_ZN16AccelerometerGlf6updateEd+0xd0>)
  368952:	f716 ebb0 	blx	27f0b4 <_stack+0x1ff0b4>
  368956:	4651      	mov	r1, sl
  368958:	1c02      	adds	r2, r0, #0
  36895a:	1c23      	adds	r3, r4, #0
  36895c:	1c28      	adds	r0, r5, #0
  36895e:	f7ff ff35 	bl	3687cc <_ZN17AccelerometerBase5movedEfff>
  368962:	1c28      	adds	r0, r5, #0
  368964:	1c32      	adds	r2, r6, #0
  368966:	1c3b      	adds	r3, r7, #0
  368968:	f7ff fe5e 	bl	368628 <_ZN17AccelerometerBase6updateEd>
  36896c:	b003      	add	sp, #12
  36896e:	bc0c      	pop	{r2, r3}
  368970:	4690      	mov	r8, r2
  368972:	469a      	mov	sl, r3
  368974:	bdf0      	pop	{r4, r5, r6, r7, pc}
  368976:	079a      	lsls	r2, r3, #30
  368978:	d506      	bpl.n	368988 <_ZN16AccelerometerGlf6updateEd+0xb8>
  36897a:	1c28      	adds	r0, r5, #0
  36897c:	1c21      	adds	r1, r4, #0
  36897e:	1c22      	adds	r2, r4, #0
  368980:	1c23      	adds	r3, r4, #0
  368982:	f7ff ff23 	bl	3687cc <_ZN17AccelerometerBase5movedEfff>
  368986:	e7ec      	b.n	368962 <_ZN16AccelerometerGlf6updateEd+0x92>
  368988:	682b      	ldr	r3, [r5, #0]
  36898a:	1c28      	adds	r0, r5, #0
  36898c:	1c21      	adds	r1, r4, #0
  36898e:	68db      	ldr	r3, [r3, #12]
  368990:	1c22      	adds	r2, r4, #0
  368992:	469c      	mov	ip, r3
  368994:	1c23      	adds	r3, r4, #0
  368996:	47e0      	blx	ip
  368998:	e7e3      	b.n	368962 <_ZN16AccelerometerGlf6updateEd+0x92>
  36899a:	46c0      	nop			(mov r8, r8)
  36899c:	43700000 	.word	0x43700000
  3689a0:	43200000 	.word	0x43200000
