/* _ZN15TaxiSideMission5beginEN6glitch4core8vector3dIfEEiRiRf
 * TaxiSideMission::begin(glitch::core::vector3d<float>, int, int&, float&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57779
 * Address: 0x002e4ae9  Size: 0x124
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:TaxiSideMission
 * Source file candidate: TaxiSideMission.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57779
 * Status: analysis listing
 */

002e4ae8 <_ZN15TaxiSideMission5beginEN6glitch4core8vector3dIfEEiRiRf>:
  2e4ae8:	b5f0      	push	{r4, r5, r6, r7, lr}
  2e4aea:	4657      	mov	r7, sl
  2e4aec:	4646      	mov	r6, r8
  2e4aee:	b4c0      	push	{r6, r7}
  2e4af0:	1c1e      	adds	r6, r3, #0
  2e4af2:	2301      	movs	r3, #1
  2e4af4:	7703      	strb	r3, [r0, #28]
  2e4af6:	23c8      	movs	r3, #200
  2e4af8:	b09b      	sub	sp, #108
  2e4afa:	005b      	lsls	r3, r3, #1
  2e4afc:	6082      	str	r2, [r0, #8]
  2e4afe:	9300      	str	r3, [sp, #0]
  2e4b00:	2396      	movs	r3, #150
  2e4b02:	009b      	lsls	r3, r3, #2
  2e4b04:	9301      	str	r3, [sp, #4]
  2e4b06:	23af      	movs	r3, #175
  2e4b08:	009b      	lsls	r3, r3, #2
  2e4b0a:	9302      	str	r3, [sp, #8]
  2e4b0c:	2396      	movs	r3, #150
  2e4b0e:	1c04      	adds	r4, r0, #0
  2e4b10:	1c0d      	adds	r5, r1, #0
  2e4b12:	a818      	add	r0, sp, #96
  2e4b14:	a917      	add	r1, sp, #92
  2e4b16:	005b      	lsls	r3, r3, #1
  2e4b18:	f7fe fdb8 	bl	2e368c <_ZN11SideMission8getRangeERfS0_iiiii>
  2e4b1c:	682b      	ldr	r3, [r5, #0]
  2e4b1e:	a914      	add	r1, sp, #80
  2e4b20:	4f38      	ldr	r7, [pc, #224]	(2e4c04 <_ZN15TaxiSideMission5beginEN6glitch4core8vector3dIfEEiRiRf+0x11c>)
  2e4b22:	9314      	str	r3, [sp, #80]
  2e4b24:	686b      	ldr	r3, [r5, #4]
  2e4b26:	447f      	add	r7, pc
  2e4b28:	2266      	movs	r2, #102
  2e4b2a:	604b      	str	r3, [r1, #4]
  2e4b2c:	68ab      	ldr	r3, [r5, #8]
  2e4b2e:	446a      	add	r2, sp
  2e4b30:	4690      	mov	r8, r2
  2e4b32:	608b      	str	r3, [r1, #8]
  2e4b34:	4b34      	ldr	r3, [pc, #208]	(2e4c08 <_ZN15TaxiSideMission5beginEN6glitch4core8vector3dIfEEiRiRf+0x120>)
  2e4b36:	202f      	movs	r0, #47
  2e4b38:	58ff      	ldr	r7, [r7, r3]
  2e4b3a:	883b      	ldrh	r3, [r7, #0]
  2e4b3c:	9201      	str	r2, [sp, #4]
  2e4b3e:	9a18      	ldr	r2, [sp, #96]
  2e4b40:	9300      	str	r3, [sp, #0]
  2e4b42:	9b17      	ldr	r3, [sp, #92]
  2e4b44:	f7ff f9cc 	bl	2e3ee0 <_ZN11SideMission13addCheckpointEiN6glitch4core8vector3dIfEEfftRt>
  2e4b48:	ab11      	add	r3, sp, #68
  2e4b4a:	6220      	str	r0, [r4, #32]
  2e4b4c:	469a      	mov	sl, r3
  2e4b4e:	6803      	ldr	r3, [r0, #0]
  2e4b50:	1c01      	adds	r1, r0, #0
  2e4b52:	4650      	mov	r0, sl
  2e4b54:	6ddb      	ldr	r3, [r3, #92]
  2e4b56:	4798      	blx	r3
  2e4b58:	883b      	ldrh	r3, [r7, #0]
  2e4b5a:	4642      	mov	r2, r8
  2e4b5c:	2101      	movs	r1, #1
  2e4b5e:	9300      	str	r3, [sp, #0]
  2e4b60:	8813      	ldrh	r3, [r2, #0]
  2e4b62:	4249      	negs	r1, r1
  2e4b64:	1c0a      	adds	r2, r1, #0
  2e4b66:	9301      	str	r3, [sp, #4]
  2e4b68:	1c20      	adds	r0, r4, #0
  2e4b6a:	4653      	mov	r3, sl
  2e4b6c:	f7ff f87a 	bl	2e3c64 <_ZN11SideMission6addNPCEiiN6glitch4core8vector3dIfEEtt>
  2e4b70:	69a0      	ldr	r0, [r4, #24]
  2e4b72:	2101      	movs	r1, #1
  2e4b74:	f028 fa48 	bl	30d008 <_ZN9Character8shutDownEb>
  2e4b78:	69a0      	ldr	r0, [r4, #24]
  2e4b7a:	2106      	movs	r1, #6
  2e4b7c:	23c4      	movs	r3, #196
  2e4b7e:	6802      	ldr	r2, [r0, #0]
  2e4b80:	9100      	str	r1, [sp, #0]
  2e4b82:	217d      	movs	r1, #125
  2e4b84:	9101      	str	r1, [sp, #4]
  2e4b86:	2100      	movs	r1, #0
  2e4b88:	9102      	str	r1, [sp, #8]
  2e4b8a:	005b      	lsls	r3, r3, #1
  2e4b8c:	58d7      	ldr	r7, [r2, r3]
  2e4b8e:	22fe      	movs	r2, #254
  2e4b90:	0592      	lsls	r2, r2, #22
  2e4b92:	21aa      	movs	r1, #170
  2e4b94:	2300      	movs	r3, #0
  2e4b96:	47b8      	blx	r7
  2e4b98:	682b      	ldr	r3, [r5, #0]
  2e4b9a:	af0b      	add	r7, sp, #44
  2e4b9c:	930b      	str	r3, [sp, #44]
  2e4b9e:	686b      	ldr	r3, [r5, #4]
  2e4ba0:	607b      	str	r3, [r7, #4]
  2e4ba2:	68ab      	ldr	r3, [r5, #8]
  2e4ba4:	60bb      	str	r3, [r7, #8]
  2e4ba6:	6a21      	ldr	r1, [r4, #32]
  2e4ba8:	ab0e      	add	r3, sp, #56
  2e4baa:	4698      	mov	r8, r3
  2e4bac:	680b      	ldr	r3, [r1, #0]
  2e4bae:	4640      	mov	r0, r8
  2e4bb0:	6ddb      	ldr	r3, [r3, #92]
  2e4bb2:	4798      	blx	r3
  2e4bb4:	68a3      	ldr	r3, [r4, #8]
  2e4bb6:	2296      	movs	r2, #150
  2e4bb8:	2b01      	cmp	r3, #1
  2e4bba:	d000      	beq.n	2e4bbe <_ZN15TaxiSideMission5beginEN6glitch4core8vector3dIfEEiRiRf+0xd6>
  2e4bbc:	2250      	movs	r2, #80
  2e4bbe:	4641      	mov	r1, r8
  2e4bc0:	1c38      	adds	r0, r7, #0
  2e4bc2:	f7ff faef 	bl	2e41a4 <_ZN11SideMission13calculateTimeEN6glitch4core8vector3dIfEES3_ii>
  2e4bc6:	682b      	ldr	r3, [r5, #0]
  2e4bc8:	af05      	add	r7, sp, #20
  2e4bca:	4680      	mov	r8, r0
  2e4bcc:	9305      	str	r3, [sp, #20]
  2e4bce:	686b      	ldr	r3, [r5, #4]
  2e4bd0:	607b      	str	r3, [r7, #4]
  2e4bd2:	68ab      	ldr	r3, [r5, #8]
  2e4bd4:	ad08      	add	r5, sp, #32
  2e4bd6:	1c28      	adds	r0, r5, #0
  2e4bd8:	60bb      	str	r3, [r7, #8]
  2e4bda:	6a21      	ldr	r1, [r4, #32]
  2e4bdc:	680b      	ldr	r3, [r1, #0]
  2e4bde:	6ddb      	ldr	r3, [r3, #92]
  2e4be0:	4798      	blx	r3
  2e4be2:	68a3      	ldr	r3, [r4, #8]
  2e4be4:	1c38      	adds	r0, r7, #0
  2e4be6:	1c29      	adds	r1, r5, #0
  2e4be8:	2264      	movs	r2, #100
  2e4bea:	f7ff fa8b 	bl	2e4104 <_ZN11SideMission14calculateMoneyEN6glitch4core8vector3dIfEES3_ii>
  2e4bee:	6833      	ldr	r3, [r6, #0]
  2e4bf0:	4443      	add	r3, r8
  2e4bf2:	6033      	str	r3, [r6, #0]
  2e4bf4:	9b22      	ldr	r3, [sp, #136]
  2e4bf6:	b01b      	add	sp, #108
  2e4bf8:	6018      	str	r0, [r3, #0]
  2e4bfa:	bc0c      	pop	{r2, r3}
  2e4bfc:	4690      	mov	r8, r2
  2e4bfe:	469a      	mov	sl, r3
  2e4c00:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2e4c02:	46c0      	nop			(mov r8, r8)
  2e4c04:	0038f05e 	.word	0x0038f05e
  2e4c08:	00001b2c 	.word	0x00001b2c
