/* _ZN8RenderFX15DepthSearchData4InitEPN7gameswf9characterEPKc
 * RenderFX::DepthSearchData::Init(gameswf::character*, char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48066
 * Address: 0x003b0c81  Size: 0x90
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:RenderFX; source-marker subsystem differs:ui
 * Source file candidate: menufx.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48066
 * Status: analysis listing
 */

003b0c80 <_ZN8RenderFX15DepthSearchData4InitEPN7gameswf9characterEPKc>:
  3b0c80:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  3b0c82:	6943      	ldr	r3, [r0, #20]
  3b0c84:	1c04      	adds	r4, r0, #0
  3b0c86:	1c0f      	adds	r7, r1, #0
  3b0c88:	1c16      	adds	r6, r2, #0
  3b0c8a:	2b00      	cmp	r3, #0
  3b0c8c:	dd33      	ble.n	3b0cf6 <_ZN8RenderFX15DepthSearchData4InitEPN7gameswf9characterEPKc+0x76>
  3b0c8e:	2300      	movs	r3, #0
  3b0c90:	6163      	str	r3, [r4, #20]
  3b0c92:	6863      	ldr	r3, [r4, #4]
  3b0c94:	2b00      	cmp	r3, #0
  3b0c96:	dd23      	ble.n	3b0ce0 <_ZN8RenderFX15DepthSearchData4InitEPN7gameswf9characterEPKc+0x60>
  3b0c98:	68a2      	ldr	r2, [r4, #8]
  3b0c9a:	2300      	movs	r3, #0
  3b0c9c:	6063      	str	r3, [r4, #4]
  3b0c9e:	6965      	ldr	r5, [r4, #20]
  3b0ca0:	2a00      	cmp	r2, #0
  3b0ca2:	dd16      	ble.n	3b0cd2 <_ZN8RenderFX15DepthSearchData4InitEPN7gameswf9characterEPKc+0x52>
  3b0ca4:	6822      	ldr	r2, [r4, #0]
  3b0ca6:	50d5      	str	r5, [r2, r3]
  3b0ca8:	2301      	movs	r3, #1
  3b0caa:	6063      	str	r3, [r4, #4]
  3b0cac:	6963      	ldr	r3, [r4, #20]
  3b0cae:	69a2      	ldr	r2, [r4, #24]
  3b0cb0:	1c5d      	adds	r5, r3, #1
  3b0cb2:	4295      	cmp	r5, r2
  3b0cb4:	dd06      	ble.n	3b0cc4 <_ZN8RenderFX15DepthSearchData4InitEPN7gameswf9characterEPKc+0x44>
  3b0cb6:	1c20      	adds	r0, r4, #0
  3b0cb8:	1069      	asrs	r1, r5, #1
  3b0cba:	3010      	adds	r0, #16
  3b0cbc:	1949      	adds	r1, r1, r5
  3b0cbe:	f7ff ffbd 	bl	3b0c3c <_ZN7gameswf5arrayIN8RenderFX16DepthSearchEntryEE7reserveEi>
  3b0cc2:	6963      	ldr	r3, [r4, #20]
  3b0cc4:	6922      	ldr	r2, [r4, #16]
  3b0cc6:	00db      	lsls	r3, r3, #3
  3b0cc8:	18d3      	adds	r3, r2, r3
  3b0cca:	605e      	str	r6, [r3, #4]
  3b0ccc:	601f      	str	r7, [r3, #0]
  3b0cce:	6165      	str	r5, [r4, #20]
  3b0cd0:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  3b0cd2:	1c20      	adds	r0, r4, #0
  3b0cd4:	2101      	movs	r1, #1
  3b0cd6:	f7a8 f887 	bl	358de8 <_ZN7gameswf5arrayIiE7reserveEi>
  3b0cda:	6863      	ldr	r3, [r4, #4]
  3b0cdc:	009b      	lsls	r3, r3, #2
  3b0cde:	e7e1      	b.n	3b0ca4 <_ZN8RenderFX15DepthSearchData4InitEPN7gameswf9characterEPKc+0x24>
  3b0ce0:	2b00      	cmp	r3, #0
  3b0ce2:	dad9      	bge.n	3b0c98 <_ZN8RenderFX15DepthSearchData4InitEPN7gameswf9characterEPKc+0x18>
  3b0ce4:	009a      	lsls	r2, r3, #2
  3b0ce6:	2000      	movs	r0, #0
  3b0ce8:	6821      	ldr	r1, [r4, #0]
  3b0cea:	3301      	adds	r3, #1
  3b0cec:	5088      	str	r0, [r1, r2]
  3b0cee:	3204      	adds	r2, #4
  3b0cf0:	2b00      	cmp	r3, #0
  3b0cf2:	d1f9      	bne.n	3b0ce8 <_ZN8RenderFX15DepthSearchData4InitEPN7gameswf9characterEPKc+0x68>
  3b0cf4:	e7d0      	b.n	3b0c98 <_ZN8RenderFX15DepthSearchData4InitEPN7gameswf9characterEPKc+0x18>
  3b0cf6:	2b00      	cmp	r3, #0
  3b0cf8:	dac9      	bge.n	3b0c8e <_ZN8RenderFX15DepthSearchData4InitEPN7gameswf9characterEPKc+0xe>
  3b0cfa:	00da      	lsls	r2, r3, #3
  3b0cfc:	2000      	movs	r0, #0
  3b0cfe:	6921      	ldr	r1, [r4, #16]
  3b0d00:	3301      	adds	r3, #1
  3b0d02:	1889      	adds	r1, r1, r2
  3b0d04:	6008      	str	r0, [r1, #0]
  3b0d06:	6048      	str	r0, [r1, #4]
  3b0d08:	3208      	adds	r2, #8
  3b0d0a:	2b00      	cmp	r3, #0
  3b0d0c:	d1f7      	bne.n	3b0cfe <_ZN8RenderFX15DepthSearchData4InitEPN7gameswf9characterEPKc+0x7e>
  3b0d0e:	e7be      	b.n	3b0c8e <_ZN8RenderFX15DepthSearchData4InitEPN7gameswf9characterEPKc+0xe>
