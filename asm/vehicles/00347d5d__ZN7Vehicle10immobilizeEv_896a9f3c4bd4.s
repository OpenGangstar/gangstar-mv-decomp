/* _ZN7Vehicle10immobilizeEv
 * Vehicle::immobilize()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61016
 * Address: 0x00347d5d  Size: 0x68
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61016
 * Status: analysis listing
 */

00347d5c <_ZN7Vehicle10immobilizeEv>:
  347d5c:	b570      	push	{r4, r5, r6, lr}
  347d5e:	4b18      	ldr	r3, [pc, #96]	(347dc0 <_ZN7Vehicle10immobilizeEv+0x64>)
  347d60:	b084      	sub	sp, #16
  347d62:	1c04      	adds	r4, r0, #0
  347d64:	5cc3      	ldrb	r3, [r0, r3]
  347d66:	2b00      	cmp	r3, #0
  347d68:	d001      	beq.n	347d6e <_ZN7Vehicle10immobilizeEv+0x12>
  347d6a:	b004      	add	sp, #16
  347d6c:	bd70      	pop	{r4, r5, r6, pc}
  347d6e:	f7c1 f80b 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  347d72:	f7be ffeb 	bl	306d4c <_ZNK13ScriptManager26areBlockingCommandsSkippedEv>
  347d76:	2800      	cmp	r0, #0
  347d78:	d11b      	bne.n	347db2 <_ZN7Vehicle10immobilizeEv+0x56>
  347d7a:	2300      	movs	r3, #0
  347d7c:	466d      	mov	r5, sp
  347d7e:	606b      	str	r3, [r5, #4]
  347d80:	60ab      	str	r3, [r5, #8]
  347d82:	2394      	movs	r3, #148
  347d84:	009b      	lsls	r3, r3, #2
  347d86:	58e6      	ldr	r6, [r4, r3]
  347d88:	2096      	movs	r0, #150
  347d8a:	05c0      	lsls	r0, r0, #23
  347d8c:	9000      	str	r0, [sp, #0]
  347d8e:	2e00      	cmp	r6, #0
  347d90:	d00c      	beq.n	347dac <_ZN7Vehicle10immobilizeEv+0x50>
  347d92:	2395      	movs	r3, #149
  347d94:	009b      	lsls	r3, r3, #2
  347d96:	58e1      	ldr	r1, [r4, r3]
  347d98:	f737 e98c 	blx	27f0b4 <_stack+0x1ff0b4>
  347d9c:	6ff1      	ldr	r1, [r6, #124]
  347d9e:	f737 e9f6 	blx	27f18c <_stack+0x1ff18c>
  347da2:	4669      	mov	r1, sp
  347da4:	60e8      	str	r0, [r5, #12]
  347da6:	1c30      	adds	r0, r6, #0
  347da8:	f21f fd76 	bl	567898 <_ZN6b2Body7SetMassEPK10b2MassData>
  347dac:	4b04      	ldr	r3, [pc, #16]	(347dc0 <_ZN7Vehicle10immobilizeEv+0x64>)
  347dae:	2201      	movs	r2, #1
  347db0:	54e2      	strb	r2, [r4, r3]
  347db2:	6822      	ldr	r2, [r4, #0]
  347db4:	23a4      	movs	r3, #164
  347db6:	1c20      	adds	r0, r4, #0
  347db8:	58d3      	ldr	r3, [r2, r3]
  347dba:	4798      	blx	r3
  347dbc:	e7d5      	b.n	347d6a <_ZN7Vehicle10immobilizeEv+0xe>
  347dbe:	46c0      	nop			(mov r8, r8)
  347dc0:	000003fb 	.word	0x000003fb
