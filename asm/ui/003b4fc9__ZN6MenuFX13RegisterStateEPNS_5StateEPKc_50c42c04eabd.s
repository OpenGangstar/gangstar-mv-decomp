/* _ZN6MenuFX13RegisterStateEPNS_5StateEPKc
 * MenuFX::RegisterState(MenuFX::State*, char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68749
 * Address: 0x003b4fc9  Size: 0x80
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MenuFX
 * Source file candidate: menufx.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68749
 * Status: analysis listing
 */

003b4fc8 <_ZN6MenuFX13RegisterStateEPNS_5StateEPKc>:
  3b4fc8:	b5f0      	push	{r4, r5, r6, r7, lr}
  3b4fca:	4647      	mov	r7, r8
  3b4fcc:	b480      	push	{r7}
  3b4fce:	1c0d      	adds	r5, r1, #0
  3b4fd0:	2384      	movs	r3, #132
  3b4fd2:	6068      	str	r0, [r5, #4]
  3b4fd4:	005b      	lsls	r3, r3, #1
  3b4fd6:	58c3      	ldr	r3, [r0, r3]
  3b4fd8:	1c04      	adds	r4, r0, #0
  3b4fda:	1c16      	adds	r6, r2, #0
  3b4fdc:	1c1f      	adds	r7, r3, #0
  3b4fde:	3701      	adds	r7, #1
  3b4fe0:	4698      	mov	r8, r3
  3b4fe2:	2f00      	cmp	r7, #0
  3b4fe4:	d004      	beq.n	3b4ff0 <_ZN6MenuFX13RegisterStateEPNS_5StateEPKc+0x28>
  3b4fe6:	2386      	movs	r3, #134
  3b4fe8:	005b      	lsls	r3, r3, #1
  3b4fea:	58c3      	ldr	r3, [r0, r3]
  3b4fec:	429f      	cmp	r7, r3
  3b4fee:	dc24      	bgt.n	3b503a <_ZN6MenuFX13RegisterStateEPNS_5StateEPKc+0x72>
  3b4ff0:	4643      	mov	r3, r8
  3b4ff2:	0099      	lsls	r1, r3, #2
  3b4ff4:	2382      	movs	r3, #130
  3b4ff6:	005b      	lsls	r3, r3, #1
  3b4ff8:	58e2      	ldr	r2, [r4, r3]
  3b4ffa:	2000      	movs	r0, #0
  3b4ffc:	5050      	str	r0, [r2, r1]
  3b4ffe:	58e3      	ldr	r3, [r4, r3]
  3b5000:	2284      	movs	r2, #132
  3b5002:	0052      	lsls	r2, r2, #1
  3b5004:	50a7      	str	r7, [r4, r2]
  3b5006:	505d      	str	r5, [r3, r1]
  3b5008:	2e00      	cmp	r6, #0
  3b500a:	d013      	beq.n	3b5034 <_ZN6MenuFX13RegisterStateEPNS_5StateEPKc+0x6c>
  3b500c:	1c31      	adds	r1, r6, #0
  3b500e:	1c20      	adds	r0, r4, #0
  3b5010:	f7fc fc2e 	bl	3b1870 <_ZN8RenderFX4FindEPKc>
  3b5014:	1c04      	adds	r4, r0, #0
  3b5016:	1c28      	adds	r0, r5, #0
  3b5018:	1c21      	adds	r1, r4, #0
  3b501a:	3048      	adds	r0, #72
  3b501c:	f7c3 feec 	bl	378df8 <_ZN7gameswf8weak_ptrINS_9characterEEaSEPS1_>
  3b5020:	2200      	movs	r2, #0
  3b5022:	23ab      	movs	r3, #171
  3b5024:	54e2      	strb	r2, [r4, r3]
  3b5026:	682b      	ldr	r3, [r5, #0]
  3b5028:	1c28      	adds	r0, r5, #0
  3b502a:	689b      	ldr	r3, [r3, #8]
  3b502c:	4798      	blx	r3
  3b502e:	bc04      	pop	{r2}
  3b5030:	4690      	mov	r8, r2
  3b5032:	bdf0      	pop	{r4, r5, r6, r7, pc}
  3b5034:	1c2e      	adds	r6, r5, #0
  3b5036:	3608      	adds	r6, #8
  3b5038:	e7e8      	b.n	3b500c <_ZN6MenuFX13RegisterStateEPNS_5StateEPKc+0x44>
  3b503a:	1079      	asrs	r1, r7, #1
  3b503c:	3005      	adds	r0, #5
  3b503e:	30ff      	adds	r0, #255
  3b5040:	19c9      	adds	r1, r1, r7
  3b5042:	f7fb fdd9 	bl	3b0bf8 <_ZN7gameswf5arrayIPN6MenuFX5StateEE7reserveEi>
  3b5046:	e7d3      	b.n	3b4ff0 <_ZN6MenuFX13RegisterStateEPNS_5StateEPKc+0x28>
