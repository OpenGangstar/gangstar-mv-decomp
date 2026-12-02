/* _ZN6Player4moveEff
 * Player::move(float, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59986
 * Address: 0x003297a1  Size: 0x290
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player
 * Source file candidate: Player.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59986
 * Status: analysis listing
 */

003297a0 <_ZN6Player4moveEff>:
  3297a0:	b5f0      	push	{r4, r5, r6, r7, lr}
  3297a2:	465f      	mov	r7, fp
  3297a4:	4656      	mov	r6, sl
  3297a6:	464d      	mov	r5, r9
  3297a8:	4644      	mov	r4, r8
  3297aa:	b4f0      	push	{r4, r5, r6, r7}
  3297ac:	b09f      	sub	sp, #124
  3297ae:	1c04      	adds	r4, r0, #0
  3297b0:	1c0f      	adds	r7, r1, #0
  3297b2:	1c16      	adds	r6, r2, #0
  3297b4:	f758 fe28 	bl	282408 <_ZN11Application11GetInstanceEv>
  3297b8:	4b91      	ldr	r3, [pc, #580]	(329a00 <_ZN6Player4moveEff+0x260>)
  3297ba:	4d92      	ldr	r5, [pc, #584]	(329a04 <_ZN6Player4moveEff+0x264>)
  3297bc:	58c0      	ldr	r0, [r0, r3]
  3297be:	447d      	add	r5, pc
  3297c0:	f797 fcb6 	bl	2c1130 <_ZNK15CControlManager8isLockedEv>
  3297c4:	2800      	cmp	r0, #0
  3297c6:	d121      	bne.n	32980c <_ZN6Player4moveEff+0x6c>
  3297c8:	23e3      	movs	r3, #227
  3297ca:	00db      	lsls	r3, r3, #3
  3297cc:	21fe      	movs	r1, #254
  3297ce:	4680      	mov	r8, r0
  3297d0:	50e7      	str	r7, [r4, r3]
  3297d2:	1c30      	adds	r0, r6, #0
  3297d4:	0589      	lsls	r1, r1, #22
  3297d6:	f755 e8d2 	blx	27e97c <_stack+0x1fe97c>
  3297da:	2800      	cmp	r0, #0
  3297dc:	d001      	beq.n	3297e2 <_ZN6Player4moveEff+0x42>
  3297de:	2201      	movs	r2, #1
  3297e0:	4690      	mov	r8, r2
  3297e2:	4b89      	ldr	r3, [pc, #548]	(329a08 <_ZN6Player4moveEff+0x268>)
  3297e4:	4a89      	ldr	r2, [pc, #548]	(329a0c <_ZN6Player4moveEff+0x26c>)
  3297e6:	4640      	mov	r0, r8
  3297e8:	54e0      	strb	r0, [r4, r3]
  3297ea:	5ca3      	ldrb	r3, [r4, r2]
  3297ec:	4690      	mov	r8, r2
  3297ee:	2b00      	cmp	r3, #0
  3297f0:	d113      	bne.n	32981a <_ZN6Player4moveEff+0x7a>
  3297f2:	22e4      	movs	r2, #228
  3297f4:	00d2      	lsls	r2, r2, #3
  3297f6:	50a3      	str	r3, [r4, r2]
  3297f8:	1d22      	adds	r2, r4, #4
  3297fa:	4691      	mov	r9, r2
  3297fc:	6862      	ldr	r2, [r4, #4]
  3297fe:	2388      	movs	r3, #136
  329800:	4648      	mov	r0, r9
  329802:	58d3      	ldr	r3, [r2, r3]
  329804:	4798      	blx	r3
  329806:	2800      	cmp	r0, #0
  329808:	d100      	bne.n	32980c <_ZN6Player4moveEff+0x6c>
  32980a:	e0bb      	b.n	329984 <_ZN6Player4moveEff+0x1e4>
  32980c:	b01f      	add	sp, #124
  32980e:	bc3c      	pop	{r2, r3, r4, r5}
  329810:	4690      	mov	r8, r2
  329812:	4699      	mov	r9, r3
  329814:	46a2      	mov	sl, r4
  329816:	46ab      	mov	fp, r5
  329818:	bdf0      	pop	{r4, r5, r6, r7, pc}
  32981a:	2300      	movs	r3, #0
  32981c:	1c30      	adds	r0, r6, #0
  32981e:	1c19      	adds	r1, r3, #0
  329820:	469a      	mov	sl, r3
  329822:	f754 eeae 	blx	27e580 <_stack+0x1fe580>
  329826:	2800      	cmp	r0, #0
  329828:	d1f0      	bne.n	32980c <_ZN6Player4moveEff+0x6c>
  32982a:	6863      	ldr	r3, [r4, #4]
  32982c:	1d20      	adds	r0, r4, #4
  32982e:	aa1b      	add	r2, sp, #108
  329830:	4681      	mov	r9, r0
  329832:	6ddb      	ldr	r3, [r3, #92]
  329834:	1c10      	adds	r0, r2, #0
  329836:	4649      	mov	r1, r9
  329838:	4693      	mov	fp, r2
  32983a:	4798      	blx	r3
  32983c:	4b74      	ldr	r3, [pc, #464]	(329a10 <_ZN6Player4moveEff+0x270>)
  32983e:	58e0      	ldr	r0, [r4, r3]
  329840:	465b      	mov	r3, fp
  329842:	6859      	ldr	r1, [r3, #4]
  329844:	f755 e82e 	blx	27e8a4 <_stack+0x1fe8a4>
  329848:	23a4      	movs	r3, #164
  32984a:	465a      	mov	r2, fp
  32984c:	9001      	str	r0, [sp, #4]
  32984e:	00db      	lsls	r3, r3, #3
  329850:	6891      	ldr	r1, [r2, #8]
  329852:	58e0      	ldr	r0, [r4, r3]
  329854:	f755 e826 	blx	27e8a4 <_stack+0x1fe8a4>
  329858:	ab18      	add	r3, sp, #96
  32985a:	469b      	mov	fp, r3
  32985c:	23a3      	movs	r3, #163
  32985e:	00db      	lsls	r3, r3, #3
  329860:	991b      	ldr	r1, [sp, #108]
  329862:	9002      	str	r0, [sp, #8]
  329864:	58e0      	ldr	r0, [r4, r3]
  329866:	f755 e81e 	blx	27e8a4 <_stack+0x1fe8a4>
  32986a:	9a01      	ldr	r2, [sp, #4]
  32986c:	9018      	str	r0, [sp, #96]
  32986e:	4658      	mov	r0, fp
  329870:	6042      	str	r2, [r0, #4]
  329872:	9b02      	ldr	r3, [sp, #8]
  329874:	6083      	str	r3, [r0, #8]
  329876:	f766 faff 	bl	28fe78 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  32987a:	6802      	ldr	r2, [r0, #0]
  32987c:	9203      	str	r2, [sp, #12]
  32987e:	6843      	ldr	r3, [r0, #4]
  329880:	9304      	str	r3, [sp, #16]
  329882:	6880      	ldr	r0, [r0, #8]
  329884:	9005      	str	r0, [sp, #20]
  329886:	f027 faf1 	bl	350e6c <_ZN13CameraManager11getInstanceEv>
  32988a:	f027 f82d 	bl	3508e8 <_ZNK13CameraManager9getLookAtEv>
  32988e:	4683      	mov	fp, r0
  329890:	f027 faec 	bl	350e6c <_ZN13CameraManager11getInstanceEv>
  329894:	f026 ffba 	bl	35080c <_ZNK13CameraManager11getPositionEv>
  329898:	9001      	str	r0, [sp, #4]
  32989a:	9b01      	ldr	r3, [sp, #4]
  32989c:	465a      	mov	r2, fp
  32989e:	6850      	ldr	r0, [r2, #4]
  3298a0:	6859      	ldr	r1, [r3, #4]
  3298a2:	f755 e800 	blx	27e8a4 <_stack+0x1fe8a4>
  3298a6:	9b01      	ldr	r3, [sp, #4]
  3298a8:	465a      	mov	r2, fp
  3298aa:	9006      	str	r0, [sp, #24]
  3298ac:	6899      	ldr	r1, [r3, #8]
  3298ae:	6890      	ldr	r0, [r2, #8]
  3298b0:	f754 eff8 	blx	27e8a4 <_stack+0x1fe8a4>
  3298b4:	9b01      	ldr	r3, [sp, #4]
  3298b6:	9007      	str	r0, [sp, #28]
  3298b8:	4668      	mov	r0, sp
  3298ba:	3048      	adds	r0, #72
  3298bc:	465a      	mov	r2, fp
  3298be:	9002      	str	r0, [sp, #8]
  3298c0:	6819      	ldr	r1, [r3, #0]
  3298c2:	6810      	ldr	r0, [r2, #0]
  3298c4:	f754 efee 	blx	27e8a4 <_stack+0x1fe8a4>
  3298c8:	9a06      	ldr	r2, [sp, #24]
  3298ca:	9012      	str	r0, [sp, #72]
  3298cc:	9802      	ldr	r0, [sp, #8]
  3298ce:	6042      	str	r2, [r0, #4]
  3298d0:	9b07      	ldr	r3, [sp, #28]
  3298d2:	6083      	str	r3, [r0, #8]
  3298d4:	9802      	ldr	r0, [sp, #8]
  3298d6:	f766 facf 	bl	28fe78 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  3298da:	466a      	mov	r2, sp
  3298dc:	3254      	adds	r2, #84
  3298de:	9201      	str	r2, [sp, #4]
  3298e0:	6803      	ldr	r3, [r0, #0]
  3298e2:	9315      	str	r3, [sp, #84]
  3298e4:	6843      	ldr	r3, [r0, #4]
  3298e6:	6053      	str	r3, [r2, #4]
  3298e8:	6883      	ldr	r3, [r0, #8]
  3298ea:	4650      	mov	r0, sl
  3298ec:	9008      	str	r0, [sp, #32]
  3298ee:	6093      	str	r3, [r2, #8]
  3298f0:	ab08      	add	r3, sp, #32
  3298f2:	469b      	mov	fp, r3
  3298f4:	6058      	str	r0, [r3, #4]
  3298f6:	6098      	str	r0, [r3, #8]
  3298f8:	23fe      	movs	r3, #254
  3298fa:	059b      	lsls	r3, r3, #22
  3298fc:	465a      	mov	r2, fp
  3298fe:	60d3      	str	r3, [r2, #12]
  329900:	2280      	movs	r2, #128
  329902:	0612      	lsls	r2, r2, #24
  329904:	4650      	mov	r0, sl
  329906:	18b9      	adds	r1, r7, r2
  329908:	aa0f      	add	r2, sp, #60
  32990a:	6050      	str	r0, [r2, #4]
  32990c:	6093      	str	r3, [r2, #8]
  32990e:	900f      	str	r0, [sp, #60]
  329910:	4658      	mov	r0, fp
  329912:	f77b fbb7 	bl	2a5084 <_ZN6glitch4core10quaternion13fromAngleAxisEfRKNS0_8vector3dIfEE>
  329916:	6803      	ldr	r3, [r0, #0]
  329918:	465a      	mov	r2, fp
  32991a:	4659      	mov	r1, fp
  32991c:	9308      	str	r3, [sp, #32]
  32991e:	6843      	ldr	r3, [r0, #4]
  329920:	6053      	str	r3, [r2, #4]
  329922:	6883      	ldr	r3, [r0, #8]
  329924:	6093      	str	r3, [r2, #8]
  329926:	68c3      	ldr	r3, [r0, #12]
  329928:	60d3      	str	r3, [r2, #12]
  32992a:	ab0c      	add	r3, sp, #48
  32992c:	1c18      	adds	r0, r3, #0
  32992e:	9a01      	ldr	r2, [sp, #4]
  329930:	469a      	mov	sl, r3
  329932:	f764 fe07 	bl	28e544 <_ZNK6glitch4core10quaternionmlERKNS0_8vector3dIfEE>
  329936:	4b37      	ldr	r3, [pc, #220]	(329a14 <_ZN6Player4moveEff+0x274>)
  329938:	990c      	ldr	r1, [sp, #48]
  32993a:	9803      	ldr	r0, [sp, #12]
  32993c:	58eb      	ldr	r3, [r5, r3]
  32993e:	9301      	str	r3, [sp, #4]
  329940:	f755 ec24 	blx	27f18c <_stack+0x1ff18c>
  329944:	4652      	mov	r2, sl
  329946:	6851      	ldr	r1, [r2, #4]
  329948:	4683      	mov	fp, r0
  32994a:	9804      	ldr	r0, [sp, #16]
  32994c:	f755 ec1e 	blx	27f18c <_stack+0x1ff18c>
  329950:	1c01      	adds	r1, r0, #0
  329952:	4658      	mov	r0, fp
  329954:	f755 eb42 	blx	27efdc <_stack+0x1fefdc>
  329958:	4653      	mov	r3, sl
  32995a:	6899      	ldr	r1, [r3, #8]
  32995c:	4683      	mov	fp, r0
  32995e:	9805      	ldr	r0, [sp, #20]
  329960:	f755 ec14 	blx	27f18c <_stack+0x1ff18c>
  329964:	1c01      	adds	r1, r0, #0
  329966:	4658      	mov	r0, fp
  329968:	f755 eb38 	blx	27efdc <_stack+0x1fefdc>
  32996c:	9a01      	ldr	r2, [sp, #4]
  32996e:	1c01      	adds	r1, r0, #0
  329970:	6810      	ldr	r0, [r2, #0]
  329972:	f755 e804 	blx	27e97c <_stack+0x1fe97c>
  329976:	2800      	cmp	r0, #0
  329978:	d10a      	bne.n	329990 <_ZN6Player4moveEff+0x1f0>
  32997a:	23e4      	movs	r3, #228
  32997c:	00db      	lsls	r3, r3, #3
  32997e:	2200      	movs	r2, #0
  329980:	50e2      	str	r2, [r4, r3]
  329982:	e73b      	b.n	3297fc <_ZN6Player4moveEff+0x5c>
  329984:	4648      	mov	r0, r9
  329986:	1c39      	adds	r1, r7, #0
  329988:	1c32      	adds	r2, r6, #0
  32998a:	f7e9 ff37 	bl	3137fc <_ZN9Character4moveEff>
  32998e:	e73d      	b.n	32980c <_ZN6Player4moveEff+0x6c>
  329990:	f758 fd3a 	bl	282408 <_ZN11Application11GetInstanceEv>
  329994:	4b20      	ldr	r3, [pc, #128]	(329a18 <_ZN6Player4moveEff+0x278>)
  329996:	58c3      	ldr	r3, [r0, r3]
  329998:	6a18      	ldr	r0, [r3, #32]
  32999a:	6803      	ldr	r3, [r0, #0]
  32999c:	691b      	ldr	r3, [r3, #16]
  32999e:	4798      	blx	r3
  3299a0:	23e4      	movs	r3, #228
  3299a2:	00db      	lsls	r3, r3, #3
  3299a4:	58e2      	ldr	r2, [r4, r3]
  3299a6:	2a00      	cmp	r2, #0
  3299a8:	d021      	beq.n	3299ee <_ZN6Player4moveEff+0x24e>
  3299aa:	4b1c      	ldr	r3, [pc, #112]	(329a1c <_ZN6Player4moveEff+0x27c>)
  3299ac:	58eb      	ldr	r3, [r5, r3]
  3299ae:	681b      	ldr	r3, [r3, #0]
  3299b0:	18d2      	adds	r2, r2, r3
  3299b2:	4290      	cmp	r0, r2
  3299b4:	d200      	bcs.n	3299b8 <_ZN6Player4moveEff+0x218>
  3299b6:	e721      	b.n	3297fc <_ZN6Player4moveEff+0x5c>
  3299b8:	4b19      	ldr	r3, [pc, #100]	(329a20 <_ZN6Player4moveEff+0x280>)
  3299ba:	58e2      	ldr	r2, [r4, r3]
  3299bc:	2a01      	cmp	r2, #1
  3299be:	d018      	beq.n	3299f2 <_ZN6Player4moveEff+0x252>
  3299c0:	4b18      	ldr	r3, [pc, #96]	(329a24 <_ZN6Player4moveEff+0x284>)
  3299c2:	58e3      	ldr	r3, [r4, r3]
  3299c4:	079a      	lsls	r2, r3, #30
  3299c6:	d5d8      	bpl.n	32997a <_ZN6Player4moveEff+0x1da>
  3299c8:	23b1      	movs	r3, #177
  3299ca:	00db      	lsls	r3, r3, #3
  3299cc:	58e3      	ldr	r3, [r4, r3]
  3299ce:	03d8      	lsls	r0, r3, #15
  3299d0:	d4d3      	bmi.n	32997a <_ZN6Player4moveEff+0x1da>
  3299d2:	4b15      	ldr	r3, [pc, #84]	(329a28 <_ZN6Player4moveEff+0x288>)
  3299d4:	58eb      	ldr	r3, [r5, r3]
  3299d6:	6818      	ldr	r0, [r3, #0]
  3299d8:	f78b ff2c 	bl	2b5834 <_ZN11CHudManager14activateScreenEv>
  3299dc:	1c20      	adds	r0, r4, #0
  3299de:	f7fd fe13 	bl	327608 <_ZN6Player19stopStealingVehicleEv>
  3299e2:	4a12      	ldr	r2, [pc, #72]	(329a2c <_ZN6Player4moveEff+0x28c>)
  3299e4:	2300      	movs	r3, #0
  3299e6:	50a3      	str	r3, [r4, r2]
  3299e8:	4a08      	ldr	r2, [pc, #32]	(329a0c <_ZN6Player4moveEff+0x26c>)
  3299ea:	54a3      	strb	r3, [r4, r2]
  3299ec:	e7c5      	b.n	32997a <_ZN6Player4moveEff+0x1da>
  3299ee:	50e0      	str	r0, [r4, r3]
  3299f0:	e704      	b.n	3297fc <_ZN6Player4moveEff+0x5c>
  3299f2:	2204      	movs	r2, #4
  3299f4:	50e2      	str	r2, [r4, r3]
  3299f6:	4640      	mov	r0, r8
  3299f8:	2300      	movs	r3, #0
  3299fa:	5423      	strb	r3, [r4, r0]
  3299fc:	e7e0      	b.n	3299c0 <_ZN6Player4moveEff+0x220>
  3299fe:	46c0      	nop			(mov r8, r8)
  329a00:	000179e4 	.word	0x000179e4
  329a04:	0034a3c6 	.word	0x0034a3c6
  329a08:	0000071c 	.word	0x0000071c
  329a0c:	00000454 	.word	0x00000454
  329a10:	0000051c 	.word	0x0000051c
  329a14:	00002c5c 	.word	0x00002c5c
  329a18:	000179bc 	.word	0x000179bc
  329a1c:	0000164c 	.word	0x0000164c
  329a20:	0000079c 	.word	0x0000079c
  329a24:	00000464 	.word	0x00000464
  329a28:	000034a4 	.word	0x000034a4
  329a2c:	00000674 	.word	0x00000674
