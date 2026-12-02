/* _ZN12FollowCamera8goBehindEP11LevelObject
 * FollowCamera::goBehind(LevelObject*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57276
 * Address: 0x003528e5  Size: 0xec
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:FollowCamera
 * Source file candidate: FollowCamera.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57276
 * Status: analysis listing
 */

003528e4 <_ZN12FollowCamera8goBehindEP11LevelObject>:
  3528e4:	b5f0      	push	{r4, r5, r6, r7, lr}
  3528e6:	b099      	sub	sp, #100
  3528e8:	1c04      	adds	r4, r0, #0
  3528ea:	1e0d      	subs	r5, r1, #0
  3528ec:	d068      	beq.n	3529c0 <_ZN12FollowCamera8goBehindEP11LevelObject+0xdc>
  3528ee:	6841      	ldr	r1, [r0, #4]
  3528f0:	ae15      	add	r6, sp, #84
  3528f2:	1c30      	adds	r0, r6, #0
  3528f4:	680b      	ldr	r3, [r1, #0]
  3528f6:	6ddb      	ldr	r3, [r3, #92]
  3528f8:	4798      	blx	r3
  3528fa:	1c31      	adds	r1, r6, #0
  3528fc:	1c20      	adds	r0, r4, #0
  3528fe:	f7fd fb43 	bl	34ff88 <_ZN6Camera9setLookAtERKN6glitch4core8vector3dIfEE>
  352902:	6861      	ldr	r1, [r4, #4]
  352904:	ae12      	add	r6, sp, #72
  352906:	1c30      	adds	r0, r6, #0
  352908:	680b      	ldr	r3, [r1, #0]
  35290a:	6ddb      	ldr	r3, [r3, #92]
  35290c:	4798      	blx	r3
  35290e:	68b0      	ldr	r0, [r6, #8]
  352910:	492c      	ldr	r1, [pc, #176]	(3529c4 <_ZN12FollowCamera8goBehindEP11LevelObject+0xe0>)
  352912:	f72c eb64 	blx	27efdc <_stack+0x1fefdc>
  352916:	61e0      	str	r0, [r4, #28]
  352918:	682b      	ldr	r3, [r5, #0]
  35291a:	ae0c      	add	r6, sp, #48
  35291c:	1c30      	adds	r0, r6, #0
  35291e:	1c29      	adds	r1, r5, #0
  352920:	6ddb      	ldr	r3, [r3, #92]
  352922:	4798      	blx	r3
  352924:	6861      	ldr	r1, [r4, #4]
  352926:	ad09      	add	r5, sp, #36
  352928:	1c28      	adds	r0, r5, #0
  35292a:	680b      	ldr	r3, [r1, #0]
  35292c:	6ddb      	ldr	r3, [r3, #92]
  35292e:	4798      	blx	r3
  352930:	6869      	ldr	r1, [r5, #4]
  352932:	6870      	ldr	r0, [r6, #4]
  352934:	f72b efb6 	blx	27e8a4 <_stack+0x1fe8a4>
  352938:	68a9      	ldr	r1, [r5, #8]
  35293a:	1c07      	adds	r7, r0, #0
  35293c:	68b0      	ldr	r0, [r6, #8]
  35293e:	f72b efb2 	blx	27e8a4 <_stack+0x1fe8a4>
  352942:	9909      	ldr	r1, [sp, #36]
  352944:	1c06      	adds	r6, r0, #0
  352946:	980c      	ldr	r0, [sp, #48]
  352948:	f72b efac 	blx	27e8a4 <_stack+0x1fe8a4>
  35294c:	ad0f      	add	r5, sp, #60
  35294e:	606f      	str	r7, [r5, #4]
  352950:	60ae      	str	r6, [r5, #8]
  352952:	900f      	str	r0, [sp, #60]
  352954:	1c28      	adds	r0, r5, #0
  352956:	f73d fa8f 	bl	28fe78 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  35295a:	6861      	ldr	r1, [r4, #4]
  35295c:	ae06      	add	r6, sp, #24
  35295e:	1c30      	adds	r0, r6, #0
  352960:	680b      	ldr	r3, [r1, #0]
  352962:	6ddb      	ldr	r3, [r3, #92]
  352964:	4798      	blx	r3
  352966:	6868      	ldr	r0, [r5, #4]
  352968:	4917      	ldr	r1, [pc, #92]	(3529c8 <_ZN12FollowCamera8goBehindEP11LevelObject+0xe4>)
  35296a:	f72c ec10 	blx	27f18c <_stack+0x1ff18c>
  35296e:	1c01      	adds	r1, r0, #0
  352970:	6870      	ldr	r0, [r6, #4]
  352972:	f72b ef98 	blx	27e8a4 <_stack+0x1fe8a4>
  352976:	4914      	ldr	r1, [pc, #80]	(3529c8 <_ZN12FollowCamera8goBehindEP11LevelObject+0xe4>)
  352978:	1c07      	adds	r7, r0, #0
  35297a:	68a8      	ldr	r0, [r5, #8]
  35297c:	f72c ec06 	blx	27f18c <_stack+0x1ff18c>
  352980:	1c01      	adds	r1, r0, #0
  352982:	68b0      	ldr	r0, [r6, #8]
  352984:	f72b ef8e 	blx	27e8a4 <_stack+0x1fe8a4>
  352988:	490f      	ldr	r1, [pc, #60]	(3529c8 <_ZN12FollowCamera8goBehindEP11LevelObject+0xe4>)
  35298a:	1c06      	adds	r6, r0, #0
  35298c:	980f      	ldr	r0, [sp, #60]
  35298e:	f72c ebfe 	blx	27f18c <_stack+0x1ff18c>
  352992:	1c01      	adds	r1, r0, #0
  352994:	9806      	ldr	r0, [sp, #24]
  352996:	f72b ef86 	blx	27e8a4 <_stack+0x1fe8a4>
  35299a:	ad03      	add	r5, sp, #12
  35299c:	1c29      	adds	r1, r5, #0
  35299e:	9003      	str	r0, [sp, #12]
  3529a0:	606f      	str	r7, [r5, #4]
  3529a2:	60ae      	str	r6, [r5, #8]
  3529a4:	1c20      	adds	r0, r4, #0
  3529a6:	f7fd fae7 	bl	34ff78 <_ZN6Camera11setPositionERKN6glitch4core8vector3dIfEE>
  3529aa:	6861      	ldr	r1, [r4, #4]
  3529ac:	4668      	mov	r0, sp
  3529ae:	466d      	mov	r5, sp
  3529b0:	680b      	ldr	r3, [r1, #0]
  3529b2:	6ddb      	ldr	r3, [r3, #92]
  3529b4:	4798      	blx	r3
  3529b6:	68a8      	ldr	r0, [r5, #8]
  3529b8:	4904      	ldr	r1, [pc, #16]	(3529cc <_ZN12FollowCamera8goBehindEP11LevelObject+0xe8>)
  3529ba:	f72c eb10 	blx	27efdc <_stack+0x1fefdc>
  3529be:	6120      	str	r0, [r4, #16]
  3529c0:	b019      	add	sp, #100
  3529c2:	bdf0      	pop	{r4, r5, r6, r7, pc}
  3529c4:	43340000 	.word	0x43340000
  3529c8:	43e10000 	.word	0x43e10000
  3529cc:	437a0000 	.word	0x437a0000
