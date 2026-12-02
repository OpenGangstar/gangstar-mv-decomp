/* _ZN7Structs12RadioStation4ReadER10DataStream
 * Structs::RadioStation::Read(DataStream&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54109
 * Address: 0x0036db91  Size: 0xa0
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:Structs; source-marker subsystem differs:audio
 * Source file candidate: RadioStationController.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54109
 * Status: analysis listing
 */

0036db90 <_ZN7Structs12RadioStation4ReadER10DataStream>:
  36db90:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  36db92:	4657      	mov	r7, sl
  36db94:	4646      	mov	r6, r8
  36db96:	b4c0      	push	{r6, r7}
  36db98:	4b23      	ldr	r3, [pc, #140]	(36dc28 <_ZN7Structs12RadioStation4ReadER10DataStream+0x98>)
  36db9a:	1c04      	adds	r4, r0, #0
  36db9c:	1c08      	adds	r0, r1, #0
  36db9e:	4698      	mov	r8, r3
  36dba0:	1c0f      	adds	r7, r1, #0
  36dba2:	f7fb fd5f 	bl	369664 <_ZN10DataStream7ReadIntEv>
  36dba6:	4b21      	ldr	r3, [pc, #132]	(36dc2c <_ZN7Structs12RadioStation4ReadER10DataStream+0x9c>)
  36dba8:	44f8      	add	r8, pc
  36dbaa:	4641      	mov	r1, r8
  36dbac:	469a      	mov	sl, r3
  36dbae:	6020      	str	r0, [r4, #0]
  36dbb0:	2302      	movs	r3, #2
  36dbb2:	0080      	lsls	r0, r0, #2
  36dbb4:	4451      	add	r1, sl
  36dbb6:	220b      	movs	r2, #11
  36dbb8:	f713 fcb2 	bl	281520 <_Z11CustomAllocjPKcii>
  36dbbc:	6823      	ldr	r3, [r4, #0]
  36dbbe:	1c06      	adds	r6, r0, #0
  36dbc0:	6060      	str	r0, [r4, #4]
  36dbc2:	2b00      	cmp	r3, #0
  36dbc4:	dd0b      	ble.n	36dbde <_ZN7Structs12RadioStation4ReadER10DataStream+0x4e>
  36dbc6:	2500      	movs	r5, #0
  36dbc8:	e000      	b.n	36dbcc <_ZN7Structs12RadioStation4ReadER10DataStream+0x3c>
  36dbca:	6866      	ldr	r6, [r4, #4]
  36dbcc:	1c38      	adds	r0, r7, #0
  36dbce:	f7fb fd49 	bl	369664 <_ZN10DataStream7ReadIntEv>
  36dbd2:	00ab      	lsls	r3, r5, #2
  36dbd4:	5198      	str	r0, [r3, r6]
  36dbd6:	6823      	ldr	r3, [r4, #0]
  36dbd8:	3501      	adds	r5, #1
  36dbda:	42ab      	cmp	r3, r5
  36dbdc:	dcf5      	bgt.n	36dbca <_ZN7Structs12RadioStation4ReadER10DataStream+0x3a>
  36dbde:	1c38      	adds	r0, r7, #0
  36dbe0:	f7fb fd40 	bl	369664 <_ZN10DataStream7ReadIntEv>
  36dbe4:	4641      	mov	r1, r8
  36dbe6:	60a0      	str	r0, [r4, #8]
  36dbe8:	2302      	movs	r3, #2
  36dbea:	0080      	lsls	r0, r0, #2
  36dbec:	4451      	add	r1, sl
  36dbee:	2211      	movs	r2, #17
  36dbf0:	f713 fc96 	bl	281520 <_Z11CustomAllocjPKcii>
  36dbf4:	68a3      	ldr	r3, [r4, #8]
  36dbf6:	1c06      	adds	r6, r0, #0
  36dbf8:	60e0      	str	r0, [r4, #12]
  36dbfa:	2b00      	cmp	r3, #0
  36dbfc:	dd0b      	ble.n	36dc16 <_ZN7Structs12RadioStation4ReadER10DataStream+0x86>
  36dbfe:	2500      	movs	r5, #0
  36dc00:	e000      	b.n	36dc04 <_ZN7Structs12RadioStation4ReadER10DataStream+0x74>
  36dc02:	68e6      	ldr	r6, [r4, #12]
  36dc04:	1c38      	adds	r0, r7, #0
  36dc06:	f7fb fd2d 	bl	369664 <_ZN10DataStream7ReadIntEv>
  36dc0a:	00ab      	lsls	r3, r5, #2
  36dc0c:	5198      	str	r0, [r3, r6]
  36dc0e:	68a3      	ldr	r3, [r4, #8]
  36dc10:	3501      	adds	r5, #1
  36dc12:	42ab      	cmp	r3, r5
  36dc14:	dcf5      	bgt.n	36dc02 <_ZN7Structs12RadioStation4ReadER10DataStream+0x72>
  36dc16:	1c38      	adds	r0, r7, #0
  36dc18:	f7fb fd24 	bl	369664 <_ZN10DataStream7ReadIntEv>
  36dc1c:	6120      	str	r0, [r4, #16]
  36dc1e:	bc0c      	pop	{r2, r3}
  36dc20:	4690      	mov	r8, r2
  36dc22:	469a      	mov	sl, r3
  36dc24:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  36dc26:	46c0      	nop			(mov r8, r8)
  36dc28:	00305fdc 	.word	0x00305fdc
  36dc2c:	fff51634 	.word	0xfff51634
