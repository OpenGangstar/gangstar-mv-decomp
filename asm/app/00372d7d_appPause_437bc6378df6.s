/* appPause
 * appPause
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68971
 * Address: 0x00372d7d  Size: 0x94
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: Android/JNI platform entry point
 * Source file candidate: Android_app.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68971
 * Status: analysis listing
 */

00372d7c <appPause>:
  372d7c:	b570      	push	{r4, r5, r6, lr}
  372d7e:	4c1b      	ldr	r4, [pc, #108]	(372dec <appPause+0x70>)
  372d80:	4b1b      	ldr	r3, [pc, #108]	(372df0 <appPause+0x74>)
  372d82:	2201      	movs	r2, #1
  372d84:	447c      	add	r4, pc
  372d86:	58e3      	ldr	r3, [r4, r3]
  372d88:	701a      	strb	r2, [r3, #0]
  372d8a:	2801      	cmp	r0, #1
  372d8c:	d002      	beq.n	372d94 <appPause+0x18>
  372d8e:	2802      	cmp	r0, #2
  372d90:	d015      	beq.n	372dbe <appPause+0x42>
  372d92:	bd70      	pop	{r4, r5, r6, pc}
  372d94:	2901      	cmp	r1, #1
  372d96:	dd19      	ble.n	372dcc <appPause+0x50>
  372d98:	4e16      	ldr	r6, [pc, #88]	(372df4 <appPause+0x78>)
  372d9a:	4917      	ldr	r1, [pc, #92]	(372df8 <appPause+0x7c>)
  372d9c:	19a6      	adds	r6, r4, r6
  372d9e:	1861      	adds	r1, r4, r1
  372da0:	1c30      	adds	r0, r6, #0
  372da2:	f000 fd3d 	bl	373820 <appDebugLog>
  372da6:	f1a2 fa59 	bl	51525c <_Z11PauseDueIntv>
  372daa:	4b14      	ldr	r3, [pc, #80]	(372dfc <appPause+0x80>)
  372dac:	58e5      	ldr	r5, [r4, r3]
  372dae:	782b      	ldrb	r3, [r5, #0]
  372db0:	2b00      	cmp	r3, #0
  372db2:	d111      	bne.n	372dd8 <appPause+0x5c>
  372db4:	4b12      	ldr	r3, [pc, #72]	(372e00 <appPause+0x84>)
  372db6:	2201      	movs	r2, #1
  372db8:	58e3      	ldr	r3, [r4, r3]
  372dba:	701a      	strb	r2, [r3, #0]
  372dbc:	e7e9      	b.n	372d92 <appPause+0x16>
  372dbe:	480d      	ldr	r0, [pc, #52]	(372df4 <appPause+0x78>)
  372dc0:	4910      	ldr	r1, [pc, #64]	(372e04 <appPause+0x88>)
  372dc2:	1820      	adds	r0, r4, r0
  372dc4:	1861      	adds	r1, r4, r1
  372dc6:	f000 fd2b 	bl	373820 <appDebugLog>
  372dca:	e7e2      	b.n	372d92 <appPause+0x16>
  372dcc:	4b0e      	ldr	r3, [pc, #56]	(372e08 <appPause+0x8c>)
  372dce:	58e3      	ldr	r3, [r4, r3]
  372dd0:	681b      	ldr	r3, [r3, #0]
  372dd2:	2b00      	cmp	r3, #0
  372dd4:	dce0      	bgt.n	372d98 <appPause+0x1c>
  372dd6:	e7dc      	b.n	372d92 <appPause+0x16>
  372dd8:	f727 fb18 	bl	29a40c <_Z7IGP_Endv>
  372ddc:	490b      	ldr	r1, [pc, #44]	(372e0c <appPause+0x90>)
  372dde:	1c30      	adds	r0, r6, #0
  372de0:	1861      	adds	r1, r4, r1
  372de2:	f000 fd1d 	bl	373820 <appDebugLog>
  372de6:	2301      	movs	r3, #1
  372de8:	702b      	strb	r3, [r5, #0]
  372dea:	e7e3      	b.n	372db4 <appPause+0x38>
  372dec:	00300e00 	.word	0x00300e00
  372df0:	00000a90 	.word	0x00000a90
  372df4:	fff43a64 	.word	0xfff43a64
  372df8:	fff51fc0 	.word	0xfff51fc0
  372dfc:	000021fc 	.word	0x000021fc
  372e00:	00001248 	.word	0x00001248
  372e04:	fff51fe8 	.word	0xfff51fe8
  372e08:	00002b0c 	.word	0x00002b0c
  372e0c:	fff51fd4 	.word	0xfff51fd4
