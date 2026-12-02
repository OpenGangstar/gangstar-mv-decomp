/* _ZN8RenderFXD1Ev
 * RenderFX::~RenderFX()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57999
 * Address: 0x003b2b75  Size: 0x9c
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:RenderFX; source-marker subsystem differs:ui
 * Source file candidate: menufx.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57999
 * Status: analysis listing
 */

003b2b74 <_ZN8RenderFXD1Ev>:
  3b2b74:	b570      	push	{r4, r5, r6, lr}
  3b2b76:	4b24      	ldr	r3, [pc, #144]	(3b2c08 <_ZN8RenderFXD1Ev+0x94>)
  3b2b78:	4a24      	ldr	r2, [pc, #144]	(3b2c0c <_ZN8RenderFXD1Ev+0x98>)
  3b2b7a:	1c05      	adds	r5, r0, #0
  3b2b7c:	447b      	add	r3, pc
  3b2b7e:	589a      	ldr	r2, [r3, r2]
  3b2b80:	1c2c      	adds	r4, r5, #0
  3b2b82:	1c2e      	adds	r6, r5, #0
  3b2b84:	3208      	adds	r2, #8
  3b2b86:	6002      	str	r2, [r0, #0]
  3b2b88:	f7fe fe3c 	bl	3b1804 <_ZN8RenderFX6UnloadEv>
  3b2b8c:	34d0      	adds	r4, #208
  3b2b8e:	3630      	adds	r6, #48
  3b2b90:	1c20      	adds	r0, r4, #0
  3b2b92:	3c28      	subs	r4, #40
  3b2b94:	f7ff f91c 	bl	3b1dd0 <_ZN8RenderFX10ControllerD1Ev>
  3b2b98:	42b4      	cmp	r4, r6
  3b2b9a:	d1f9      	bne.n	3b2b90 <_ZN8RenderFXD1Ev+0x1c>
  3b2b9c:	2344      	movs	r3, #68
  3b2b9e:	56eb      	ldrsb	r3, [r5, r3]
  3b2ba0:	3301      	adds	r3, #1
  3b2ba2:	d020      	beq.n	3b2be6 <_ZN8RenderFXD1Ev+0x72>
  3b2ba4:	6be8      	ldr	r0, [r5, #60]
  3b2ba6:	2800      	cmp	r0, #0
  3b2ba8:	d001      	beq.n	3b2bae <_ZN8RenderFXD1Ev+0x3a>
  3b2baa:	f7c8 fd29 	bl	37b600 <_ZN7gameswf11ref_counted8drop_refEv>
  3b2bae:	6ba8      	ldr	r0, [r5, #56]
  3b2bb0:	2800      	cmp	r0, #0
  3b2bb2:	d001      	beq.n	3b2bb8 <_ZN8RenderFXD1Ev+0x44>
  3b2bb4:	f7c8 fd24 	bl	37b600 <_ZN7gameswf11ref_counted8drop_refEv>
  3b2bb8:	1c28      	adds	r0, r5, #0
  3b2bba:	1c2c      	adds	r4, r5, #0
  3b2bbc:	3414      	adds	r4, #20
  3b2bbe:	3018      	adds	r0, #24
  3b2bc0:	f7fe f8a6 	bl	3b0d10 <_ZN8RenderFX15DepthSearchDataD1Ev>
  3b2bc4:	1c20      	adds	r0, r4, #0
  3b2bc6:	f7ff fd3f 	bl	3b2648 <_ZN8RenderFX11SearchIndex5ClearEv>
  3b2bca:	1c20      	adds	r0, r4, #0
  3b2bcc:	f7ff fd00 	bl	3b25d0 <_ZN7gameswf4hashINS_9tu_stringEPNS_5arrayIN8RenderFX11SearchIndex5EntryEEENS_19string_hash_functorIS1_EEE5clearEv>
  3b2bd0:	68ab      	ldr	r3, [r5, #8]
  3b2bd2:	1d28      	adds	r0, r5, #4
  3b2bd4:	2b00      	cmp	r3, #0
  3b2bd6:	dd0b      	ble.n	3b2bf0 <_ZN8RenderFXD1Ev+0x7c>
  3b2bd8:	2300      	movs	r3, #0
  3b2bda:	60ab      	str	r3, [r5, #8]
  3b2bdc:	2100      	movs	r1, #0
  3b2bde:	f7c4 ffdd 	bl	377b9c <_ZN7gameswf5arrayIPNS_9characterEE7reserveEi>
  3b2be2:	1c28      	adds	r0, r5, #0
  3b2be4:	bd70      	pop	{r4, r5, r6, pc}
  3b2be6:	6d28      	ldr	r0, [r5, #80]
  3b2be8:	6ce9      	ldr	r1, [r5, #76]
  3b2bea:	f7c4 fe3b 	bl	377864 <_ZN7gameswf13free_internalEPvj>
  3b2bee:	e7d9      	b.n	3b2ba4 <_ZN8RenderFXD1Ev+0x30>
  3b2bf0:	2b00      	cmp	r3, #0
  3b2bf2:	daf1      	bge.n	3b2bd8 <_ZN8RenderFXD1Ev+0x64>
  3b2bf4:	009a      	lsls	r2, r3, #2
  3b2bf6:	2400      	movs	r4, #0
  3b2bf8:	6869      	ldr	r1, [r5, #4]
  3b2bfa:	3301      	adds	r3, #1
  3b2bfc:	508c      	str	r4, [r1, r2]
  3b2bfe:	3204      	adds	r2, #4
  3b2c00:	2b00      	cmp	r3, #0
  3b2c02:	d1f9      	bne.n	3b2bf8 <_ZN8RenderFXD1Ev+0x84>
  3b2c04:	e7e8      	b.n	3b2bd8 <_ZN8RenderFXD1Ev+0x64>
  3b2c06:	46c0      	nop			(mov r8, r8)
  3b2c08:	002c1008 	.word	0x002c1008
  3b2c0c:	000034c8 	.word	0x000034c8
