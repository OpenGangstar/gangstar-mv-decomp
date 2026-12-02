/* _ZN7Vehicle13setFireSwitchEb
 * Vehicle::setFireSwitch(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54648
 * Address: 0x00347ef5  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54648
 * Status: analysis listing
 */

00347ef4 <_ZN7Vehicle13setFireSwitchEb>:
  347ef4:	b510      	push	{r4, lr}
  347ef6:	4b09      	ldr	r3, [pc, #36]	(347f1c <_ZN7Vehicle13setFireSwitchEb+0x28>)
  347ef8:	1c04      	adds	r4, r0, #0
  347efa:	54c1      	strb	r1, [r0, r3]
  347efc:	f73a fa84 	bl	282408 <_ZN11Application11GetInstanceEv>
  347f00:	4b07      	ldr	r3, [pc, #28]	(347f20 <_ZN7Vehicle13setFireSwitchEb+0x2c>)
  347f02:	58c3      	ldr	r3, [r0, r3]
  347f04:	6a18      	ldr	r0, [r3, #32]
  347f06:	6803      	ldr	r3, [r0, #0]
  347f08:	691b      	ldr	r3, [r3, #16]
  347f0a:	4798      	blx	r3
  347f0c:	2382      	movs	r3, #130
  347f0e:	005b      	lsls	r3, r3, #1
  347f10:	50e0      	str	r0, [r4, r3]
  347f12:	2380      	movs	r3, #128
  347f14:	005b      	lsls	r3, r3, #1
  347f16:	50e0      	str	r0, [r4, r3]
  347f18:	bd10      	pop	{r4, pc}
  347f1a:	46c0      	nop			(mov r8, r8)
  347f1c:	00000386 	.word	0x00000386
  347f20:	000179bc 	.word	0x000179bc
