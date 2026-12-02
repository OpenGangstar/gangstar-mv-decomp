/* _ZN7Vehicle15removePassengerEP9Character
 * Vehicle::removePassenger(Character*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46786
 * Address: 0x00345b15  Size: 0x54
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46786
 * Status: analysis listing
 */

00345b14 <_ZN7Vehicle15removePassengerEP9Character>:
  345b14:	b5f0      	push	{r4, r5, r6, r7, lr}
  345b16:	4e13      	ldr	r6, [pc, #76]	(345b64 <_ZN7Vehicle15removePassengerEP9Character+0x50>)
  345b18:	2782      	movs	r7, #130
  345b1a:	00ff      	lsls	r7, r7, #3
  345b1c:	59c2      	ldr	r2, [r0, r7]
  345b1e:	5983      	ldr	r3, [r0, r6]
  345b20:	429a      	cmp	r2, r3
  345b22:	d01e      	beq.n	345b62 <_ZN7Vehicle15removePassengerEP9Character+0x4e>
  345b24:	1a9b      	subs	r3, r3, r2
  345b26:	109b      	asrs	r3, r3, #2
  345b28:	2b00      	cmp	r3, #0
  345b2a:	d01a      	beq.n	345b62 <_ZN7Vehicle15removePassengerEP9Character+0x4e>
  345b2c:	2300      	movs	r3, #0
  345b2e:	2400      	movs	r4, #0
  345b30:	469c      	mov	ip, r3
  345b32:	e007      	b.n	345b44 <_ZN7Vehicle15removePassengerEP9Character+0x30>
  345b34:	59c2      	ldr	r2, [r0, r7]
  345b36:	5985      	ldr	r5, [r0, r6]
  345b38:	3301      	adds	r3, #1
  345b3a:	1c1c      	adds	r4, r3, #0
  345b3c:	1aad      	subs	r5, r5, r2
  345b3e:	10ad      	asrs	r5, r5, #2
  345b40:	429d      	cmp	r5, r3
  345b42:	d90e      	bls.n	345b62 <_ZN7Vehicle15removePassengerEP9Character+0x4e>
  345b44:	00a4      	lsls	r4, r4, #2
  345b46:	1912      	adds	r2, r2, r4
  345b48:	6814      	ldr	r4, [r2, #0]
  345b4a:	428c      	cmp	r4, r1
  345b4c:	d1f2      	bne.n	345b34 <_ZN7Vehicle15removePassengerEP9Character+0x20>
  345b4e:	4664      	mov	r4, ip
  345b50:	6014      	str	r4, [r2, #0]
  345b52:	59c2      	ldr	r2, [r0, r7]
  345b54:	5985      	ldr	r5, [r0, r6]
  345b56:	3301      	adds	r3, #1
  345b58:	1c1c      	adds	r4, r3, #0
  345b5a:	1aad      	subs	r5, r5, r2
  345b5c:	10ad      	asrs	r5, r5, #2
  345b5e:	429d      	cmp	r5, r3
  345b60:	d8f0      	bhi.n	345b44 <_ZN7Vehicle15removePassengerEP9Character+0x30>
  345b62:	bdf0      	pop	{r4, r5, r6, r7, pc}
  345b64:	00000414 	.word	0x00000414
