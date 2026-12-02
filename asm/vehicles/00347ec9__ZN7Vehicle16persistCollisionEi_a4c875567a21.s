/* _ZN7Vehicle16persistCollisionEi
 * Vehicle::persistCollision(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67047
 * Address: 0x00347ec9  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67047
 * Status: analysis listing
 */

00347ec8 <_ZN7Vehicle16persistCollisionEi>:
  347ec8:	b510      	push	{r4, lr}
  347eca:	4b08      	ldr	r3, [pc, #32]	(347eec <_ZN7Vehicle16persistCollisionEi+0x24>)
  347ecc:	1c04      	adds	r4, r0, #0
  347ece:	5cc2      	ldrb	r2, [r0, r3]
  347ed0:	4311      	orrs	r1, r2
  347ed2:	54c1      	strb	r1, [r0, r3]
  347ed4:	f73a fa98 	bl	282408 <_ZN11Application11GetInstanceEv>
  347ed8:	4b05      	ldr	r3, [pc, #20]	(347ef0 <_ZN7Vehicle16persistCollisionEi+0x28>)
  347eda:	58c3      	ldr	r3, [r0, r3]
  347edc:	6a18      	ldr	r0, [r3, #32]
  347ede:	6803      	ldr	r3, [r0, #0]
  347ee0:	691b      	ldr	r3, [r3, #16]
  347ee2:	4798      	blx	r3
  347ee4:	238a      	movs	r3, #138
  347ee6:	009b      	lsls	r3, r3, #2
  347ee8:	50e0      	str	r0, [r4, r3]
  347eea:	bd10      	pop	{r4, pc}
  347eec:	00000226 	.word	0x00000226
  347ef0:	000179bc 	.word	0x000179bc
