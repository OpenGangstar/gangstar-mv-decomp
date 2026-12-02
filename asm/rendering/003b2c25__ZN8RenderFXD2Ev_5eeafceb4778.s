/* _ZN8RenderFXD2Ev
 * RenderFX::~RenderFX()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70648
 * Address: 0x003b2c25  Size: 0x9c
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:RenderFX; source-marker subsystem differs:ui
 * Source file candidate: menufx.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70648
 * Status: analysis listing
 */

003b2c24 <_ZN8RenderFXD2Ev>:
  3b2c24:	b570      	push	{r4, r5, r6, lr}
  3b2c26:	4b24      	ldr	r3, [pc, #144]	(3b2cb8 <_ZN8RenderFXD2Ev+0x94>)
  3b2c28:	4a24      	ldr	r2, [pc, #144]	(3b2cbc <_ZN8RenderFXD2Ev+0x98>)
  3b2c2a:	1c05      	adds	r5, r0, #0
  3b2c2c:	447b      	add	r3, pc
  3b2c2e:	589a      	ldr	r2, [r3, r2]
  3b2c30:	1c2c      	adds	r4, r5, #0
  3b2c32:	1c2e      	adds	r6, r5, #0
  3b2c34:	3208      	adds	r2, #8
  3b2c36:	6002      	str	r2, [r0, #0]
  3b2c38:	f7fe fde4 	bl	3b1804 <_ZN8RenderFX6UnloadEv>
  3b2c3c:	34d0      	adds	r4, #208
  3b2c3e:	3630      	adds	r6, #48
  3b2c40:	1c20      	adds	r0, r4, #0
  3b2c42:	3c28      	subs	r4, #40
  3b2c44:	f7ff f8c4 	bl	3b1dd0 <_ZN8RenderFX10ControllerD1Ev>
  3b2c48:	42b4      	cmp	r4, r6
  3b2c4a:	d1f9      	bne.n	3b2c40 <_ZN8RenderFXD2Ev+0x1c>
  3b2c4c:	2344      	movs	r3, #68
  3b2c4e:	56eb      	ldrsb	r3, [r5, r3]
  3b2c50:	3301      	adds	r3, #1
  3b2c52:	d020      	beq.n	3b2c96 <_ZN8RenderFXD2Ev+0x72>
  3b2c54:	6be8      	ldr	r0, [r5, #60]
  3b2c56:	2800      	cmp	r0, #0
  3b2c58:	d001      	beq.n	3b2c5e <_ZN8RenderFXD2Ev+0x3a>
  3b2c5a:	f7c8 fcd1 	bl	37b600 <_ZN7gameswf11ref_counted8drop_refEv>
  3b2c5e:	6ba8      	ldr	r0, [r5, #56]
  3b2c60:	2800      	cmp	r0, #0
  3b2c62:	d001      	beq.n	3b2c68 <_ZN8RenderFXD2Ev+0x44>
  3b2c64:	f7c8 fccc 	bl	37b600 <_ZN7gameswf11ref_counted8drop_refEv>
  3b2c68:	1c28      	adds	r0, r5, #0
  3b2c6a:	1c2c      	adds	r4, r5, #0
  3b2c6c:	3414      	adds	r4, #20
  3b2c6e:	3018      	adds	r0, #24
  3b2c70:	f7fe f84e 	bl	3b0d10 <_ZN8RenderFX15DepthSearchDataD1Ev>
  3b2c74:	1c20      	adds	r0, r4, #0
  3b2c76:	f7ff fce7 	bl	3b2648 <_ZN8RenderFX11SearchIndex5ClearEv>
  3b2c7a:	1c20      	adds	r0, r4, #0
  3b2c7c:	f7ff fca8 	bl	3b25d0 <_ZN7gameswf4hashINS_9tu_stringEPNS_5arrayIN8RenderFX11SearchIndex5EntryEEENS_19string_hash_functorIS1_EEE5clearEv>
  3b2c80:	68ab      	ldr	r3, [r5, #8]
  3b2c82:	1d28      	adds	r0, r5, #4
  3b2c84:	2b00      	cmp	r3, #0
  3b2c86:	dd0b      	ble.n	3b2ca0 <_ZN8RenderFXD2Ev+0x7c>
  3b2c88:	2300      	movs	r3, #0
  3b2c8a:	60ab      	str	r3, [r5, #8]
  3b2c8c:	2100      	movs	r1, #0
  3b2c8e:	f7c4 ff85 	bl	377b9c <_ZN7gameswf5arrayIPNS_9characterEE7reserveEi>
  3b2c92:	1c28      	adds	r0, r5, #0
  3b2c94:	bd70      	pop	{r4, r5, r6, pc}
  3b2c96:	6d28      	ldr	r0, [r5, #80]
  3b2c98:	6ce9      	ldr	r1, [r5, #76]
  3b2c9a:	f7c4 fde3 	bl	377864 <_ZN7gameswf13free_internalEPvj>
  3b2c9e:	e7d9      	b.n	3b2c54 <_ZN8RenderFXD2Ev+0x30>
  3b2ca0:	2b00      	cmp	r3, #0
  3b2ca2:	daf1      	bge.n	3b2c88 <_ZN8RenderFXD2Ev+0x64>
  3b2ca4:	009a      	lsls	r2, r3, #2
  3b2ca6:	2400      	movs	r4, #0
  3b2ca8:	6869      	ldr	r1, [r5, #4]
  3b2caa:	3301      	adds	r3, #1
  3b2cac:	508c      	str	r4, [r1, r2]
  3b2cae:	3204      	adds	r2, #4
  3b2cb0:	2b00      	cmp	r3, #0
  3b2cb2:	d1f9      	bne.n	3b2ca8 <_ZN8RenderFXD2Ev+0x84>
  3b2cb4:	e7e8      	b.n	3b2c88 <_ZN8RenderFXD2Ev+0x64>
  3b2cb6:	46c0      	nop			(mov r8, r8)
  3b2cb8:	002c0f58 	.word	0x002c0f58
  3b2cbc:	000034c8 	.word	0x000034c8
