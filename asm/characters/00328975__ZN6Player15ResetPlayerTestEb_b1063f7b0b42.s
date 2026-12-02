/* _ZN6Player15ResetPlayerTestEb
 * Player::ResetPlayerTest(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63575
 * Address: 0x00328975  Size: 0x4a
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player
 * Source file candidate: Player.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63575
 * Status: analysis listing
 */

00328974 <_ZN6Player15ResetPlayerTestEb>:
  328974:	b570      	push	{r4, r5, r6, lr}
  328976:	6842      	ldr	r2, [r0, #4]
  328978:	2394      	movs	r3, #148
  32897a:	b088      	sub	sp, #32
  32897c:	005b      	lsls	r3, r3, #1
  32897e:	26fe      	movs	r6, #254
  328980:	58d3      	ldr	r3, [r2, r3]
  328982:	a905      	add	r1, sp, #20
  328984:	1d04      	adds	r4, r0, #4
  328986:	2200      	movs	r2, #0
  328988:	05b6      	lsls	r6, r6, #22
  32898a:	604e      	str	r6, [r1, #4]
  32898c:	1c05      	adds	r5, r0, #0
  32898e:	9205      	str	r2, [sp, #20]
  328990:	608a      	str	r2, [r1, #8]
  328992:	1c20      	adds	r0, r4, #0
  328994:	4798      	blx	r3
  328996:	2106      	movs	r1, #6
  328998:	686a      	ldr	r2, [r5, #4]
  32899a:	9100      	str	r1, [sp, #0]
  32899c:	217d      	movs	r1, #125
  32899e:	9101      	str	r1, [sp, #4]
  3289a0:	23c4      	movs	r3, #196
  3289a2:	2100      	movs	r1, #0
  3289a4:	9102      	str	r1, [sp, #8]
  3289a6:	005b      	lsls	r3, r3, #1
  3289a8:	58d5      	ldr	r5, [r2, r3]
  3289aa:	2153      	movs	r1, #83
  3289ac:	1c32      	adds	r2, r6, #0
  3289ae:	2300      	movs	r3, #0
  3289b0:	1c20      	adds	r0, r4, #0
  3289b2:	47a8      	blx	r5
  3289b4:	1c20      	adds	r0, r4, #0
  3289b6:	f7e8 f885 	bl	310ac4 <_ZN9Character15resetCollisionsEv>
  3289ba:	b008      	add	sp, #32
  3289bc:	bd70      	pop	{r4, r5, r6, pc}
