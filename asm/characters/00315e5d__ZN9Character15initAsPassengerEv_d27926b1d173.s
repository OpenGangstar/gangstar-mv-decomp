/* _ZN9Character15initAsPassengerEv
 * Character::initAsPassenger()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62961
 * Address: 0x00315e5d  Size: 0xc0
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62961
 * Status: analysis listing
 */

00315e5c <_ZN9Character15initAsPassengerEv>:
  315e5c:	b5f0      	push	{r4, r5, r6, r7, lr}
  315e5e:	25ab      	movs	r5, #171
  315e60:	1c04      	adds	r4, r0, #0
  315e62:	b085      	sub	sp, #20
  315e64:	00ed      	lsls	r5, r5, #3
  315e66:	f789 f9f1 	bl	29f24c <_ZN16AnimationManager11getInstanceEv>
  315e6a:	5962      	ldr	r2, [r4, r5]
  315e6c:	1c21      	adds	r1, r4, #0
  315e6e:	f01a f887 	bl	32ff80 <_ZNK16AnimationManager18getDrivingAnimListER9CharacterRK7Vehicle>
  315e72:	6821      	ldr	r1, [r4, #0]
  315e74:	2206      	movs	r2, #6
  315e76:	9200      	str	r2, [sp, #0]
  315e78:	23c4      	movs	r3, #196
  315e7a:	2200      	movs	r2, #0
  315e7c:	9201      	str	r2, [sp, #4]
  315e7e:	9202      	str	r2, [sp, #8]
  315e80:	005b      	lsls	r3, r3, #1
  315e82:	22fe      	movs	r2, #254
  315e84:	58ce      	ldr	r6, [r1, r3]
  315e86:	0592      	lsls	r2, r2, #22
  315e88:	219d      	movs	r1, #157
  315e8a:	2300      	movs	r3, #0
  315e8c:	1c20      	adds	r0, r4, #0
  315e8e:	47b0      	blx	r6
  315e90:	4e1e      	ldr	r6, [pc, #120]	(315f0c <_ZN9Character15initAsPassengerEv+0xb0>)
  315e92:	4a1f      	ldr	r2, [pc, #124]	(315f10 <_ZN9Character15initAsPassengerEv+0xb4>)
  315e94:	2702      	movs	r7, #2
  315e96:	59a3      	ldr	r3, [r4, r6]
  315e98:	1c20      	adds	r0, r4, #0
  315e9a:	2100      	movs	r1, #0
  315e9c:	401a      	ands	r2, r3
  315e9e:	2380      	movs	r3, #128
  315ea0:	041b      	lsls	r3, r3, #16
  315ea2:	4313      	orrs	r3, r2
  315ea4:	51a3      	str	r3, [r4, r6]
  315ea6:	23ce      	movs	r3, #206
  315ea8:	00db      	lsls	r3, r3, #3
  315eaa:	50e7      	str	r7, [r4, r3]
  315eac:	6823      	ldr	r3, [r4, #0]
  315eae:	69db      	ldr	r3, [r3, #28]
  315eb0:	4798      	blx	r3
  315eb2:	238c      	movs	r3, #140
  315eb4:	00db      	lsls	r3, r3, #3
  315eb6:	58e2      	ldr	r2, [r4, r3]
  315eb8:	1c20      	adds	r0, r4, #0
  315eba:	43ba      	bics	r2, r7
  315ebc:	50e2      	str	r2, [r4, r3]
  315ebe:	59a2      	ldr	r2, [r4, r6]
  315ec0:	2380      	movs	r3, #128
  315ec2:	049b      	lsls	r3, r3, #18
  315ec4:	4313      	orrs	r3, r2
  315ec6:	51a3      	str	r3, [r4, r6]
  315ec8:	f7fa fe60 	bl	310b8c <_ZN9Character16removeCollisionsEv>
  315ecc:	5960      	ldr	r0, [r4, r5]
  315ece:	4b11      	ldr	r3, [pc, #68]	(315f14 <_ZN9Character15initAsPassengerEv+0xb8>)
  315ed0:	5cc3      	ldrb	r3, [r0, r3]
  315ed2:	2b00      	cmp	r3, #0
  315ed4:	d116      	bne.n	315f04 <_ZN9Character15initAsPassengerEv+0xa8>
  315ed6:	1c20      	adds	r0, r4, #0
  315ed8:	f7fa fe58 	bl	310b8c <_ZN9Character16removeCollisionsEv>
  315edc:	23ab      	movs	r3, #171
  315ede:	00db      	lsls	r3, r3, #3
  315ee0:	58e2      	ldr	r2, [r4, r3]
  315ee2:	23ac      	movs	r3, #172
  315ee4:	005b      	lsls	r3, r3, #1
  315ee6:	58d3      	ldr	r3, [r2, r3]
  315ee8:	2b00      	cmp	r3, #0
  315eea:	d006      	beq.n	315efa <_ZN9Character15initAsPassengerEv+0x9e>
  315eec:	23ae      	movs	r3, #174
  315eee:	005b      	lsls	r3, r3, #1
  315ef0:	58d1      	ldr	r1, [r2, r3]
  315ef2:	1c20      	adds	r0, r4, #0
  315ef4:	6922      	ldr	r2, [r4, #16]
  315ef6:	f7ff fcdb 	bl	3158b0 <_ZN9Character33reparentNodeAndInheritOrientationEPN6glitch5scene10ISceneNodeES3_>
  315efa:	4b07      	ldr	r3, [pc, #28]	(315f18 <_ZN9Character15initAsPassengerEv+0xbc>)
  315efc:	2201      	movs	r2, #1
  315efe:	b005      	add	sp, #20
  315f00:	54e2      	strb	r2, [r4, r3]
  315f02:	bdf0      	pop	{r4, r5, r6, r7, pc}
  315f04:	f031 ff5e 	bl	347dc4 <_ZN7Vehicle8mobilizeEv>
  315f08:	e7e5      	b.n	315ed6 <_ZN9Character15initAsPassengerEv+0x7a>
  315f0a:	46c0      	nop			(mov r8, r8)
  315f0c:	00000584 	.word	0x00000584
  315f10:	ffbfffff 	.word	0xffbfffff
  315f14:	000003fb 	.word	0x000003fb
  315f18:	00000453 	.word	0x00000453
