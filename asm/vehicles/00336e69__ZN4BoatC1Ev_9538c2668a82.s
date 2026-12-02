/* _ZN4BoatC1Ev
 * Boat::Boat()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64852
 * Address: 0x00336e69  Size: 0x110
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Boat
 * Source file candidate: Boat.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64852
 * Status: analysis listing
 */

00336e68 <_ZN4BoatC1Ev>:
  336e68:	b5f0      	push	{r4, r5, r6, r7, lr}
  336e6a:	4647      	mov	r7, r8
  336e6c:	b480      	push	{r7}
  336e6e:	4d3b      	ldr	r5, [pc, #236]	(336f5c <_ZN4BoatC1Ev+0xf4>)
  336e70:	1c04      	adds	r4, r0, #0
  336e72:	f012 f807 	bl	348e84 <_ZN7VehicleC2Ev>
  336e76:	4b3a      	ldr	r3, [pc, #232]	(336f60 <_ZN4BoatC1Ev+0xf8>)
  336e78:	447d      	add	r5, pc
  336e7a:	2100      	movs	r1, #0
  336e7c:	58eb      	ldr	r3, [r5, r3]
  336e7e:	2600      	movs	r6, #0
  336e80:	2090      	movs	r0, #144
  336e82:	1c1a      	adds	r2, r3, #0
  336e84:	33a9      	adds	r3, #169
  336e86:	3208      	adds	r2, #8
  336e88:	33ff      	adds	r3, #255
  336e8a:	6022      	str	r2, [r4, #0]
  336e8c:	62e3      	str	r3, [r4, #44]
  336e8e:	4a35      	ldr	r2, [pc, #212]	(336f64 <_ZN4BoatC1Ev+0xfc>)
  336e90:	4b35      	ldr	r3, [pc, #212]	(336f68 <_ZN4BoatC1Ev+0x100>)
  336e92:	0040      	lsls	r0, r0, #1
  336e94:	50e2      	str	r2, [r4, r3]
  336e96:	2389      	movs	r3, #137
  336e98:	00db      	lsls	r3, r3, #3
  336e9a:	50e1      	str	r1, [r4, r3]
  336e9c:	4b33      	ldr	r3, [pc, #204]	(336f6c <_ZN4BoatC1Ev+0x104>)
  336e9e:	2201      	movs	r2, #1
  336ea0:	4252      	negs	r2, r2
  336ea2:	50e6      	str	r6, [r4, r3]
  336ea4:	238a      	movs	r3, #138
  336ea6:	00db      	lsls	r3, r3, #3
  336ea8:	50e2      	str	r2, [r4, r3]
  336eaa:	236c      	movs	r3, #108
  336eac:	54e1      	strb	r1, [r4, r3]
  336eae:	4930      	ldr	r1, [pc, #192]	(336f70 <_ZN4BoatC1Ev+0x108>)
  336eb0:	2204      	movs	r2, #4
  336eb2:	2384      	movs	r3, #132
  336eb4:	50e2      	str	r2, [r4, r3]
  336eb6:	1869      	adds	r1, r5, r1
  336eb8:	2234      	movs	r2, #52
  336eba:	2302      	movs	r3, #2
  336ebc:	f74a fb30 	bl	281520 <_Z11CustomAllocjPKcii>
  336ec0:	2290      	movs	r2, #144
  336ec2:	0052      	lsls	r2, r2, #1
  336ec4:	1885      	adds	r5, r0, r2
  336ec6:	1c03      	adds	r3, r0, #0
  336ec8:	2200      	movs	r2, #0
  336eca:	1c19      	adds	r1, r3, #0
  336ecc:	601a      	str	r2, [r3, #0]
  336ece:	605a      	str	r2, [r3, #4]
  336ed0:	721a      	strb	r2, [r3, #8]
  336ed2:	60de      	str	r6, [r3, #12]
  336ed4:	611e      	str	r6, [r3, #16]
  336ed6:	615e      	str	r6, [r3, #20]
  336ed8:	619e      	str	r6, [r3, #24]
  336eda:	61de      	str	r6, [r3, #28]
  336edc:	621e      	str	r6, [r3, #32]
  336ede:	625e      	str	r6, [r3, #36]
  336ee0:	629e      	str	r6, [r3, #40]
  336ee2:	62de      	str	r6, [r3, #44]
  336ee4:	631e      	str	r6, [r3, #48]
  336ee6:	3134      	adds	r1, #52
  336ee8:	639e      	str	r6, [r3, #56]
  336eea:	63de      	str	r6, [r3, #60]
  336eec:	641e      	str	r6, [r3, #64]
  336eee:	645a      	str	r2, [r3, #68]
  336ef0:	3348      	adds	r3, #72
  336ef2:	700a      	strb	r2, [r1, #0]
  336ef4:	42ab      	cmp	r3, r5
  336ef6:	d1e8      	bne.n	336eca <_ZN4BoatC1Ev+0x62>
  336ef8:	2388      	movs	r3, #136
  336efa:	50e0      	str	r0, [r4, r3]
  336efc:	2384      	movs	r3, #132
  336efe:	58e3      	ldr	r3, [r4, r3]
  336f00:	2b00      	cmp	r3, #0
  336f02:	dd23      	ble.n	336f4c <_ZN4BoatC1Ev+0xe4>
  336f04:	2534      	movs	r5, #52
  336f06:	2788      	movs	r7, #136
  336f08:	46a8      	mov	r8, r5
  336f0a:	2100      	movs	r1, #0
  336f0c:	2200      	movs	r2, #0
  336f0e:	2300      	movs	r3, #0
  336f10:	2584      	movs	r5, #132
  336f12:	46bc      	mov	ip, r7
  336f14:	e001      	b.n	336f1a <_ZN4BoatC1Ev+0xb2>
  336f16:	4667      	mov	r7, ip
  336f18:	59e0      	ldr	r0, [r4, r7]
  336f1a:	1840      	adds	r0, r0, r1
  336f1c:	4647      	mov	r7, r8
  336f1e:	6003      	str	r3, [r0, #0]
  336f20:	6043      	str	r3, [r0, #4]
  336f22:	7203      	strb	r3, [r0, #8]
  336f24:	60c6      	str	r6, [r0, #12]
  336f26:	6106      	str	r6, [r0, #16]
  336f28:	6146      	str	r6, [r0, #20]
  336f2a:	6186      	str	r6, [r0, #24]
  336f2c:	61c6      	str	r6, [r0, #28]
  336f2e:	6206      	str	r6, [r0, #32]
  336f30:	6246      	str	r6, [r0, #36]
  336f32:	6286      	str	r6, [r0, #40]
  336f34:	62c6      	str	r6, [r0, #44]
  336f36:	6306      	str	r6, [r0, #48]
  336f38:	55c3      	strb	r3, [r0, r7]
  336f3a:	6406      	str	r6, [r0, #64]
  336f3c:	63c6      	str	r6, [r0, #60]
  336f3e:	6386      	str	r6, [r0, #56]
  336f40:	6443      	str	r3, [r0, #68]
  336f42:	5960      	ldr	r0, [r4, r5]
  336f44:	3201      	adds	r2, #1
  336f46:	3148      	adds	r1, #72
  336f48:	4290      	cmp	r0, r2
  336f4a:	dce4      	bgt.n	336f16 <_ZN4BoatC1Ev+0xae>
  336f4c:	4b09      	ldr	r3, [pc, #36]	(336f74 <_ZN4BoatC1Ev+0x10c>)
  336f4e:	2201      	movs	r2, #1
  336f50:	1c20      	adds	r0, r4, #0
  336f52:	54e2      	strb	r2, [r4, r3]
  336f54:	bc04      	pop	{r2}
  336f56:	4690      	mov	r8, r2
  336f58:	bdf0      	pop	{r4, r5, r6, r7, pc}
  336f5a:	46c0      	nop			(mov r8, r8)
  336f5c:	0033cd0c 	.word	0x0033cd0c
  336f60:	00003404 	.word	0x00003404
  336f64:	3cf5c28f 	.word	0x3cf5c28f
  336f68:	00000444 	.word	0x00000444
  336f6c:	0000044c 	.word	0x0000044c
  336f70:	fff4e09c 	.word	0xfff4e09c
  336f74:	00000125 	.word	0x00000125
