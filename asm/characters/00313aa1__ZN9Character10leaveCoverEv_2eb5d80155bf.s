/* _ZN9Character10leaveCoverEv
 * Character::leaveCover()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70199
 * Address: 0x00313aa1  Size: 0xa0
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70199
 * Status: analysis listing
 */

00313aa0 <_ZN9Character10leaveCoverEv>:
  313aa0:	b570      	push	{r4, r5, r6, lr}
  313aa2:	4b22      	ldr	r3, [pc, #136]	(313b2c <_ZN9Character10leaveCoverEv+0x8c>)
  313aa4:	1c04      	adds	r4, r0, #0
  313aa6:	58c3      	ldr	r3, [r0, r3]
  313aa8:	2b00      	cmp	r3, #0
  313aaa:	d100      	bne.n	313aae <_ZN9Character10leaveCoverEv+0xe>
  313aac:	bd70      	pop	{r4, r5, r6, pc}
  313aae:	6802      	ldr	r2, [r0, #0]
  313ab0:	2398      	movs	r3, #152
  313ab2:	005b      	lsls	r3, r3, #1
  313ab4:	58d3      	ldr	r3, [r2, r3]
  313ab6:	4798      	blx	r3
  313ab8:	4b1d      	ldr	r3, [pc, #116]	(313b30 <_ZN9Character10leaveCoverEv+0x90>)
  313aba:	5ce3      	ldrb	r3, [r4, r3]
  313abc:	2b00      	cmp	r3, #0
  313abe:	d12e      	bne.n	313b1e <_ZN9Character10leaveCoverEv+0x7e>
  313ac0:	2100      	movs	r1, #0
  313ac2:	2201      	movs	r2, #1
  313ac4:	1c20      	adds	r0, r4, #0
  313ac6:	f7fb f9d3 	bl	30ee70 <_ZN9Character16setMoveAnimationEfb>
  313aca:	4b18      	ldr	r3, [pc, #96]	(313b2c <_ZN9Character10leaveCoverEv+0x8c>)
  313acc:	2500      	movs	r5, #0
  313ace:	50e5      	str	r5, [r4, r3]
  313ad0:	4b18      	ldr	r3, [pc, #96]	(313b34 <_ZN9Character10leaveCoverEv+0x94>)
  313ad2:	54e5      	strb	r5, [r4, r3]
  313ad4:	f78b fbba 	bl	29f24c <_ZN16AnimationManager11getInstanceEv>
  313ad8:	6822      	ldr	r2, [r4, #0]
  313ada:	239e      	movs	r3, #158
  313adc:	005b      	lsls	r3, r3, #1
  313ade:	58d3      	ldr	r3, [r2, r3]
  313ae0:	1c06      	adds	r6, r0, #0
  313ae2:	1c20      	adds	r0, r4, #0
  313ae4:	4798      	blx	r3
  313ae6:	1c21      	adds	r1, r4, #0
  313ae8:	1c02      	adds	r2, r0, #0
  313aea:	1c30      	adds	r0, r6, #0
  313aec:	f01c f9f6 	bl	32fedc <_ZNK16AnimationManager17getCombatAnimListER9CharacterRK6Weapon>
  313af0:	1c20      	adds	r0, r4, #0
  313af2:	2100      	movs	r1, #0
  313af4:	2201      	movs	r2, #1
  313af6:	f7fb f9bb 	bl	30ee70 <_ZN9Character16setMoveAnimationEfb>
  313afa:	23f5      	movs	r3, #245
  313afc:	009b      	lsls	r3, r3, #2
  313afe:	5ce3      	ldrb	r3, [r4, r3]
  313b00:	2b00      	cmp	r3, #0
  313b02:	d007      	beq.n	313b14 <_ZN9Character10leaveCoverEv+0x74>
  313b04:	4b0c      	ldr	r3, [pc, #48]	(313b38 <_ZN9Character10leaveCoverEv+0x98>)
  313b06:	58e3      	ldr	r3, [r4, r3]
  313b08:	2b00      	cmp	r3, #0
  313b0a:	d003      	beq.n	313b14 <_ZN9Character10leaveCoverEv+0x74>
  313b0c:	68da      	ldr	r2, [r3, #12]
  313b0e:	2390      	movs	r3, #144
  313b10:	58d3      	ldr	r3, [r2, r3]
  313b12:	751d      	strb	r5, [r3, #20]
  313b14:	23f5      	movs	r3, #245
  313b16:	009b      	lsls	r3, r3, #2
  313b18:	2200      	movs	r2, #0
  313b1a:	54e2      	strb	r2, [r4, r3]
  313b1c:	e7c6      	b.n	313aac <_ZN9Character10leaveCoverEv+0xc>
  313b1e:	22fe      	movs	r2, #254
  313b20:	1c20      	adds	r0, r4, #0
  313b22:	4906      	ldr	r1, [pc, #24]	(313b3c <_ZN9Character10leaveCoverEv+0x9c>)
  313b24:	0592      	lsls	r2, r2, #22
  313b26:	f7ff ff55 	bl	3139d4 <_ZN9Character6rotateEff>
  313b2a:	e7c9      	b.n	313ac0 <_ZN9Character10leaveCoverEv+0x20>
  313b2c:	00000484 	.word	0x00000484
  313b30:	000003d6 	.word	0x000003d6
  313b34:	000006ad 	.word	0x000006ad
  313b38:	0000042c 	.word	0x0000042c
  313b3c:	43340000 	.word	0x43340000
