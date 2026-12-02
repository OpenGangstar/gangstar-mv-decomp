/* _ZN9Character5getUpEv
 * Character::getUp()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47544
 * Address: 0x00310b21  Size: 0x6c
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47544
 * Status: analysis listing
 */

00310b20 <_ZN9Character5getUpEv>:
  310b20:	b570      	push	{r4, r5, r6, lr}
  310b22:	1c04      	adds	r4, r0, #0
  310b24:	b084      	sub	sp, #16
  310b26:	1c25      	adds	r5, r4, #0
  310b28:	f78e fb90 	bl	29f24c <_ZN16AnimationManager11getInstanceEv>
  310b2c:	352c      	adds	r5, #44
  310b2e:	234b      	movs	r3, #75
  310b30:	1c29      	adds	r1, r5, #0
  310b32:	2267      	movs	r2, #103
  310b34:	9300      	str	r3, [sp, #0]
  310b36:	1c2b      	adds	r3, r5, #0
  310b38:	f01f f97e 	bl	32fe38 <_ZNK16AnimationManager15switchAnimationERN4Data12AnimationSetEiRKS1_i>
  310b3c:	f78e fb86 	bl	29f24c <_ZN16AnimationManager11getInstanceEv>
  310b40:	1c29      	adds	r1, r5, #0
  310b42:	2267      	movs	r2, #103
  310b44:	f01f f95c 	bl	32fe00 <_ZNK16AnimationManager12getAnimationERKN4Data12AnimationSetEi>
  310b48:	2800      	cmp	r0, #0
  310b4a:	dd14      	ble.n	310b76 <_ZN9Character5getUpEv+0x56>
  310b4c:	6822      	ldr	r2, [r4, #0]
  310b4e:	2106      	movs	r1, #6
  310b50:	9100      	str	r1, [sp, #0]
  310b52:	2500      	movs	r5, #0
  310b54:	217d      	movs	r1, #125
  310b56:	23c4      	movs	r3, #196
  310b58:	9101      	str	r1, [sp, #4]
  310b5a:	005b      	lsls	r3, r3, #1
  310b5c:	9502      	str	r5, [sp, #8]
  310b5e:	58d6      	ldr	r6, [r2, r3]
  310b60:	22fe      	movs	r2, #254
  310b62:	0592      	lsls	r2, r2, #22
  310b64:	2300      	movs	r3, #0
  310b66:	1c20      	adds	r0, r4, #0
  310b68:	2167      	movs	r1, #103
  310b6a:	47b0      	blx	r6
  310b6c:	4b06      	ldr	r3, [pc, #24]	(310b88 <_ZN9Character5getUpEv+0x68>)
  310b6e:	2201      	movs	r2, #1
  310b70:	50e5      	str	r5, [r4, r3]
  310b72:	3b03      	subs	r3, #3
  310b74:	54e2      	strb	r2, [r4, r3]
  310b76:	1c20      	adds	r0, r4, #0
  310b78:	f7ff ffa4 	bl	310ac4 <_ZN9Character15resetCollisionsEv>
  310b7c:	23ac      	movs	r3, #172
  310b7e:	00db      	lsls	r3, r3, #3
  310b80:	2200      	movs	r2, #0
  310b82:	b004      	add	sp, #16
  310b84:	50e2      	str	r2, [r4, r3]
  310b86:	bd70      	pop	{r4, r5, r6, pc}
  310b88:	000005ac 	.word	0x000005ac
