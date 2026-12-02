/* _ZN7Vehicle8mobilizeEv
 * Vehicle::mobilize()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55748
 * Address: 0x00347dc5  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55748
 * Status: analysis listing
 */

00347dc4 <_ZN7Vehicle8mobilizeEv>:
  347dc4:	b570      	push	{r4, r5, r6, lr}
  347dc6:	4d0a      	ldr	r5, [pc, #40]	(347df0 <_ZN7Vehicle8mobilizeEv+0x2c>)
  347dc8:	1c04      	adds	r4, r0, #0
  347dca:	5d43      	ldrb	r3, [r0, r5]
  347dcc:	2b00      	cmp	r3, #0
  347dce:	d00e      	beq.n	347dee <_ZN7Vehicle8mobilizeEv+0x2a>
  347dd0:	2394      	movs	r3, #148
  347dd2:	009b      	lsls	r3, r3, #2
  347dd4:	58c0      	ldr	r0, [r0, r3]
  347dd6:	2395      	movs	r3, #149
  347dd8:	009b      	lsls	r3, r3, #2
  347dda:	18e1      	adds	r1, r4, r3
  347ddc:	f21f fd5c 	bl	567898 <_ZN6b2Body7SetMassEPK10b2MassData>
  347de0:	6822      	ldr	r2, [r4, #0]
  347de2:	2300      	movs	r3, #0
  347de4:	5563      	strb	r3, [r4, r5]
  347de6:	23a4      	movs	r3, #164
  347de8:	58d3      	ldr	r3, [r2, r3]
  347dea:	1c20      	adds	r0, r4, #0
  347dec:	4798      	blx	r3
  347dee:	bd70      	pop	{r4, r5, r6, pc}
  347df0:	000003fb 	.word	0x000003fb
