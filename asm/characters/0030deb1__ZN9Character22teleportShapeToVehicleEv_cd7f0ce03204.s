/* _ZN9Character22teleportShapeToVehicleEv
 * Character::teleportShapeToVehicle()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63067
 * Address: 0x0030deb1  Size: 0x64
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63067
 * Status: analysis listing
 */

0030deb0 <_ZN9Character22teleportShapeToVehicleEv>:
  30deb0:	b570      	push	{r4, r5, r6, lr}
  30deb2:	6803      	ldr	r3, [r0, #0]
  30deb4:	b086      	sub	sp, #24
  30deb6:	1c04      	adds	r4, r0, #0
  30deb8:	6fdb      	ldr	r3, [r3, #124]
  30deba:	4798      	blx	r3
  30debc:	2800      	cmp	r0, #0
  30debe:	d025      	beq.n	30df0c <_ZN9Character22teleportShapeToVehicleEv+0x5c>
  30dec0:	6822      	ldr	r2, [r4, #0]
  30dec2:	2386      	movs	r3, #134
  30dec4:	005b      	lsls	r3, r3, #1
  30dec6:	58d3      	ldr	r3, [r2, r3]
  30dec8:	1c20      	adds	r0, r4, #0
  30deca:	4798      	blx	r3
  30decc:	2800      	cmp	r0, #0
  30dece:	d01d      	beq.n	30df0c <_ZN9Character22teleportShapeToVehicleEv+0x5c>
  30ded0:	23ab      	movs	r3, #171
  30ded2:	ad01      	add	r5, sp, #4
  30ded4:	00db      	lsls	r3, r3, #3
  30ded6:	58e1      	ldr	r1, [r4, r3]
  30ded8:	2201      	movs	r2, #1
  30deda:	1c28      	adds	r0, r5, #0
  30dedc:	f038 fe9c 	bl	346c18 <_ZNK7Vehicle15getDoorPositionEi>
  30dee0:	6823      	ldr	r3, [r4, #0]
  30dee2:	1c20      	adds	r0, r4, #0
  30dee4:	ac04      	add	r4, sp, #16
  30dee6:	6fdb      	ldr	r3, [r3, #124]
  30dee8:	4798      	blx	r3
  30deea:	4909      	ldr	r1, [pc, #36]	(30df10 <_ZN9Character22teleportShapeToVehicleEv+0x60>)
  30deec:	1c06      	adds	r6, r0, #0
  30deee:	6868      	ldr	r0, [r5, #4]
  30def0:	f771 e8e0 	blx	27f0b4 <_stack+0x1ff0b4>
  30def4:	4906      	ldr	r1, [pc, #24]	(30df10 <_ZN9Character22teleportShapeToVehicleEv+0x60>)
  30def6:	1c05      	adds	r5, r0, #0
  30def8:	9801      	ldr	r0, [sp, #4]
  30defa:	f771 e8dc 	blx	27f0b4 <_stack+0x1ff0b4>
  30defe:	6065      	str	r5, [r4, #4]
  30df00:	9004      	str	r0, [sp, #16]
  30df02:	1c21      	adds	r1, r4, #0
  30df04:	1c30      	adds	r0, r6, #0
  30df06:	2200      	movs	r2, #0
  30df08:	f259 fb2c 	bl	567564 <_ZN6b2Body8SetXFormERK6b2Vec2f>
  30df0c:	b006      	add	sp, #24
  30df0e:	bd70      	pop	{r4, r5, r6, pc}
  30df10:	42c80000 	.word	0x42c80000
