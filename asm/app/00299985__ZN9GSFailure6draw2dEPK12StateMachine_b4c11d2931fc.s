/* _ZN9GSFailure6draw2dEPK12StateMachine
 * GSFailure::draw2d(StateMachine const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60031
 * Address: 0x00299985  Size: 0x108
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:GSFailure
 * Source file candidate: GSFailure.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60031
 * Status: analysis listing
 */

00299984 <_ZN9GSFailure6draw2dEPK12StateMachine>:
  299984:	b570      	push	{r4, r5, r6, lr}
  299986:	b082      	sub	sp, #8
  299988:	1c0e      	adds	r6, r1, #0
  29998a:	1c04      	adds	r4, r0, #0
  29998c:	f7e8 fd3c 	bl	282408 <_ZN11Application11GetInstanceEv>
  299990:	a901      	add	r1, sp, #4
  299992:	466a      	mov	r2, sp
  299994:	f7e9 fe9a 	bl	2836cc <_ZNK11Application19GetScreenDimensionsERiS0_>
  299998:	f06d f9fe 	bl	306d98 <_ZN13ScriptManager15getFailureCauseEv>
  29999c:	2306      	movs	r3, #6
  29999e:	4218      	tst	r0, r3
  2999a0:	d006      	beq.n	2999b0 <_ZN9GSFailure6draw2dEPK12StateMachine+0x2c>
  2999a2:	68a3      	ldr	r3, [r4, #8]
  2999a4:	2b00      	cmp	r3, #0
  2999a6:	dd14      	ble.n	2999d2 <_ZN9GSFailure6draw2dEPK12StateMachine+0x4e>
  2999a8:	4a32      	ldr	r2, [pc, #200]	(299a74 <_ZN9GSFailure6draw2dEPK12StateMachine+0xf0>)
  2999aa:	01db      	lsls	r3, r3, #7
  2999ac:	4293      	cmp	r3, r2
  2999ae:	dd10      	ble.n	2999d2 <_ZN9GSFailure6draw2dEPK12StateMachine+0x4e>
  2999b0:	6860      	ldr	r0, [r4, #4]
  2999b2:	f0c9 fc25 	bl	363200 <_ZN10AnimObject4DrawEv>
  2999b6:	1c30      	adds	r0, r6, #0
  2999b8:	6865      	ldr	r5, [r4, #4]
  2999ba:	f7f4 fb6b 	bl	28e094 <_ZNK12StateMachine12getTimeStampEv>
  2999be:	f7e5 e8f2 	blx	27eba4 <_stack+0x1feba4>
  2999c2:	1c01      	adds	r1, r0, #0
  2999c4:	1c28      	adds	r0, r5, #0
  2999c6:	f0c9 fbbb 	bl	363140 <_ZN10AnimObject10IsAnimOverEf>
  2999ca:	2800      	cmp	r0, #0
  2999cc:	d104      	bne.n	2999d8 <_ZN9GSFailure6draw2dEPK12StateMachine+0x54>
  2999ce:	b002      	add	sp, #8
  2999d0:	bd70      	pop	{r4, r5, r6, pc}
  2999d2:	f06d f9e1 	bl	306d98 <_ZN13ScriptManager15getFailureCauseEv>
  2999d6:	e7eb      	b.n	2999b0 <_ZN9GSFailure6draw2dEPK12StateMachine+0x2c>
  2999d8:	f06d f9de 	bl	306d98 <_ZN13ScriptManager15getFailureCauseEv>
  2999dc:	0742      	lsls	r2, r0, #29
  2999de:	d526      	bpl.n	299a2e <_ZN9GSFailure6draw2dEPK12StateMachine+0xaa>
  2999e0:	4e25      	ldr	r6, [pc, #148]	(299a78 <_ZN9GSFailure6draw2dEPK12StateMachine+0xf4>)
  2999e2:	2501      	movs	r5, #1
  2999e4:	426d      	negs	r5, r5
  2999e6:	f0bc fa79 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  2999ea:	2104      	movs	r1, #4
  2999ec:	1c32      	adds	r2, r6, #0
  2999ee:	2300      	movs	r3, #0
  2999f0:	f0bb fc40 	bl	355274 <_ZN11MenuManager7setTextENS_5eTextEiPi>
  2999f4:	f0bc fa72 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  2999f8:	2300      	movs	r3, #0
  2999fa:	2105      	movs	r1, #5
  2999fc:	1c2a      	adds	r2, r5, #0
  2999fe:	f0bb fc39 	bl	355274 <_ZN11MenuManager7setTextENS_5eTextEiPi>
  299a02:	68a3      	ldr	r3, [r4, #8]
  299a04:	2b00      	cmp	r3, #0
  299a06:	db08      	blt.n	299a1a <_ZN9GSFailure6draw2dEPK12StateMachine+0x96>
  299a08:	f0bc fa68 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  299a0c:	2201      	movs	r2, #1
  299a0e:	2106      	movs	r1, #6
  299a10:	4252      	negs	r2, r2
  299a12:	2300      	movs	r3, #0
  299a14:	f0bb fc2e 	bl	355274 <_ZN11MenuManager7setTextENS_5eTextEiPi>
  299a18:	e7d9      	b.n	2999ce <_ZN9GSFailure6draw2dEPK12StateMachine+0x4a>
  299a1a:	059a      	lsls	r2, r3, #22
  299a1c:	d5f4      	bpl.n	299a08 <_ZN9GSFailure6draw2dEPK12StateMachine+0x84>
  299a1e:	f0bc fa5d 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  299a22:	2106      	movs	r1, #6
  299a24:	4a15      	ldr	r2, [pc, #84]	(299a7c <_ZN9GSFailure6draw2dEPK12StateMachine+0xf8>)
  299a26:	2300      	movs	r3, #0
  299a28:	f0bb fc24 	bl	355274 <_ZN11MenuManager7setTextENS_5eTextEiPi>
  299a2c:	e7cf      	b.n	2999ce <_ZN9GSFailure6draw2dEPK12StateMachine+0x4a>
  299a2e:	f06d f9b3 	bl	306d98 <_ZN13ScriptManager15getFailureCauseEv>
  299a32:	0783      	lsls	r3, r0, #30
  299a34:	d503      	bpl.n	299a3e <_ZN9GSFailure6draw2dEPK12StateMachine+0xba>
  299a36:	2501      	movs	r5, #1
  299a38:	426d      	negs	r5, r5
  299a3a:	4e11      	ldr	r6, [pc, #68]	(299a80 <_ZN9GSFailure6draw2dEPK12StateMachine+0xfc>)
  299a3c:	e7d3      	b.n	2999e6 <_ZN9GSFailure6draw2dEPK12StateMachine+0x62>
  299a3e:	f06d f9ab 	bl	306d98 <_ZN13ScriptManager15getFailureCauseEv>
  299a42:	06c2      	lsls	r2, r0, #27
  299a44:	d503      	bpl.n	299a4e <_ZN9GSFailure6draw2dEPK12StateMachine+0xca>
  299a46:	2501      	movs	r5, #1
  299a48:	426d      	negs	r5, r5
  299a4a:	4e0e      	ldr	r6, [pc, #56]	(299a84 <_ZN9GSFailure6draw2dEPK12StateMachine+0x100>)
  299a4c:	e7cb      	b.n	2999e6 <_ZN9GSFailure6draw2dEPK12StateMachine+0x62>
  299a4e:	f06d f9a3 	bl	306d98 <_ZN13ScriptManager15getFailureCauseEv>
  299a52:	0703      	lsls	r3, r0, #28
  299a54:	d506      	bpl.n	299a64 <_ZN9GSFailure6draw2dEPK12StateMachine+0xe0>
  299a56:	f034 f97f 	bl	2cdd58 <_ZN12StoryManager11getInstanceEv>
  299a5a:	f034 f9a9 	bl	2cddb0 <_ZNK12StoryManager18getFailureStringIDEv>
  299a5e:	4e0a      	ldr	r6, [pc, #40]	(299a88 <_ZN9GSFailure6draw2dEPK12StateMachine+0x104>)
  299a60:	1c05      	adds	r5, r0, #0
  299a62:	e7c0      	b.n	2999e6 <_ZN9GSFailure6draw2dEPK12StateMachine+0x62>
  299a64:	f034 f978 	bl	2cdd58 <_ZN12StoryManager11getInstanceEv>
  299a68:	6840      	ldr	r0, [r0, #4]
  299a6a:	f04b f973 	bl	2e4d54 <_ZNK7Mission12failureCauseEv>
  299a6e:	4e06      	ldr	r6, [pc, #24]	(299a88 <_ZN9GSFailure6draw2dEPK12StateMachine+0x104>)
  299a70:	1c05      	adds	r5, r0, #0
  299a72:	e7b8      	b.n	2999e6 <_ZN9GSFailure6draw2dEPK12StateMachine+0x62>
  299a74:	0001f3ff 	.word	0x0001f3ff
  299a78:	0000306b 	.word	0x0000306b
  299a7c:	00006001 	.word	0x00006001
  299a80:	0000306e 	.word	0x0000306e
  299a84:	0000305e 	.word	0x0000305e
  299a88:	00003057 	.word	0x00003057
