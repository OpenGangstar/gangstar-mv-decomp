/* _ZN4BoatC2Ev
 * Boat::Boat()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 45977
 * Address: 0x00336d59  Size: 0x110
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Boat
 * Source file candidate: Boat.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 45977
 * Status: analysis listing
 */

00336d58 <_ZN4BoatC2Ev>:
  336d58:	b5f0      	push	{r4, r5, r6, r7, lr}
  336d5a:	4647      	mov	r7, r8
  336d5c:	b480      	push	{r7}
  336d5e:	4d3b      	ldr	r5, [pc, #236]	(336e4c <_ZN4BoatC2Ev+0xf4>)
  336d60:	1c04      	adds	r4, r0, #0
  336d62:	f012 f88f 	bl	348e84 <_ZN7VehicleC2Ev>
  336d66:	4b3a      	ldr	r3, [pc, #232]	(336e50 <_ZN4BoatC2Ev+0xf8>)
  336d68:	447d      	add	r5, pc
  336d6a:	2100      	movs	r1, #0
  336d6c:	58eb      	ldr	r3, [r5, r3]
  336d6e:	2600      	movs	r6, #0
  336d70:	2090      	movs	r0, #144
  336d72:	1c1a      	adds	r2, r3, #0
  336d74:	33a9      	adds	r3, #169
  336d76:	3208      	adds	r2, #8
  336d78:	33ff      	adds	r3, #255
  336d7a:	6022      	str	r2, [r4, #0]
  336d7c:	62e3      	str	r3, [r4, #44]
  336d7e:	4a35      	ldr	r2, [pc, #212]	(336e54 <_ZN4BoatC2Ev+0xfc>)
  336d80:	4b35      	ldr	r3, [pc, #212]	(336e58 <_ZN4BoatC2Ev+0x100>)
  336d82:	0040      	lsls	r0, r0, #1
  336d84:	50e2      	str	r2, [r4, r3]
  336d86:	2389      	movs	r3, #137
  336d88:	00db      	lsls	r3, r3, #3
  336d8a:	50e1      	str	r1, [r4, r3]
  336d8c:	4b33      	ldr	r3, [pc, #204]	(336e5c <_ZN4BoatC2Ev+0x104>)
  336d8e:	2201      	movs	r2, #1
  336d90:	4252      	negs	r2, r2
  336d92:	50e6      	str	r6, [r4, r3]
  336d94:	238a      	movs	r3, #138
  336d96:	00db      	lsls	r3, r3, #3
  336d98:	50e2      	str	r2, [r4, r3]
  336d9a:	236c      	movs	r3, #108
  336d9c:	54e1      	strb	r1, [r4, r3]
  336d9e:	4930      	ldr	r1, [pc, #192]	(336e60 <_ZN4BoatC2Ev+0x108>)
  336da0:	2204      	movs	r2, #4
  336da2:	2384      	movs	r3, #132
  336da4:	50e2      	str	r2, [r4, r3]
  336da6:	1869      	adds	r1, r5, r1
  336da8:	2234      	movs	r2, #52
  336daa:	2302      	movs	r3, #2
  336dac:	f74a fbb8 	bl	281520 <_Z11CustomAllocjPKcii>
  336db0:	2290      	movs	r2, #144
  336db2:	0052      	lsls	r2, r2, #1
  336db4:	1885      	adds	r5, r0, r2
  336db6:	1c03      	adds	r3, r0, #0
  336db8:	2200      	movs	r2, #0
  336dba:	1c19      	adds	r1, r3, #0
  336dbc:	601a      	str	r2, [r3, #0]
  336dbe:	605a      	str	r2, [r3, #4]
  336dc0:	721a      	strb	r2, [r3, #8]
  336dc2:	60de      	str	r6, [r3, #12]
  336dc4:	611e      	str	r6, [r3, #16]
  336dc6:	615e      	str	r6, [r3, #20]
  336dc8:	619e      	str	r6, [r3, #24]
  336dca:	61de      	str	r6, [r3, #28]
  336dcc:	621e      	str	r6, [r3, #32]
  336dce:	625e      	str	r6, [r3, #36]
  336dd0:	629e      	str	r6, [r3, #40]
  336dd2:	62de      	str	r6, [r3, #44]
  336dd4:	631e      	str	r6, [r3, #48]
  336dd6:	3134      	adds	r1, #52
  336dd8:	639e      	str	r6, [r3, #56]
  336dda:	63de      	str	r6, [r3, #60]
  336ddc:	641e      	str	r6, [r3, #64]
  336dde:	645a      	str	r2, [r3, #68]
  336de0:	3348      	adds	r3, #72
  336de2:	700a      	strb	r2, [r1, #0]
  336de4:	42ab      	cmp	r3, r5
  336de6:	d1e8      	bne.n	336dba <_ZN4BoatC2Ev+0x62>
  336de8:	2388      	movs	r3, #136
  336dea:	50e0      	str	r0, [r4, r3]
  336dec:	2384      	movs	r3, #132
  336dee:	58e3      	ldr	r3, [r4, r3]
  336df0:	2b00      	cmp	r3, #0
  336df2:	dd23      	ble.n	336e3c <_ZN4BoatC2Ev+0xe4>
  336df4:	2534      	movs	r5, #52
  336df6:	2788      	movs	r7, #136
  336df8:	46a8      	mov	r8, r5
  336dfa:	2100      	movs	r1, #0
  336dfc:	2200      	movs	r2, #0
  336dfe:	2300      	movs	r3, #0
  336e00:	2584      	movs	r5, #132
  336e02:	46bc      	mov	ip, r7
  336e04:	e001      	b.n	336e0a <_ZN4BoatC2Ev+0xb2>
  336e06:	4667      	mov	r7, ip
  336e08:	59e0      	ldr	r0, [r4, r7]
  336e0a:	1840      	adds	r0, r0, r1
  336e0c:	4647      	mov	r7, r8
  336e0e:	6003      	str	r3, [r0, #0]
  336e10:	6043      	str	r3, [r0, #4]
  336e12:	7203      	strb	r3, [r0, #8]
  336e14:	60c6      	str	r6, [r0, #12]
  336e16:	6106      	str	r6, [r0, #16]
  336e18:	6146      	str	r6, [r0, #20]
  336e1a:	6186      	str	r6, [r0, #24]
  336e1c:	61c6      	str	r6, [r0, #28]
  336e1e:	6206      	str	r6, [r0, #32]
  336e20:	6246      	str	r6, [r0, #36]
  336e22:	6286      	str	r6, [r0, #40]
  336e24:	62c6      	str	r6, [r0, #44]
  336e26:	6306      	str	r6, [r0, #48]
  336e28:	55c3      	strb	r3, [r0, r7]
  336e2a:	6406      	str	r6, [r0, #64]
  336e2c:	63c6      	str	r6, [r0, #60]
  336e2e:	6386      	str	r6, [r0, #56]
  336e30:	6443      	str	r3, [r0, #68]
  336e32:	5960      	ldr	r0, [r4, r5]
  336e34:	3201      	adds	r2, #1
  336e36:	3148      	adds	r1, #72
  336e38:	4290      	cmp	r0, r2
  336e3a:	dce4      	bgt.n	336e06 <_ZN4BoatC2Ev+0xae>
  336e3c:	4b09      	ldr	r3, [pc, #36]	(336e64 <_ZN4BoatC2Ev+0x10c>)
  336e3e:	2201      	movs	r2, #1
  336e40:	1c20      	adds	r0, r4, #0
  336e42:	54e2      	strb	r2, [r4, r3]
  336e44:	bc04      	pop	{r2}
  336e46:	4690      	mov	r8, r2
  336e48:	bdf0      	pop	{r4, r5, r6, r7, pc}
  336e4a:	46c0      	nop			(mov r8, r8)
  336e4c:	0033ce1c 	.word	0x0033ce1c
  336e50:	00003404 	.word	0x00003404
  336e54:	3cf5c28f 	.word	0x3cf5c28f
  336e58:	00000444 	.word	0x00000444
  336e5c:	0000044c 	.word	0x0000044c
  336e60:	fff4e09c 	.word	0xfff4e09c
  336e64:	00000125 	.word	0x00000125
