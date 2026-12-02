/* _ZN3CarC2Ev
 * Car::Car()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53178
 * Address: 0x0033aaf9  Size: 0xf0
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Car
 * Source file candidate: Car.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53178
 * Status: analysis listing
 */

0033aaf8 <_ZN3CarC2Ev>:
  33aaf8:	b5f0      	push	{r4, r5, r6, r7, lr}
  33aafa:	4647      	mov	r7, r8
  33aafc:	b480      	push	{r7}
  33aafe:	4d36      	ldr	r5, [pc, #216]	(33abd8 <_ZN3CarC2Ev+0xe0>)
  33ab00:	1c04      	adds	r4, r0, #0
  33ab02:	f00e f9bf 	bl	348e84 <_ZN7VehicleC2Ev>
  33ab06:	4b35      	ldr	r3, [pc, #212]	(33abdc <_ZN3CarC2Ev+0xe4>)
  33ab08:	447d      	add	r5, pc
  33ab0a:	4935      	ldr	r1, [pc, #212]	(33abe0 <_ZN3CarC2Ev+0xe8>)
  33ab0c:	58eb      	ldr	r3, [r5, r3]
  33ab0e:	2090      	movs	r0, #144
  33ab10:	1869      	adds	r1, r5, r1
  33ab12:	1c1a      	adds	r2, r3, #0
  33ab14:	3208      	adds	r2, #8
  33ab16:	33a5      	adds	r3, #165
  33ab18:	6022      	str	r2, [r4, #0]
  33ab1a:	33ff      	adds	r3, #255
  33ab1c:	4a31      	ldr	r2, [pc, #196]	(33abe4 <_ZN3CarC2Ev+0xec>)
  33ab1e:	62e3      	str	r3, [r4, #44]
  33ab20:	2301      	movs	r3, #1
  33ab22:	425b      	negs	r3, r3
  33ab24:	50a3      	str	r3, [r4, r2]
  33ab26:	2284      	movs	r2, #132
  33ab28:	00d2      	lsls	r2, r2, #3
  33ab2a:	50a3      	str	r3, [r4, r2]
  33ab2c:	2201      	movs	r2, #1
  33ab2e:	236c      	movs	r3, #108
  33ab30:	54e2      	strb	r2, [r4, r3]
  33ab32:	2204      	movs	r2, #4
  33ab34:	2384      	movs	r3, #132
  33ab36:	50e2      	str	r2, [r4, r3]
  33ab38:	0040      	lsls	r0, r0, #1
  33ab3a:	2226      	movs	r2, #38
  33ab3c:	2302      	movs	r3, #2
  33ab3e:	f746 fcef 	bl	281520 <_Z11CustomAllocjPKcii>
  33ab42:	2290      	movs	r2, #144
  33ab44:	0052      	lsls	r2, r2, #1
  33ab46:	1886      	adds	r6, r0, r2
  33ab48:	1c03      	adds	r3, r0, #0
  33ab4a:	2100      	movs	r1, #0
  33ab4c:	2200      	movs	r2, #0
  33ab4e:	1c1d      	adds	r5, r3, #0
  33ab50:	6019      	str	r1, [r3, #0]
  33ab52:	6059      	str	r1, [r3, #4]
  33ab54:	7219      	strb	r1, [r3, #8]
  33ab56:	60da      	str	r2, [r3, #12]
  33ab58:	611a      	str	r2, [r3, #16]
  33ab5a:	615a      	str	r2, [r3, #20]
  33ab5c:	619a      	str	r2, [r3, #24]
  33ab5e:	61da      	str	r2, [r3, #28]
  33ab60:	621a      	str	r2, [r3, #32]
  33ab62:	625a      	str	r2, [r3, #36]
  33ab64:	629a      	str	r2, [r3, #40]
  33ab66:	62da      	str	r2, [r3, #44]
  33ab68:	631a      	str	r2, [r3, #48]
  33ab6a:	3534      	adds	r5, #52
  33ab6c:	639a      	str	r2, [r3, #56]
  33ab6e:	63da      	str	r2, [r3, #60]
  33ab70:	641a      	str	r2, [r3, #64]
  33ab72:	6459      	str	r1, [r3, #68]
  33ab74:	3348      	adds	r3, #72
  33ab76:	7029      	strb	r1, [r5, #0]
  33ab78:	42b3      	cmp	r3, r6
  33ab7a:	d1e8      	bne.n	33ab4e <_ZN3CarC2Ev+0x56>
  33ab7c:	2388      	movs	r3, #136
  33ab7e:	50e0      	str	r0, [r4, r3]
  33ab80:	2384      	movs	r3, #132
  33ab82:	58e3      	ldr	r3, [r4, r3]
  33ab84:	2b00      	cmp	r3, #0
  33ab86:	dd23      	ble.n	33abd0 <_ZN3CarC2Ev+0xd8>
  33ab88:	2634      	movs	r6, #52
  33ab8a:	2788      	movs	r7, #136
  33ab8c:	46b0      	mov	r8, r6
  33ab8e:	2500      	movs	r5, #0
  33ab90:	2100      	movs	r1, #0
  33ab92:	2300      	movs	r3, #0
  33ab94:	2684      	movs	r6, #132
  33ab96:	46bc      	mov	ip, r7
  33ab98:	e001      	b.n	33ab9e <_ZN3CarC2Ev+0xa6>
  33ab9a:	4667      	mov	r7, ip
  33ab9c:	59e0      	ldr	r0, [r4, r7]
  33ab9e:	1940      	adds	r0, r0, r5
  33aba0:	4647      	mov	r7, r8
  33aba2:	6003      	str	r3, [r0, #0]
  33aba4:	6043      	str	r3, [r0, #4]
  33aba6:	7203      	strb	r3, [r0, #8]
  33aba8:	60c2      	str	r2, [r0, #12]
  33abaa:	6102      	str	r2, [r0, #16]
  33abac:	6142      	str	r2, [r0, #20]
  33abae:	6182      	str	r2, [r0, #24]
  33abb0:	61c2      	str	r2, [r0, #28]
  33abb2:	6202      	str	r2, [r0, #32]
  33abb4:	6242      	str	r2, [r0, #36]
  33abb6:	6282      	str	r2, [r0, #40]
  33abb8:	62c2      	str	r2, [r0, #44]
  33abba:	6302      	str	r2, [r0, #48]
  33abbc:	55c3      	strb	r3, [r0, r7]
  33abbe:	6402      	str	r2, [r0, #64]
  33abc0:	63c2      	str	r2, [r0, #60]
  33abc2:	6382      	str	r2, [r0, #56]
  33abc4:	6443      	str	r3, [r0, #68]
  33abc6:	59a0      	ldr	r0, [r4, r6]
  33abc8:	3101      	adds	r1, #1
  33abca:	3548      	adds	r5, #72
  33abcc:	4288      	cmp	r0, r1
  33abce:	dce4      	bgt.n	33ab9a <_ZN3CarC2Ev+0xa2>
  33abd0:	1c20      	adds	r0, r4, #0
  33abd2:	bc04      	pop	{r2}
  33abd4:	4690      	mov	r8, r2
  33abd6:	bdf0      	pop	{r4, r5, r6, r7, pc}
  33abd8:	0033907c 	.word	0x0033907c
  33abdc:	00001690 	.word	0x00001690
  33abe0:	fff4e3f0 	.word	0xfff4e3f0
  33abe4:	0000041c 	.word	0x0000041c
