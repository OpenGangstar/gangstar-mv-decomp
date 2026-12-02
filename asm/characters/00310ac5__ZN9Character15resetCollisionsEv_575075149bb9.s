/* _ZN9Character15resetCollisionsEv
 * Character::resetCollisions()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46728
 * Address: 0x00310ac5  Size: 0x5c
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46728
 * Status: analysis listing
 */

00310ac4 <_ZN9Character15resetCollisionsEv>:
  310ac4:	b5f0      	push	{r4, r5, r6, r7, lr}
  310ac6:	4647      	mov	r7, r8
  310ac8:	b480      	push	{r7}
  310aca:	22aa      	movs	r2, #170
  310acc:	00d2      	lsls	r2, r2, #3
  310ace:	4b11      	ldr	r3, [pc, #68]	(310b14 <_ZN9Character15resetCollisionsEv+0x50>)
  310ad0:	5882      	ldr	r2, [r0, r2]
  310ad2:	447b      	add	r3, pc
  310ad4:	2a00      	cmp	r2, #0
  310ad6:	d019      	beq.n	310b0c <_ZN9Character15resetCollisionsEv+0x48>
  310ad8:	6e54      	ldr	r4, [r2, #100]
  310ada:	2c00      	cmp	r4, #0
  310adc:	d016      	beq.n	310b0c <_ZN9Character15resetCollisionsEv+0x48>
  310ade:	4a0e      	ldr	r2, [pc, #56]	(310b18 <_ZN9Character15resetCollisionsEv+0x54>)
  310ae0:	1886      	adds	r6, r0, r2
  310ae2:	3202      	adds	r2, #2
  310ae4:	1887      	adds	r7, r0, r2
  310ae6:	3202      	adds	r2, #2
  310ae8:	1812      	adds	r2, r2, r0
  310aea:	4690      	mov	r8, r2
  310aec:	4a0b      	ldr	r2, [pc, #44]	(310b1c <_ZN9Character15resetCollisionsEv+0x58>)
  310aee:	589d      	ldr	r5, [r3, r2]
  310af0:	8833      	ldrh	r3, [r6, #0]
  310af2:	4642      	mov	r2, r8
  310af4:	1c21      	adds	r1, r4, #0
  310af6:	8463      	strh	r3, [r4, #34]
  310af8:	883b      	ldrh	r3, [r7, #0]
  310afa:	84a3      	strh	r3, [r4, #36]
  310afc:	8813      	ldrh	r3, [r2, #0]
  310afe:	84e3      	strh	r3, [r4, #38]
  310b00:	6828      	ldr	r0, [r5, #0]
  310b02:	f25b ff57 	bl	56c9b4 <_ZN7b2World8RefilterEP7b2Shape>
  310b06:	68a4      	ldr	r4, [r4, #8]
  310b08:	2c00      	cmp	r4, #0
  310b0a:	d1f1      	bne.n	310af0 <_ZN9Character15resetCollisionsEv+0x2c>
  310b0c:	bc04      	pop	{r2}
  310b0e:	4690      	mov	r8, r2
  310b10:	bdf0      	pop	{r4, r5, r6, r7, pc}
  310b12:	46c0      	nop			(mov r8, r8)
  310b14:	003630b2 	.word	0x003630b2
  310b18:	000004f4 	.word	0x000004f4
  310b1c:	000012ac 	.word	0x000012ac
