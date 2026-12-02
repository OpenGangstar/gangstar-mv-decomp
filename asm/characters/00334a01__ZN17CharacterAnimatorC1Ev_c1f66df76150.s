/* _ZN17CharacterAnimatorC1Ev
 * CharacterAnimator::CharacterAnimator()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47591
 * Address: 0x00334a01  Size: 0x1c0
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:CharacterAnimator
 * Source file candidate: CharacterAnimator.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47591
 * Status: analysis listing
 */

00334a00 <_ZN17CharacterAnimatorC1Ev>:
  334a00:	b570      	push	{r4, r5, r6, lr}
  334a02:	4b67      	ldr	r3, [pc, #412]	(334ba0 <_ZN17CharacterAnimatorC1Ev+0x1a0>)
  334a04:	4a67      	ldr	r2, [pc, #412]	(334ba4 <_ZN17CharacterAnimatorC1Ev+0x1a4>)
  334a06:	21b8      	movs	r1, #184
  334a08:	447b      	add	r3, pc
  334a0a:	589a      	ldr	r2, [r3, r2]
  334a0c:	2300      	movs	r3, #0
  334a0e:	0089      	lsls	r1, r1, #2
  334a10:	3208      	adds	r2, #8
  334a12:	6002      	str	r2, [r0, #0]
  334a14:	22af      	movs	r2, #175
  334a16:	0092      	lsls	r2, r2, #2
  334a18:	5083      	str	r3, [r0, r2]
  334a1a:	22b0      	movs	r2, #176
  334a1c:	0092      	lsls	r2, r2, #2
  334a1e:	5083      	str	r3, [r0, r2]
  334a20:	22b1      	movs	r2, #177
  334a22:	0092      	lsls	r2, r2, #2
  334a24:	5083      	str	r3, [r0, r2]
  334a26:	22b4      	movs	r2, #180
  334a28:	0092      	lsls	r2, r2, #2
  334a2a:	5083      	str	r3, [r0, r2]
  334a2c:	22b5      	movs	r2, #181
  334a2e:	0092      	lsls	r2, r2, #2
  334a30:	5083      	str	r3, [r0, r2]
  334a32:	22b6      	movs	r2, #182
  334a34:	0092      	lsls	r2, r2, #2
  334a36:	5483      	strb	r3, [r0, r2]
  334a38:	4a5b      	ldr	r2, [pc, #364]	(334ba8 <_ZN17CharacterAnimatorC1Ev+0x1a8>)
  334a3a:	24b9      	movs	r4, #185
  334a3c:	00a4      	lsls	r4, r4, #2
  334a3e:	5483      	strb	r3, [r0, r2]
  334a40:	3201      	adds	r2, #1
  334a42:	5483      	strb	r3, [r0, r2]
  334a44:	22b7      	movs	r2, #183
  334a46:	0092      	lsls	r2, r2, #2
  334a48:	5083      	str	r3, [r0, r2]
  334a4a:	2201      	movs	r2, #1
  334a4c:	4252      	negs	r2, r2
  334a4e:	5042      	str	r2, [r0, r1]
  334a50:	217d      	movs	r1, #125
  334a52:	5101      	str	r1, [r0, r4]
  334a54:	25ba      	movs	r5, #186
  334a56:	24fe      	movs	r4, #254
  334a58:	05a4      	lsls	r4, r4, #22
  334a5a:	00ad      	lsls	r5, r5, #2
  334a5c:	5144      	str	r4, [r0, r5]
  334a5e:	25bb      	movs	r5, #187
  334a60:	00ad      	lsls	r5, r5, #2
  334a62:	5142      	str	r2, [r0, r5]
  334a64:	25bc      	movs	r5, #188
  334a66:	00ad      	lsls	r5, r5, #2
  334a68:	5142      	str	r2, [r0, r5]
  334a6a:	25bd      	movs	r5, #189
  334a6c:	00ad      	lsls	r5, r5, #2
  334a6e:	5143      	str	r3, [r0, r5]
  334a70:	25be      	movs	r5, #190
  334a72:	00ad      	lsls	r5, r5, #2
  334a74:	5543      	strb	r3, [r0, r5]
  334a76:	4d4d      	ldr	r5, [pc, #308]	(334bac <_ZN17CharacterAnimatorC1Ev+0x1ac>)
  334a78:	26c9      	movs	r6, #201
  334a7a:	00b6      	lsls	r6, r6, #2
  334a7c:	5543      	strb	r3, [r0, r5]
  334a7e:	3501      	adds	r5, #1
  334a80:	5543      	strb	r3, [r0, r5]
  334a82:	25bf      	movs	r5, #191
  334a84:	00ad      	lsls	r5, r5, #2
  334a86:	5143      	str	r3, [r0, r5]
  334a88:	25c0      	movs	r5, #192
  334a8a:	00ad      	lsls	r5, r5, #2
  334a8c:	5142      	str	r2, [r0, r5]
  334a8e:	25c1      	movs	r5, #193
  334a90:	00ad      	lsls	r5, r5, #2
  334a92:	5141      	str	r1, [r0, r5]
  334a94:	25c2      	movs	r5, #194
  334a96:	00ad      	lsls	r5, r5, #2
  334a98:	5144      	str	r4, [r0, r5]
  334a9a:	25c3      	movs	r5, #195
  334a9c:	00ad      	lsls	r5, r5, #2
  334a9e:	5142      	str	r2, [r0, r5]
  334aa0:	25c4      	movs	r5, #196
  334aa2:	00ad      	lsls	r5, r5, #2
  334aa4:	5142      	str	r2, [r0, r5]
  334aa6:	25c5      	movs	r5, #197
  334aa8:	00ad      	lsls	r5, r5, #2
  334aaa:	5143      	str	r3, [r0, r5]
  334aac:	25c6      	movs	r5, #198
  334aae:	00ad      	lsls	r5, r5, #2
  334ab0:	5543      	strb	r3, [r0, r5]
  334ab2:	4d3f      	ldr	r5, [pc, #252]	(334bb0 <_ZN17CharacterAnimatorC1Ev+0x1b0>)
  334ab4:	5181      	str	r1, [r0, r6]
  334ab6:	26ca      	movs	r6, #202
  334ab8:	5543      	strb	r3, [r0, r5]
  334aba:	00b6      	lsls	r6, r6, #2
  334abc:	3501      	adds	r5, #1
  334abe:	5543      	strb	r3, [r0, r5]
  334ac0:	5184      	str	r4, [r0, r6]
  334ac2:	25c7      	movs	r5, #199
  334ac4:	26cb      	movs	r6, #203
  334ac6:	00ad      	lsls	r5, r5, #2
  334ac8:	00b6      	lsls	r6, r6, #2
  334aca:	5143      	str	r3, [r0, r5]
  334acc:	5182      	str	r2, [r0, r6]
  334ace:	26cc      	movs	r6, #204
  334ad0:	00b6      	lsls	r6, r6, #2
  334ad2:	5182      	str	r2, [r0, r6]
  334ad4:	26cd      	movs	r6, #205
  334ad6:	00b6      	lsls	r6, r6, #2
  334ad8:	5183      	str	r3, [r0, r6]
  334ada:	26ce      	movs	r6, #206
  334adc:	00b6      	lsls	r6, r6, #2
  334ade:	5583      	strb	r3, [r0, r6]
  334ae0:	4e34      	ldr	r6, [pc, #208]	(334bb4 <_ZN17CharacterAnimatorC1Ev+0x1b4>)
  334ae2:	25c8      	movs	r5, #200
  334ae4:	00ad      	lsls	r5, r5, #2
  334ae6:	5583      	strb	r3, [r0, r6]
  334ae8:	3601      	adds	r6, #1
  334aea:	5583      	strb	r3, [r0, r6]
  334aec:	26cf      	movs	r6, #207
  334aee:	00b6      	lsls	r6, r6, #2
  334af0:	5183      	str	r3, [r0, r6]
  334af2:	26d0      	movs	r6, #208
  334af4:	00b6      	lsls	r6, r6, #2
  334af6:	5182      	str	r2, [r0, r6]
  334af8:	26d1      	movs	r6, #209
  334afa:	00b6      	lsls	r6, r6, #2
  334afc:	5181      	str	r1, [r0, r6]
  334afe:	26d2      	movs	r6, #210
  334b00:	00b6      	lsls	r6, r6, #2
  334b02:	5184      	str	r4, [r0, r6]
  334b04:	26d3      	movs	r6, #211
  334b06:	00b6      	lsls	r6, r6, #2
  334b08:	5182      	str	r2, [r0, r6]
  334b0a:	26d4      	movs	r6, #212
  334b0c:	00b6      	lsls	r6, r6, #2
  334b0e:	5182      	str	r2, [r0, r6]
  334b10:	26d5      	movs	r6, #213
  334b12:	00b6      	lsls	r6, r6, #2
  334b14:	5183      	str	r3, [r0, r6]
  334b16:	26d6      	movs	r6, #214
  334b18:	00b6      	lsls	r6, r6, #2
  334b1a:	5583      	strb	r3, [r0, r6]
  334b1c:	4e26      	ldr	r6, [pc, #152]	(334bb8 <_ZN17CharacterAnimatorC1Ev+0x1b8>)
  334b1e:	5583      	strb	r3, [r0, r6]
  334b20:	3601      	adds	r6, #1
  334b22:	5583      	strb	r3, [r0, r6]
  334b24:	26d7      	movs	r6, #215
  334b26:	00b6      	lsls	r6, r6, #2
  334b28:	5183      	str	r3, [r0, r6]
  334b2a:	26d8      	movs	r6, #216
  334b2c:	00b6      	lsls	r6, r6, #2
  334b2e:	5182      	str	r2, [r0, r6]
  334b30:	26d9      	movs	r6, #217
  334b32:	00b6      	lsls	r6, r6, #2
  334b34:	5181      	str	r1, [r0, r6]
  334b36:	26da      	movs	r6, #218
  334b38:	00b6      	lsls	r6, r6, #2
  334b3a:	5184      	str	r4, [r0, r6]
  334b3c:	26db      	movs	r6, #219
  334b3e:	00b6      	lsls	r6, r6, #2
  334b40:	5182      	str	r2, [r0, r6]
  334b42:	26dc      	movs	r6, #220
  334b44:	00b6      	lsls	r6, r6, #2
  334b46:	5182      	str	r2, [r0, r6]
  334b48:	22dd      	movs	r2, #221
  334b4a:	0092      	lsls	r2, r2, #2
  334b4c:	5083      	str	r3, [r0, r2]
  334b4e:	22de      	movs	r2, #222
  334b50:	0092      	lsls	r2, r2, #2
  334b52:	5083      	str	r3, [r0, r2]
  334b54:	22df      	movs	r2, #223
  334b56:	0092      	lsls	r2, r2, #2
  334b58:	5483      	strb	r3, [r0, r2]
  334b5a:	4a18      	ldr	r2, [pc, #96]	(334bbc <_ZN17CharacterAnimatorC1Ev+0x1bc>)
  334b5c:	5483      	strb	r3, [r0, r2]
  334b5e:	23e0      	movs	r3, #224
  334b60:	009b      	lsls	r3, r3, #2
  334b62:	50c4      	str	r4, [r0, r3]
  334b64:	23e1      	movs	r3, #225
  334b66:	009b      	lsls	r3, r3, #2
  334b68:	2201      	movs	r2, #1
  334b6a:	54c2      	strb	r2, [r0, r3]
  334b6c:	23e2      	movs	r3, #226
  334b6e:	009b      	lsls	r3, r3, #2
  334b70:	22e3      	movs	r2, #227
  334b72:	50c1      	str	r1, [r0, r3]
  334b74:	0092      	lsls	r2, r2, #2
  334b76:	2300      	movs	r3, #0
  334b78:	5083      	str	r3, [r0, r2]
  334b7a:	22e4      	movs	r2, #228
  334b7c:	0092      	lsls	r2, r2, #2
  334b7e:	5083      	str	r3, [r0, r2]
  334b80:	22e5      	movs	r2, #229
  334b82:	0092      	lsls	r2, r2, #2
  334b84:	5083      	str	r3, [r0, r2]
  334b86:	22e6      	movs	r2, #230
  334b88:	0092      	lsls	r2, r2, #2
  334b8a:	5083      	str	r3, [r0, r2]
  334b8c:	22e7      	movs	r2, #231
  334b8e:	0092      	lsls	r2, r2, #2
  334b90:	5083      	str	r3, [r0, r2]
  334b92:	22e8      	movs	r2, #232
  334b94:	0092      	lsls	r2, r2, #2
  334b96:	5083      	str	r3, [r0, r2]
  334b98:	2302      	movs	r3, #2
  334b9a:	425b      	negs	r3, r3
  334b9c:	5143      	str	r3, [r0, r5]
  334b9e:	bd70      	pop	{r4, r5, r6, pc}
  334ba0:	0033f17c 	.word	0x0033f17c
  334ba4:	00001e54 	.word	0x00001e54
  334ba8:	000002d9 	.word	0x000002d9
  334bac:	000002f9 	.word	0x000002f9
  334bb0:	00000319 	.word	0x00000319
  334bb4:	00000339 	.word	0x00000339
  334bb8:	00000359 	.word	0x00000359
  334bbc:	0000037d 	.word	0x0000037d
