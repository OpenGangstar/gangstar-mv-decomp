/* _ZN9CarSounds17UpdateRumbleSoundEv
 * CarSounds::UpdateRumbleSound()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53660
 * Address: 0x0036aaf1  Size: 0xfc
 * Instruction mode: Thumb
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:CarSounds
 * Source file candidate: CarSounds.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53660
 * Status: analysis listing
 */

0036aaf0 <_ZN9CarSounds17UpdateRumbleSoundEv>:
  36aaf0:	b5f0      	push	{r4, r5, r6, r7, lr}
  36aaf2:	4657      	mov	r7, sl
  36aaf4:	4646      	mov	r6, r8
  36aaf6:	b4c0      	push	{r6, r7}
  36aaf8:	4b39      	ldr	r3, [pc, #228]	(36abe0 <_ZN9CarSounds17UpdateRumbleSoundEv+0xf0>)
  36aafa:	4d3a      	ldr	r5, [pc, #232]	(36abe4 <_ZN9CarSounds17UpdateRumbleSoundEv+0xf4>)
  36aafc:	b083      	sub	sp, #12
  36aafe:	5cc3      	ldrb	r3, [r0, r3]
  36ab00:	447d      	add	r5, pc
  36ab02:	1c04      	adds	r4, r0, #0
  36ab04:	2b00      	cmp	r3, #0
  36ab06:	d014      	beq.n	36ab32 <_ZN9CarSounds17UpdateRumbleSoundEv+0x42>
  36ab08:	6883      	ldr	r3, [r0, #8]
  36ab0a:	2b00      	cmp	r3, #0
  36ab0c:	dd11      	ble.n	36ab32 <_ZN9CarSounds17UpdateRumbleSoundEv+0x42>
  36ab0e:	4b36      	ldr	r3, [pc, #216]	(36abe8 <_ZN9CarSounds17UpdateRumbleSoundEv+0xf8>)
  36ab10:	58ea      	ldr	r2, [r5, r3]
  36ab12:	23d6      	movs	r3, #214
  36ab14:	25d8      	movs	r5, #216
  36ab16:	005b      	lsls	r3, r3, #1
  36ab18:	006d      	lsls	r5, r5, #1
  36ab1a:	58e0      	ldr	r0, [r4, r3]
  36ab1c:	5961      	ldr	r1, [r4, r5]
  36ab1e:	6893      	ldr	r3, [r2, #8]
  36ab20:	4798      	blx	r3
  36ab22:	2301      	movs	r3, #1
  36ab24:	425b      	negs	r3, r3
  36ab26:	5163      	str	r3, [r4, r5]
  36ab28:	b003      	add	sp, #12
  36ab2a:	bc0c      	pop	{r2, r3}
  36ab2c:	4690      	mov	r8, r2
  36ab2e:	469a      	mov	sl, r3
  36ab30:	bdf0      	pop	{r4, r5, r6, r7, pc}
  36ab32:	23e0      	movs	r3, #224
  36ab34:	005b      	lsls	r3, r3, #1
  36ab36:	69e6      	ldr	r6, [r4, #28]
  36ab38:	58e7      	ldr	r7, [r4, r3]
  36ab3a:	42be      	cmp	r6, r7
  36ab3c:	dde7      	ble.n	36ab0e <_ZN9CarSounds17UpdateRumbleSoundEv+0x1e>
  36ab3e:	23e2      	movs	r3, #226
  36ab40:	005b      	lsls	r3, r3, #1
  36ab42:	58e3      	ldr	r3, [r4, r3]
  36ab44:	429e      	cmp	r6, r3
  36ab46:	dae2      	bge.n	36ab0e <_ZN9CarSounds17UpdateRumbleSoundEv+0x1e>
  36ab48:	23da      	movs	r3, #218
  36ab4a:	005b      	lsls	r3, r3, #1
  36ab4c:	58e1      	ldr	r1, [r4, r3]
  36ab4e:	6960      	ldr	r0, [r4, #20]
  36ab50:	f714 eb1c 	blx	27f18c <_stack+0x1ff18c>
  36ab54:	23de      	movs	r3, #222
  36ab56:	005b      	lsls	r3, r3, #1
  36ab58:	58e2      	ldr	r2, [r4, r3]
  36ab5a:	4682      	mov	sl, r0
  36ab5c:	4296      	cmp	r6, r2
  36ab5e:	dd35      	ble.n	36abcc <_ZN9CarSounds17UpdateRumbleSoundEv+0xdc>
  36ab60:	23d5      	movs	r3, #213
  36ab62:	005b      	lsls	r3, r3, #1
  36ab64:	5ce3      	ldrb	r3, [r4, r3]
  36ab66:	2b00      	cmp	r3, #0
  36ab68:	d116      	bne.n	36ab98 <_ZN9CarSounds17UpdateRumbleSoundEv+0xa8>
  36ab6a:	23fe      	movs	r3, #254
  36ab6c:	059b      	lsls	r3, r3, #22
  36ab6e:	4698      	mov	r8, r3
  36ab70:	4b1d      	ldr	r3, [pc, #116]	(36abe8 <_ZN9CarSounds17UpdateRumbleSoundEv+0xf8>)
  36ab72:	27d8      	movs	r7, #216
  36ab74:	007f      	lsls	r7, r7, #1
  36ab76:	58ee      	ldr	r6, [r5, r3]
  36ab78:	25d6      	movs	r5, #214
  36ab7a:	006d      	lsls	r5, r5, #1
  36ab7c:	5960      	ldr	r0, [r4, r5]
  36ab7e:	59e1      	ldr	r1, [r4, r7]
  36ab80:	6833      	ldr	r3, [r6, #0]
  36ab82:	4798      	blx	r3
  36ab84:	2800      	cmp	r0, #0
  36ab86:	d116      	bne.n	36abb6 <_ZN9CarSounds17UpdateRumbleSoundEv+0xc6>
  36ab88:	5960      	ldr	r0, [r4, r5]
  36ab8a:	2101      	movs	r1, #1
  36ab8c:	6875      	ldr	r5, [r6, #4]
  36ab8e:	4652      	mov	r2, sl
  36ab90:	4643      	mov	r3, r8
  36ab92:	47a8      	blx	r5
  36ab94:	51e0      	str	r0, [r4, r7]
  36ab96:	e7c7      	b.n	36ab28 <_ZN9CarSounds17UpdateRumbleSoundEv+0x38>
  36ab98:	69e0      	ldr	r0, [r4, #28]
  36ab9a:	f714 e8fa 	blx	27ed90 <_stack+0x1fed90>
  36ab9e:	23dc      	movs	r3, #220
  36aba0:	005b      	lsls	r3, r3, #1
  36aba2:	1c06      	adds	r6, r0, #0
  36aba4:	58e0      	ldr	r0, [r4, r3]
  36aba6:	f714 e8f4 	blx	27ed90 <_stack+0x1fed90>
  36abaa:	1c01      	adds	r1, r0, #0
  36abac:	1c30      	adds	r0, r6, #0
  36abae:	f714 ea82 	blx	27f0b4 <_stack+0x1ff0b4>
  36abb2:	4680      	mov	r8, r0
  36abb4:	e7dc      	b.n	36ab70 <_ZN9CarSounds17UpdateRumbleSoundEv+0x80>
  36abb6:	5960      	ldr	r0, [r4, r5]
  36abb8:	59e1      	ldr	r1, [r4, r7]
  36abba:	6933      	ldr	r3, [r6, #16]
  36abbc:	4652      	mov	r2, sl
  36abbe:	4798      	blx	r3
  36abc0:	5960      	ldr	r0, [r4, r5]
  36abc2:	59e1      	ldr	r1, [r4, r7]
  36abc4:	68f3      	ldr	r3, [r6, #12]
  36abc6:	4642      	mov	r2, r8
  36abc8:	4798      	blx	r3
  36abca:	e7ad      	b.n	36ab28 <_ZN9CarSounds17UpdateRumbleSoundEv+0x38>
  36abcc:	2300      	movs	r3, #0
  36abce:	9300      	str	r3, [sp, #0]
  36abd0:	9001      	str	r0, [sp, #4]
  36abd2:	1c39      	adds	r1, r7, #0
  36abd4:	1c20      	adds	r0, r4, #0
  36abd6:	1c33      	adds	r3, r6, #0
  36abd8:	f7ff fc1c 	bl	36a414 <_ZN9CarSounds17InterpolateLinearEiiiff>
  36abdc:	4682      	mov	sl, r0
  36abde:	e7bf      	b.n	36ab60 <_ZN9CarSounds17UpdateRumbleSoundEv+0x70>
  36abe0:	000001a9 	.word	0x000001a9
  36abe4:	00309084 	.word	0x00309084
  36abe8:	00002e68 	.word	0x00002e68
