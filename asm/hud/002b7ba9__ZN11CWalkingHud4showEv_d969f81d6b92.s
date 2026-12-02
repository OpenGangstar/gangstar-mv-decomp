/* _ZN11CWalkingHud4showEv
 * CWalkingHud::show()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58618
 * Address: 0x002b7ba9  Size: 0x186
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CWalkingHud
 * Source file candidate: CWalkingHud.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58618
 * Status: analysis listing
 */

002b7ba8 <_ZN11CWalkingHud4showEv>:
  2b7ba8:	b510      	push	{r4, lr}
  2b7baa:	6903      	ldr	r3, [r0, #16]
  2b7bac:	1c04      	adds	r4, r0, #0
  2b7bae:	6a98      	ldr	r0, [r3, #40]
  2b7bb0:	6803      	ldr	r3, [r0, #0]
  2b7bb2:	6a1b      	ldr	r3, [r3, #32]
  2b7bb4:	4798      	blx	r3
  2b7bb6:	68a3      	ldr	r3, [r4, #8]
  2b7bb8:	2101      	movs	r1, #1
  2b7bba:	7121      	strb	r1, [r4, #4]
  2b7bbc:	68e2      	ldr	r2, [r4, #12]
  2b7bbe:	420b      	tst	r3, r1
  2b7bc0:	d000      	beq.n	2b7bc4 <_ZN11CWalkingHud4showEv+0x1c>
  2b7bc2:	e0ac      	b.n	2b7d1e <_ZN11CWalkingHud4showEv+0x176>
  2b7bc4:	0699      	lsls	r1, r3, #26
  2b7bc6:	d500      	bpl.n	2b7bca <_ZN11CWalkingHud4showEv+0x22>
  2b7bc8:	e0a1      	b.n	2b7d0e <_ZN11CWalkingHud4showEv+0x166>
  2b7bca:	0599      	lsls	r1, r3, #22
  2b7bcc:	d500      	bpl.n	2b7bd0 <_ZN11CWalkingHud4showEv+0x28>
  2b7bce:	e096      	b.n	2b7cfe <_ZN11CWalkingHud4showEv+0x156>
  2b7bd0:	0751      	lsls	r1, r2, #29
  2b7bd2:	d500      	bpl.n	2b7bd6 <_ZN11CWalkingHud4showEv+0x2e>
  2b7bd4:	e08b      	b.n	2b7cee <_ZN11CWalkingHud4showEv+0x146>
  2b7bd6:	0159      	lsls	r1, r3, #5
  2b7bd8:	d500      	bpl.n	2b7bdc <_ZN11CWalkingHud4showEv+0x34>
  2b7bda:	e080      	b.n	2b7cde <_ZN11CWalkingHud4showEv+0x136>
  2b7bdc:	0659      	lsls	r1, r3, #25
  2b7bde:	d500      	bpl.n	2b7be2 <_ZN11CWalkingHud4showEv+0x3a>
  2b7be0:	e075      	b.n	2b7cce <_ZN11CWalkingHud4showEv+0x126>
  2b7be2:	0619      	lsls	r1, r3, #24
  2b7be4:	d500      	bpl.n	2b7be8 <_ZN11CWalkingHud4showEv+0x40>
  2b7be6:	e069      	b.n	2b7cbc <_ZN11CWalkingHud4showEv+0x114>
  2b7be8:	0559      	lsls	r1, r3, #21
  2b7bea:	d45e      	bmi.n	2b7caa <_ZN11CWalkingHud4showEv+0x102>
  2b7bec:	0099      	lsls	r1, r3, #2
  2b7bee:	d453      	bmi.n	2b7c98 <_ZN11CWalkingHud4showEv+0xf0>
  2b7bf0:	0119      	lsls	r1, r3, #4
  2b7bf2:	d448      	bmi.n	2b7c86 <_ZN11CWalkingHud4showEv+0xde>
  2b7bf4:	0791      	lsls	r1, r2, #30
  2b7bf6:	d43d      	bmi.n	2b7c74 <_ZN11CWalkingHud4showEv+0xcc>
  2b7bf8:	0499      	lsls	r1, r3, #18
  2b7bfa:	d432      	bmi.n	2b7c62 <_ZN11CWalkingHud4showEv+0xba>
  2b7bfc:	04d9      	lsls	r1, r3, #19
  2b7bfe:	d427      	bmi.n	2b7c50 <_ZN11CWalkingHud4showEv+0xa8>
  2b7c00:	05d9      	lsls	r1, r3, #23
  2b7c02:	d41c      	bmi.n	2b7c3e <_ZN11CWalkingHud4showEv+0x96>
  2b7c04:	0199      	lsls	r1, r3, #6
  2b7c06:	d411      	bmi.n	2b7c2c <_ZN11CWalkingHud4showEv+0x84>
  2b7c08:	00d9      	lsls	r1, r3, #3
  2b7c0a:	d407      	bmi.n	2b7c1c <_ZN11CWalkingHud4showEv+0x74>
  2b7c0c:	07d3      	lsls	r3, r2, #31
  2b7c0e:	d504      	bpl.n	2b7c1a <_ZN11CWalkingHud4showEv+0x72>
  2b7c10:	6923      	ldr	r3, [r4, #16]
  2b7c12:	6fd8      	ldr	r0, [r3, #124]
  2b7c14:	6803      	ldr	r3, [r0, #0]
  2b7c16:	691b      	ldr	r3, [r3, #16]
  2b7c18:	4798      	blx	r3
  2b7c1a:	bd10      	pop	{r4, pc}
  2b7c1c:	6922      	ldr	r2, [r4, #16]
  2b7c1e:	23c0      	movs	r3, #192
  2b7c20:	58d0      	ldr	r0, [r2, r3]
  2b7c22:	6803      	ldr	r3, [r0, #0]
  2b7c24:	691b      	ldr	r3, [r3, #16]
  2b7c26:	4798      	blx	r3
  2b7c28:	68e2      	ldr	r2, [r4, #12]
  2b7c2a:	e7ef      	b.n	2b7c0c <_ZN11CWalkingHud4showEv+0x64>
  2b7c2c:	6922      	ldr	r2, [r4, #16]
  2b7c2e:	23b0      	movs	r3, #176
  2b7c30:	58d0      	ldr	r0, [r2, r3]
  2b7c32:	6803      	ldr	r3, [r0, #0]
  2b7c34:	691b      	ldr	r3, [r3, #16]
  2b7c36:	4798      	blx	r3
  2b7c38:	68a3      	ldr	r3, [r4, #8]
  2b7c3a:	68e2      	ldr	r2, [r4, #12]
  2b7c3c:	e7e4      	b.n	2b7c08 <_ZN11CWalkingHud4showEv+0x60>
  2b7c3e:	6922      	ldr	r2, [r4, #16]
  2b7c40:	23d0      	movs	r3, #208
  2b7c42:	58d0      	ldr	r0, [r2, r3]
  2b7c44:	6803      	ldr	r3, [r0, #0]
  2b7c46:	691b      	ldr	r3, [r3, #16]
  2b7c48:	4798      	blx	r3
  2b7c4a:	68a3      	ldr	r3, [r4, #8]
  2b7c4c:	68e2      	ldr	r2, [r4, #12]
  2b7c4e:	e7d9      	b.n	2b7c04 <_ZN11CWalkingHud4showEv+0x5c>
  2b7c50:	6922      	ldr	r2, [r4, #16]
  2b7c52:	23bc      	movs	r3, #188
  2b7c54:	58d0      	ldr	r0, [r2, r3]
  2b7c56:	6803      	ldr	r3, [r0, #0]
  2b7c58:	691b      	ldr	r3, [r3, #16]
  2b7c5a:	4798      	blx	r3
  2b7c5c:	68a3      	ldr	r3, [r4, #8]
  2b7c5e:	68e2      	ldr	r2, [r4, #12]
  2b7c60:	e7ce      	b.n	2b7c00 <_ZN11CWalkingHud4showEv+0x58>
  2b7c62:	6922      	ldr	r2, [r4, #16]
  2b7c64:	23b4      	movs	r3, #180
  2b7c66:	58d0      	ldr	r0, [r2, r3]
  2b7c68:	6803      	ldr	r3, [r0, #0]
  2b7c6a:	691b      	ldr	r3, [r3, #16]
  2b7c6c:	4798      	blx	r3
  2b7c6e:	68a3      	ldr	r3, [r4, #8]
  2b7c70:	68e2      	ldr	r2, [r4, #12]
  2b7c72:	e7c3      	b.n	2b7bfc <_ZN11CWalkingHud4showEv+0x54>
  2b7c74:	6922      	ldr	r2, [r4, #16]
  2b7c76:	23ac      	movs	r3, #172
  2b7c78:	58d0      	ldr	r0, [r2, r3]
  2b7c7a:	6803      	ldr	r3, [r0, #0]
  2b7c7c:	691b      	ldr	r3, [r3, #16]
  2b7c7e:	4798      	blx	r3
  2b7c80:	68a3      	ldr	r3, [r4, #8]
  2b7c82:	68e2      	ldr	r2, [r4, #12]
  2b7c84:	e7b8      	b.n	2b7bf8 <_ZN11CWalkingHud4showEv+0x50>
  2b7c86:	6922      	ldr	r2, [r4, #16]
  2b7c88:	23a8      	movs	r3, #168
  2b7c8a:	58d0      	ldr	r0, [r2, r3]
  2b7c8c:	6803      	ldr	r3, [r0, #0]
  2b7c8e:	691b      	ldr	r3, [r3, #16]
  2b7c90:	4798      	blx	r3
  2b7c92:	68a3      	ldr	r3, [r4, #8]
  2b7c94:	68e2      	ldr	r2, [r4, #12]
  2b7c96:	e7ad      	b.n	2b7bf4 <_ZN11CWalkingHud4showEv+0x4c>
  2b7c98:	6922      	ldr	r2, [r4, #16]
  2b7c9a:	23a4      	movs	r3, #164
  2b7c9c:	58d0      	ldr	r0, [r2, r3]
  2b7c9e:	6803      	ldr	r3, [r0, #0]
  2b7ca0:	691b      	ldr	r3, [r3, #16]
  2b7ca2:	4798      	blx	r3
  2b7ca4:	68a3      	ldr	r3, [r4, #8]
  2b7ca6:	68e2      	ldr	r2, [r4, #12]
  2b7ca8:	e7a2      	b.n	2b7bf0 <_ZN11CWalkingHud4showEv+0x48>
  2b7caa:	6922      	ldr	r2, [r4, #16]
  2b7cac:	23a0      	movs	r3, #160
  2b7cae:	58d0      	ldr	r0, [r2, r3]
  2b7cb0:	6803      	ldr	r3, [r0, #0]
  2b7cb2:	691b      	ldr	r3, [r3, #16]
  2b7cb4:	4798      	blx	r3
  2b7cb6:	68a3      	ldr	r3, [r4, #8]
  2b7cb8:	68e2      	ldr	r2, [r4, #12]
  2b7cba:	e797      	b.n	2b7bec <_ZN11CWalkingHud4showEv+0x44>
  2b7cbc:	6922      	ldr	r2, [r4, #16]
  2b7cbe:	239c      	movs	r3, #156
  2b7cc0:	58d0      	ldr	r0, [r2, r3]
  2b7cc2:	6803      	ldr	r3, [r0, #0]
  2b7cc4:	691b      	ldr	r3, [r3, #16]
  2b7cc6:	4798      	blx	r3
  2b7cc8:	68a3      	ldr	r3, [r4, #8]
  2b7cca:	68e2      	ldr	r2, [r4, #12]
  2b7ccc:	e78c      	b.n	2b7be8 <_ZN11CWalkingHud4showEv+0x40>
  2b7cce:	6923      	ldr	r3, [r4, #16]
  2b7cd0:	6d18      	ldr	r0, [r3, #80]
  2b7cd2:	6803      	ldr	r3, [r0, #0]
  2b7cd4:	691b      	ldr	r3, [r3, #16]
  2b7cd6:	4798      	blx	r3
  2b7cd8:	68a3      	ldr	r3, [r4, #8]
  2b7cda:	68e2      	ldr	r2, [r4, #12]
  2b7cdc:	e781      	b.n	2b7be2 <_ZN11CWalkingHud4showEv+0x3a>
  2b7cde:	6923      	ldr	r3, [r4, #16]
  2b7ce0:	6cd8      	ldr	r0, [r3, #76]
  2b7ce2:	6803      	ldr	r3, [r0, #0]
  2b7ce4:	691b      	ldr	r3, [r3, #16]
  2b7ce6:	4798      	blx	r3
  2b7ce8:	68a3      	ldr	r3, [r4, #8]
  2b7cea:	68e2      	ldr	r2, [r4, #12]
  2b7cec:	e776      	b.n	2b7bdc <_ZN11CWalkingHud4showEv+0x34>
  2b7cee:	6923      	ldr	r3, [r4, #16]
  2b7cf0:	6f18      	ldr	r0, [r3, #112]
  2b7cf2:	6803      	ldr	r3, [r0, #0]
  2b7cf4:	691b      	ldr	r3, [r3, #16]
  2b7cf6:	4798      	blx	r3
  2b7cf8:	68a3      	ldr	r3, [r4, #8]
  2b7cfa:	68e2      	ldr	r2, [r4, #12]
  2b7cfc:	e76b      	b.n	2b7bd6 <_ZN11CWalkingHud4showEv+0x2e>
  2b7cfe:	6923      	ldr	r3, [r4, #16]
  2b7d00:	6ed8      	ldr	r0, [r3, #108]
  2b7d02:	6803      	ldr	r3, [r0, #0]
  2b7d04:	691b      	ldr	r3, [r3, #16]
  2b7d06:	4798      	blx	r3
  2b7d08:	68a3      	ldr	r3, [r4, #8]
  2b7d0a:	68e2      	ldr	r2, [r4, #12]
  2b7d0c:	e760      	b.n	2b7bd0 <_ZN11CWalkingHud4showEv+0x28>
  2b7d0e:	6923      	ldr	r3, [r4, #16]
  2b7d10:	6c98      	ldr	r0, [r3, #72]
  2b7d12:	6803      	ldr	r3, [r0, #0]
  2b7d14:	691b      	ldr	r3, [r3, #16]
  2b7d16:	4798      	blx	r3
  2b7d18:	68a3      	ldr	r3, [r4, #8]
  2b7d1a:	68e2      	ldr	r2, [r4, #12]
  2b7d1c:	e755      	b.n	2b7bca <_ZN11CWalkingHud4showEv+0x22>
  2b7d1e:	6923      	ldr	r3, [r4, #16]
  2b7d20:	6a98      	ldr	r0, [r3, #40]
  2b7d22:	6803      	ldr	r3, [r0, #0]
  2b7d24:	691b      	ldr	r3, [r3, #16]
  2b7d26:	4798      	blx	r3
  2b7d28:	68a3      	ldr	r3, [r4, #8]
  2b7d2a:	68e2      	ldr	r2, [r4, #12]
  2b7d2c:	e74a      	b.n	2b7bc4 <_ZN11CWalkingHud4showEv+0x1c>
