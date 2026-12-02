/* _ZN9Character13initInVehicleEP7Vehicle
 * Character::initInVehicle(Vehicle*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70913
 * Address: 0x00310cd1  Size: 0x74
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70913
 * Status: analysis listing
 */

00310cd0 <_ZN9Character13initInVehicleEP7Vehicle>:
  310cd0:	b570      	push	{r4, r5, r6, lr}
  310cd2:	69cb      	ldr	r3, [r1, #28]
  310cd4:	1c04      	adds	r4, r0, #0
  310cd6:	1c0d      	adds	r5, r1, #0
  310cd8:	2b00      	cmp	r3, #0
  310cda:	d002      	beq.n	310ce2 <_ZN9Character13initInVehicleEP7Vehicle+0x12>
  310cdc:	239c      	movs	r3, #156
  310cde:	00db      	lsls	r3, r3, #3
  310ce0:	50e1      	str	r1, [r4, r3]
  310ce2:	6822      	ldr	r2, [r4, #0]
  310ce4:	2384      	movs	r3, #132
  310ce6:	005b      	lsls	r3, r3, #1
  310ce8:	1c29      	adds	r1, r5, #0
  310cea:	58d3      	ldr	r3, [r2, r3]
  310cec:	1c20      	adds	r0, r4, #0
  310cee:	4798      	blx	r3
  310cf0:	69a9      	ldr	r1, [r5, #24]
  310cf2:	2200      	movs	r2, #0
  310cf4:	2300      	movs	r3, #0
  310cf6:	69a0      	ldr	r0, [r4, #24]
  310cf8:	f79c fbe2 	bl	2ad4c0 <_ZN16PhysicAttributes13SetPhysicInfoERKS_ii>
  310cfc:	1c21      	adds	r1, r4, #0
  310cfe:	1c28      	adds	r0, r5, #0
  310d00:	f035 fcca 	bl	346698 <_ZN7Vehicle9setDriverEP9Character>
  310d04:	1c20      	adds	r0, r4, #0
  310d06:	f7ff ff41 	bl	310b8c <_ZN9Character16removeCollisionsEv>
  310d0a:	6822      	ldr	r2, [r4, #0]
  310d0c:	23a8      	movs	r3, #168
  310d0e:	005b      	lsls	r3, r3, #1
  310d10:	58d3      	ldr	r3, [r2, r3]
  310d12:	1c20      	adds	r0, r4, #0
  310d14:	4798      	blx	r3
  310d16:	4a09      	ldr	r2, [pc, #36]	(310d3c <_ZN9Character13initInVehicleEP7Vehicle+0x6c>)
  310d18:	2380      	movs	r3, #128
  310d1a:	041b      	lsls	r3, r3, #16
  310d1c:	58a1      	ldr	r1, [r4, r2]
  310d1e:	1c20      	adds	r0, r4, #0
  310d20:	430b      	orrs	r3, r1
  310d22:	50a3      	str	r3, [r4, r2]
  310d24:	6823      	ldr	r3, [r4, #0]
  310d26:	1c29      	adds	r1, r5, #0
  310d28:	6adb      	ldr	r3, [r3, #44]
  310d2a:	4798      	blx	r3
  310d2c:	4b04      	ldr	r3, [pc, #16]	(310d40 <_ZN9Character13initInVehicleEP7Vehicle+0x70>)
  310d2e:	2201      	movs	r2, #1
  310d30:	54e2      	strb	r2, [r4, r3]
  310d32:	23ce      	movs	r3, #206
  310d34:	00db      	lsls	r3, r3, #3
  310d36:	50e2      	str	r2, [r4, r3]
  310d38:	bd70      	pop	{r4, r5, r6, pc}
  310d3a:	46c0      	nop			(mov r8, r8)
  310d3c:	00000584 	.word	0x00000584
  310d40:	00000453 	.word	0x00000453
