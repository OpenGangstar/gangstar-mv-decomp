/* _ZN20OnFootControlHandler18handleAccelerationEPK14EvAcceleration
 * OnFootControlHandler::handleAcceleration(EvAcceleration const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69055
 * Address: 0x002c2b15  Size: 0x78
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:OnFootControlHandler
 * Source file candidate: OnFootControlHandler.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69055
 * Status: analysis listing
 */

002c2b14 <_ZN20OnFootControlHandler18handleAccelerationEPK14EvAcceleration>:
  2c2b14:	b570      	push	{r4, r5, r6, lr}
  2c2b16:	680b      	ldr	r3, [r1, #0]
  2c2b18:	1c06      	adds	r6, r0, #0
  2c2b1a:	1c0d      	adds	r5, r1, #0
  2c2b1c:	689b      	ldr	r3, [r3, #8]
  2c2b1e:	1c08      	adds	r0, r1, #0
  2c2b20:	4798      	blx	r3
  2c2b22:	68ad      	ldr	r5, [r5, #8]
  2c2b24:	4c14      	ldr	r4, [pc, #80]	(2c2b78 <_ZN20OnFootControlHandler18handleAccelerationEPK14EvAcceleration+0x64>)
  2c2b26:	68f1      	ldr	r1, [r6, #12]
  2c2b28:	1c28      	adds	r0, r5, #0
  2c2b2a:	f7bb eebc 	blx	27e8a4 <_stack+0x1fe8a4>
  2c2b2e:	60f5      	str	r5, [r6, #12]
  2c2b30:	4912      	ldr	r1, [pc, #72]	(2c2b7c <_ZN20OnFootControlHandler18handleAccelerationEPK14EvAcceleration+0x68>)
  2c2b32:	447c      	add	r4, pc
  2c2b34:	f7bc e854 	blx	27ebe0 <_stack+0x1febe0>
  2c2b38:	2800      	cmp	r0, #0
  2c2b3a:	d00b      	beq.n	2c2b54 <_ZN20OnFootControlHandler18handleAccelerationEPK14EvAcceleration+0x40>
  2c2b3c:	4d10      	ldr	r5, [pc, #64]	(2c2b80 <_ZN20OnFootControlHandler18handleAccelerationEPK14EvAcceleration+0x6c>)
  2c2b3e:	5963      	ldr	r3, [r4, r5]
  2c2b40:	6818      	ldr	r0, [r3, #0]
  2c2b42:	4b10      	ldr	r3, [pc, #64]	(2c2b84 <_ZN20OnFootControlHandler18handleAccelerationEPK14EvAcceleration+0x70>)
  2c2b44:	5cc3      	ldrb	r3, [r0, r3]
  2c2b46:	2b00      	cmp	r3, #0
  2c2b48:	d007      	beq.n	2c2b5a <_ZN20OnFootControlHandler18handleAccelerationEPK14EvAcceleration+0x46>
  2c2b4a:	6872      	ldr	r2, [r6, #4]
  2c2b4c:	4b0e      	ldr	r3, [pc, #56]	(2c2b88 <_ZN20OnFootControlHandler18handleAccelerationEPK14EvAcceleration+0x74>)
  2c2b4e:	2101      	movs	r1, #1
  2c2b50:	54d1      	strb	r1, [r2, r3]
  2c2b52:	bd70      	pop	{r4, r5, r6, pc}
  2c2b54:	4d0a      	ldr	r5, [pc, #40]	(2c2b80 <_ZN20OnFootControlHandler18handleAccelerationEPK14EvAcceleration+0x6c>)
  2c2b56:	5963      	ldr	r3, [r4, r5]
  2c2b58:	6818      	ldr	r0, [r3, #0]
  2c2b5a:	6803      	ldr	r3, [r0, #0]
  2c2b5c:	216a      	movs	r1, #106
  2c2b5e:	6adb      	ldr	r3, [r3, #44]
  2c2b60:	4798      	blx	r3
  2c2b62:	2800      	cmp	r0, #0
  2c2b64:	d1f1      	bne.n	2c2b4a <_ZN20OnFootControlHandler18handleAccelerationEPK14EvAcceleration+0x36>
  2c2b66:	5963      	ldr	r3, [r4, r5]
  2c2b68:	2170      	movs	r1, #112
  2c2b6a:	6818      	ldr	r0, [r3, #0]
  2c2b6c:	6803      	ldr	r3, [r0, #0]
  2c2b6e:	6adb      	ldr	r3, [r3, #44]
  2c2b70:	4798      	blx	r3
  2c2b72:	2800      	cmp	r0, #0
  2c2b74:	d0ed      	beq.n	2c2b52 <_ZN20OnFootControlHandler18handleAccelerationEPK14EvAcceleration+0x3e>
  2c2b76:	e7e8      	b.n	2c2b4a <_ZN20OnFootControlHandler18handleAccelerationEPK14EvAcceleration+0x36>
  2c2b78:	003b1052 	.word	0x003b1052
  2c2b7c:	be99999a 	.word	0xbe99999a
  2c2b80:	00002844 	.word	0x00002844
  2c2b84:	0000071c 	.word	0x0000071c
  2c2b88:	00000666 	.word	0x00000666
