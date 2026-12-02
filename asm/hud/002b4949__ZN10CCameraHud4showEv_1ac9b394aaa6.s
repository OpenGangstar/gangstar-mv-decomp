/* _ZN10CCameraHud4showEv
 * CCameraHud::show()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65978
 * Address: 0x002b4949  Size: 0x16a
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CCameraHud
 * Source file candidate: CCameraHud.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65978
 * Status: analysis listing
 */

002b4948 <_ZN10CCameraHud4showEv>:
  2b4948:	b510      	push	{r4, lr}
  2b494a:	6883      	ldr	r3, [r0, #8]
  2b494c:	2101      	movs	r1, #1
  2b494e:	1c04      	adds	r4, r0, #0
  2b4950:	7101      	strb	r1, [r0, #4]
  2b4952:	68c2      	ldr	r2, [r0, #12]
  2b4954:	420b      	tst	r3, r1
  2b4956:	d000      	beq.n	2b495a <_ZN10CCameraHud4showEv+0x12>
  2b4958:	e0a3      	b.n	2b4aa2 <_ZN10CCameraHud4showEv+0x15a>
  2b495a:	0699      	lsls	r1, r3, #26
  2b495c:	d500      	bpl.n	2b4960 <_ZN10CCameraHud4showEv+0x18>
  2b495e:	e098      	b.n	2b4a92 <_ZN10CCameraHud4showEv+0x14a>
  2b4960:	0159      	lsls	r1, r3, #5
  2b4962:	d500      	bpl.n	2b4966 <_ZN10CCameraHud4showEv+0x1e>
  2b4964:	e08d      	b.n	2b4a82 <_ZN10CCameraHud4showEv+0x13a>
  2b4966:	0659      	lsls	r1, r3, #25
  2b4968:	d500      	bpl.n	2b496c <_ZN10CCameraHud4showEv+0x24>
  2b496a:	e082      	b.n	2b4a72 <_ZN10CCameraHud4showEv+0x12a>
  2b496c:	0619      	lsls	r1, r3, #24
  2b496e:	d500      	bpl.n	2b4972 <_ZN10CCameraHud4showEv+0x2a>
  2b4970:	e076      	b.n	2b4a60 <_ZN10CCameraHud4showEv+0x118>
  2b4972:	0559      	lsls	r1, r3, #21
  2b4974:	d500      	bpl.n	2b4978 <_ZN10CCameraHud4showEv+0x30>
  2b4976:	e06a      	b.n	2b4a4e <_ZN10CCameraHud4showEv+0x106>
  2b4978:	0099      	lsls	r1, r3, #2
  2b497a:	d45f      	bmi.n	2b4a3c <_ZN10CCameraHud4showEv+0xf4>
  2b497c:	0119      	lsls	r1, r3, #4
  2b497e:	d454      	bmi.n	2b4a2a <_ZN10CCameraHud4showEv+0xe2>
  2b4980:	0499      	lsls	r1, r3, #18
  2b4982:	d449      	bmi.n	2b4a18 <_ZN10CCameraHud4showEv+0xd0>
  2b4984:	04d9      	lsls	r1, r3, #19
  2b4986:	d43e      	bmi.n	2b4a06 <_ZN10CCameraHud4showEv+0xbe>
  2b4988:	05d9      	lsls	r1, r3, #23
  2b498a:	d433      	bmi.n	2b49f4 <_ZN10CCameraHud4showEv+0xac>
  2b498c:	0199      	lsls	r1, r3, #6
  2b498e:	d428      	bmi.n	2b49e2 <_ZN10CCameraHud4showEv+0x9a>
  2b4990:	00d9      	lsls	r1, r3, #3
  2b4992:	d41d      	bmi.n	2b49d0 <_ZN10CCameraHud4showEv+0x88>
  2b4994:	2b00      	cmp	r3, #0
  2b4996:	db07      	blt.n	2b49a8 <_ZN10CCameraHud4showEv+0x60>
  2b4998:	07d3      	lsls	r3, r2, #31
  2b499a:	d504      	bpl.n	2b49a6 <_ZN10CCameraHud4showEv+0x5e>
  2b499c:	6923      	ldr	r3, [r4, #16]
  2b499e:	6fd8      	ldr	r0, [r3, #124]
  2b49a0:	6803      	ldr	r3, [r0, #0]
  2b49a2:	691b      	ldr	r3, [r3, #16]
  2b49a4:	4798      	blx	r3
  2b49a6:	bd10      	pop	{r4, pc}
  2b49a8:	6922      	ldr	r2, [r4, #16]
  2b49aa:	2384      	movs	r3, #132
  2b49ac:	58d0      	ldr	r0, [r2, r3]
  2b49ae:	6803      	ldr	r3, [r0, #0]
  2b49b0:	691b      	ldr	r3, [r3, #16]
  2b49b2:	4798      	blx	r3
  2b49b4:	6922      	ldr	r2, [r4, #16]
  2b49b6:	2388      	movs	r3, #136
  2b49b8:	58d0      	ldr	r0, [r2, r3]
  2b49ba:	6803      	ldr	r3, [r0, #0]
  2b49bc:	691b      	ldr	r3, [r3, #16]
  2b49be:	4798      	blx	r3
  2b49c0:	6922      	ldr	r2, [r4, #16]
  2b49c2:	238c      	movs	r3, #140
  2b49c4:	58d0      	ldr	r0, [r2, r3]
  2b49c6:	6803      	ldr	r3, [r0, #0]
  2b49c8:	691b      	ldr	r3, [r3, #16]
  2b49ca:	4798      	blx	r3
  2b49cc:	68e2      	ldr	r2, [r4, #12]
  2b49ce:	e7e3      	b.n	2b4998 <_ZN10CCameraHud4showEv+0x50>
  2b49d0:	6922      	ldr	r2, [r4, #16]
  2b49d2:	23c0      	movs	r3, #192
  2b49d4:	58d0      	ldr	r0, [r2, r3]
  2b49d6:	6803      	ldr	r3, [r0, #0]
  2b49d8:	691b      	ldr	r3, [r3, #16]
  2b49da:	4798      	blx	r3
  2b49dc:	68a3      	ldr	r3, [r4, #8]
  2b49de:	68e2      	ldr	r2, [r4, #12]
  2b49e0:	e7d8      	b.n	2b4994 <_ZN10CCameraHud4showEv+0x4c>
  2b49e2:	6922      	ldr	r2, [r4, #16]
  2b49e4:	23b0      	movs	r3, #176
  2b49e6:	58d0      	ldr	r0, [r2, r3]
  2b49e8:	6803      	ldr	r3, [r0, #0]
  2b49ea:	691b      	ldr	r3, [r3, #16]
  2b49ec:	4798      	blx	r3
  2b49ee:	68a3      	ldr	r3, [r4, #8]
  2b49f0:	68e2      	ldr	r2, [r4, #12]
  2b49f2:	e7cd      	b.n	2b4990 <_ZN10CCameraHud4showEv+0x48>
  2b49f4:	6922      	ldr	r2, [r4, #16]
  2b49f6:	23d0      	movs	r3, #208
  2b49f8:	58d0      	ldr	r0, [r2, r3]
  2b49fa:	6803      	ldr	r3, [r0, #0]
  2b49fc:	691b      	ldr	r3, [r3, #16]
  2b49fe:	4798      	blx	r3
  2b4a00:	68a3      	ldr	r3, [r4, #8]
  2b4a02:	68e2      	ldr	r2, [r4, #12]
  2b4a04:	e7c2      	b.n	2b498c <_ZN10CCameraHud4showEv+0x44>
  2b4a06:	6922      	ldr	r2, [r4, #16]
  2b4a08:	23bc      	movs	r3, #188
  2b4a0a:	58d0      	ldr	r0, [r2, r3]
  2b4a0c:	6803      	ldr	r3, [r0, #0]
  2b4a0e:	691b      	ldr	r3, [r3, #16]
  2b4a10:	4798      	blx	r3
  2b4a12:	68a3      	ldr	r3, [r4, #8]
  2b4a14:	68e2      	ldr	r2, [r4, #12]
  2b4a16:	e7b7      	b.n	2b4988 <_ZN10CCameraHud4showEv+0x40>
  2b4a18:	6922      	ldr	r2, [r4, #16]
  2b4a1a:	23b4      	movs	r3, #180
  2b4a1c:	58d0      	ldr	r0, [r2, r3]
  2b4a1e:	6803      	ldr	r3, [r0, #0]
  2b4a20:	691b      	ldr	r3, [r3, #16]
  2b4a22:	4798      	blx	r3
  2b4a24:	68a3      	ldr	r3, [r4, #8]
  2b4a26:	68e2      	ldr	r2, [r4, #12]
  2b4a28:	e7ac      	b.n	2b4984 <_ZN10CCameraHud4showEv+0x3c>
  2b4a2a:	6922      	ldr	r2, [r4, #16]
  2b4a2c:	23a8      	movs	r3, #168
  2b4a2e:	58d0      	ldr	r0, [r2, r3]
  2b4a30:	6803      	ldr	r3, [r0, #0]
  2b4a32:	691b      	ldr	r3, [r3, #16]
  2b4a34:	4798      	blx	r3
  2b4a36:	68a3      	ldr	r3, [r4, #8]
  2b4a38:	68e2      	ldr	r2, [r4, #12]
  2b4a3a:	e7a1      	b.n	2b4980 <_ZN10CCameraHud4showEv+0x38>
  2b4a3c:	6922      	ldr	r2, [r4, #16]
  2b4a3e:	23a4      	movs	r3, #164
  2b4a40:	58d0      	ldr	r0, [r2, r3]
  2b4a42:	6803      	ldr	r3, [r0, #0]
  2b4a44:	691b      	ldr	r3, [r3, #16]
  2b4a46:	4798      	blx	r3
  2b4a48:	68a3      	ldr	r3, [r4, #8]
  2b4a4a:	68e2      	ldr	r2, [r4, #12]
  2b4a4c:	e796      	b.n	2b497c <_ZN10CCameraHud4showEv+0x34>
  2b4a4e:	6922      	ldr	r2, [r4, #16]
  2b4a50:	23a0      	movs	r3, #160
  2b4a52:	58d0      	ldr	r0, [r2, r3]
  2b4a54:	6803      	ldr	r3, [r0, #0]
  2b4a56:	691b      	ldr	r3, [r3, #16]
  2b4a58:	4798      	blx	r3
  2b4a5a:	68a3      	ldr	r3, [r4, #8]
  2b4a5c:	68e2      	ldr	r2, [r4, #12]
  2b4a5e:	e78b      	b.n	2b4978 <_ZN10CCameraHud4showEv+0x30>
  2b4a60:	6922      	ldr	r2, [r4, #16]
  2b4a62:	239c      	movs	r3, #156
  2b4a64:	58d0      	ldr	r0, [r2, r3]
  2b4a66:	6803      	ldr	r3, [r0, #0]
  2b4a68:	691b      	ldr	r3, [r3, #16]
  2b4a6a:	4798      	blx	r3
  2b4a6c:	68a3      	ldr	r3, [r4, #8]
  2b4a6e:	68e2      	ldr	r2, [r4, #12]
  2b4a70:	e77f      	b.n	2b4972 <_ZN10CCameraHud4showEv+0x2a>
  2b4a72:	6923      	ldr	r3, [r4, #16]
  2b4a74:	6d18      	ldr	r0, [r3, #80]
  2b4a76:	6803      	ldr	r3, [r0, #0]
  2b4a78:	691b      	ldr	r3, [r3, #16]
  2b4a7a:	4798      	blx	r3
  2b4a7c:	68a3      	ldr	r3, [r4, #8]
  2b4a7e:	68e2      	ldr	r2, [r4, #12]
  2b4a80:	e774      	b.n	2b496c <_ZN10CCameraHud4showEv+0x24>
  2b4a82:	6923      	ldr	r3, [r4, #16]
  2b4a84:	6cd8      	ldr	r0, [r3, #76]
  2b4a86:	6803      	ldr	r3, [r0, #0]
  2b4a88:	691b      	ldr	r3, [r3, #16]
  2b4a8a:	4798      	blx	r3
  2b4a8c:	68a3      	ldr	r3, [r4, #8]
  2b4a8e:	68e2      	ldr	r2, [r4, #12]
  2b4a90:	e769      	b.n	2b4966 <_ZN10CCameraHud4showEv+0x1e>
  2b4a92:	6923      	ldr	r3, [r4, #16]
  2b4a94:	6c98      	ldr	r0, [r3, #72]
  2b4a96:	6803      	ldr	r3, [r0, #0]
  2b4a98:	691b      	ldr	r3, [r3, #16]
  2b4a9a:	4798      	blx	r3
  2b4a9c:	68a3      	ldr	r3, [r4, #8]
  2b4a9e:	68e2      	ldr	r2, [r4, #12]
  2b4aa0:	e75e      	b.n	2b4960 <_ZN10CCameraHud4showEv+0x18>
  2b4aa2:	6903      	ldr	r3, [r0, #16]
  2b4aa4:	6a98      	ldr	r0, [r3, #40]
  2b4aa6:	6803      	ldr	r3, [r0, #0]
  2b4aa8:	691b      	ldr	r3, [r3, #16]
  2b4aaa:	4798      	blx	r3
  2b4aac:	68a3      	ldr	r3, [r4, #8]
  2b4aae:	68e2      	ldr	r2, [r4, #12]
  2b4ab0:	e753      	b.n	2b495a <_ZN10CCameraHud4showEv+0x12>
