/* _ZN3CarC1Ev
 * Car::Car()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67591
 * Address: 0x0033abe9  Size: 0xf0
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Car
 * Source file candidate: Car.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67591
 * Status: analysis listing
 */

0033abe8 <_ZN3CarC1Ev>:
  33abe8:	b5f0      	push	{r4, r5, r6, r7, lr}
  33abea:	4647      	mov	r7, r8
  33abec:	b480      	push	{r7}
  33abee:	4d36      	ldr	r5, [pc, #216]	(33acc8 <_ZN3CarC1Ev+0xe0>)
  33abf0:	1c04      	adds	r4, r0, #0
  33abf2:	f00e f947 	bl	348e84 <_ZN7VehicleC2Ev>
  33abf6:	4b35      	ldr	r3, [pc, #212]	(33accc <_ZN3CarC1Ev+0xe4>)
  33abf8:	447d      	add	r5, pc
  33abfa:	4935      	ldr	r1, [pc, #212]	(33acd0 <_ZN3CarC1Ev+0xe8>)
  33abfc:	58eb      	ldr	r3, [r5, r3]
  33abfe:	2090      	movs	r0, #144
  33ac00:	1869      	adds	r1, r5, r1
  33ac02:	1c1a      	adds	r2, r3, #0
  33ac04:	3208      	adds	r2, #8
  33ac06:	33a5      	adds	r3, #165
  33ac08:	6022      	str	r2, [r4, #0]
  33ac0a:	33ff      	adds	r3, #255
  33ac0c:	4a31      	ldr	r2, [pc, #196]	(33acd4 <_ZN3CarC1Ev+0xec>)
  33ac0e:	62e3      	str	r3, [r4, #44]
  33ac10:	2301      	movs	r3, #1
  33ac12:	425b      	negs	r3, r3
  33ac14:	50a3      	str	r3, [r4, r2]
  33ac16:	2284      	movs	r2, #132
  33ac18:	00d2      	lsls	r2, r2, #3
  33ac1a:	50a3      	str	r3, [r4, r2]
  33ac1c:	2201      	movs	r2, #1
  33ac1e:	236c      	movs	r3, #108
  33ac20:	54e2      	strb	r2, [r4, r3]
  33ac22:	2204      	movs	r2, #4
  33ac24:	2384      	movs	r3, #132
  33ac26:	50e2      	str	r2, [r4, r3]
  33ac28:	0040      	lsls	r0, r0, #1
  33ac2a:	2226      	movs	r2, #38
  33ac2c:	2302      	movs	r3, #2
  33ac2e:	f746 fc77 	bl	281520 <_Z11CustomAllocjPKcii>
  33ac32:	2290      	movs	r2, #144
  33ac34:	0052      	lsls	r2, r2, #1
  33ac36:	1886      	adds	r6, r0, r2
  33ac38:	1c03      	adds	r3, r0, #0
  33ac3a:	2100      	movs	r1, #0
  33ac3c:	2200      	movs	r2, #0
  33ac3e:	1c1d      	adds	r5, r3, #0
  33ac40:	6019      	str	r1, [r3, #0]
  33ac42:	6059      	str	r1, [r3, #4]
  33ac44:	7219      	strb	r1, [r3, #8]
  33ac46:	60da      	str	r2, [r3, #12]
  33ac48:	611a      	str	r2, [r3, #16]
  33ac4a:	615a      	str	r2, [r3, #20]
  33ac4c:	619a      	str	r2, [r3, #24]
  33ac4e:	61da      	str	r2, [r3, #28]
  33ac50:	621a      	str	r2, [r3, #32]
  33ac52:	625a      	str	r2, [r3, #36]
  33ac54:	629a      	str	r2, [r3, #40]
  33ac56:	62da      	str	r2, [r3, #44]
  33ac58:	631a      	str	r2, [r3, #48]
  33ac5a:	3534      	adds	r5, #52
  33ac5c:	639a      	str	r2, [r3, #56]
  33ac5e:	63da      	str	r2, [r3, #60]
  33ac60:	641a      	str	r2, [r3, #64]
  33ac62:	6459      	str	r1, [r3, #68]
  33ac64:	3348      	adds	r3, #72
  33ac66:	7029      	strb	r1, [r5, #0]
  33ac68:	42b3      	cmp	r3, r6
  33ac6a:	d1e8      	bne.n	33ac3e <_ZN3CarC1Ev+0x56>
  33ac6c:	2388      	movs	r3, #136
  33ac6e:	50e0      	str	r0, [r4, r3]
  33ac70:	2384      	movs	r3, #132
  33ac72:	58e3      	ldr	r3, [r4, r3]
  33ac74:	2b00      	cmp	r3, #0
  33ac76:	dd23      	ble.n	33acc0 <_ZN3CarC1Ev+0xd8>
  33ac78:	2634      	movs	r6, #52
  33ac7a:	2788      	movs	r7, #136
  33ac7c:	46b0      	mov	r8, r6
  33ac7e:	2500      	movs	r5, #0
  33ac80:	2100      	movs	r1, #0
  33ac82:	2300      	movs	r3, #0
  33ac84:	2684      	movs	r6, #132
  33ac86:	46bc      	mov	ip, r7
  33ac88:	e001      	b.n	33ac8e <_ZN3CarC1Ev+0xa6>
  33ac8a:	4667      	mov	r7, ip
  33ac8c:	59e0      	ldr	r0, [r4, r7]
  33ac8e:	1940      	adds	r0, r0, r5
  33ac90:	4647      	mov	r7, r8
  33ac92:	6003      	str	r3, [r0, #0]
  33ac94:	6043      	str	r3, [r0, #4]
  33ac96:	7203      	strb	r3, [r0, #8]
  33ac98:	60c2      	str	r2, [r0, #12]
  33ac9a:	6102      	str	r2, [r0, #16]
  33ac9c:	6142      	str	r2, [r0, #20]
  33ac9e:	6182      	str	r2, [r0, #24]
  33aca0:	61c2      	str	r2, [r0, #28]
  33aca2:	6202      	str	r2, [r0, #32]
  33aca4:	6242      	str	r2, [r0, #36]
  33aca6:	6282      	str	r2, [r0, #40]
  33aca8:	62c2      	str	r2, [r0, #44]
  33acaa:	6302      	str	r2, [r0, #48]
  33acac:	55c3      	strb	r3, [r0, r7]
  33acae:	6402      	str	r2, [r0, #64]
  33acb0:	63c2      	str	r2, [r0, #60]
  33acb2:	6382      	str	r2, [r0, #56]
  33acb4:	6443      	str	r3, [r0, #68]
  33acb6:	59a0      	ldr	r0, [r4, r6]
  33acb8:	3101      	adds	r1, #1
  33acba:	3548      	adds	r5, #72
  33acbc:	4288      	cmp	r0, r1
  33acbe:	dce4      	bgt.n	33ac8a <_ZN3CarC1Ev+0xa2>
  33acc0:	1c20      	adds	r0, r4, #0
  33acc2:	bc04      	pop	{r2}
  33acc4:	4690      	mov	r8, r2
  33acc6:	bdf0      	pop	{r4, r5, r6, r7, pc}
  33acc8:	00338f8c 	.word	0x00338f8c
  33accc:	00001690 	.word	0x00001690
  33acd0:	fff4e3f0 	.word	0xfff4e3f0
  33acd4:	0000041c 	.word	0x0000041c
