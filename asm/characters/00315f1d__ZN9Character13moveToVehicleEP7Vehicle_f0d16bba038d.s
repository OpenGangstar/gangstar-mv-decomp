/* _ZN9Character13moveToVehicleEP7Vehicle
 * Character::moveToVehicle(Vehicle*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55045
 * Address: 0x00315f1d  Size: 0x76
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55045
 * Status: analysis listing
 */

00315f1c <_ZN9Character13moveToVehicleEP7Vehicle>:
  315f1c:	b570      	push	{r4, r5, r6, lr}
  315f1e:	6803      	ldr	r3, [r0, #0]
  315f20:	1c04      	adds	r4, r0, #0
  315f22:	1c0e      	adds	r6, r1, #0
  315f24:	6fdb      	ldr	r3, [r3, #124]
  315f26:	4798      	blx	r3
  315f28:	2800      	cmp	r0, #0
  315f2a:	d006      	beq.n	315f3a <_ZN9Character13moveToVehicleEP7Vehicle+0x1e>
  315f2c:	6823      	ldr	r3, [r4, #0]
  315f2e:	1c20      	adds	r0, r4, #0
  315f30:	6fdb      	ldr	r3, [r3, #124]
  315f32:	4798      	blx	r3
  315f34:	2300      	movs	r3, #0
  315f36:	6443      	str	r3, [r0, #68]
  315f38:	6403      	str	r3, [r0, #64]
  315f3a:	25a0      	movs	r5, #160
  315f3c:	00ad      	lsls	r5, r5, #2
  315f3e:	5973      	ldr	r3, [r6, r5]
  315f40:	2b00      	cmp	r3, #0
  315f42:	d021      	beq.n	315f88 <_ZN9Character13moveToVehicleEP7Vehicle+0x6c>
  315f44:	429c      	cmp	r4, r3
  315f46:	d01f      	beq.n	315f88 <_ZN9Character13moveToVehicleEP7Vehicle+0x6c>
  315f48:	1c20      	adds	r0, r4, #0
  315f4a:	f7f6 fa91 	bl	30c470 <_ZNK9Character15isCurrentPlayerEv>
  315f4e:	2800      	cmp	r0, #0
  315f50:	d10e      	bne.n	315f70 <_ZN9Character13moveToVehicleEP7Vehicle+0x54>
  315f52:	6822      	ldr	r2, [r4, #0]
  315f54:	2384      	movs	r3, #132
  315f56:	005b      	lsls	r3, r3, #1
  315f58:	1c31      	adds	r1, r6, #0
  315f5a:	58d3      	ldr	r3, [r2, r3]
  315f5c:	1c20      	adds	r0, r4, #0
  315f5e:	4798      	blx	r3
  315f60:	1c20      	adds	r0, r4, #0
  315f62:	f7ff ff7b 	bl	315e5c <_ZN9Character15initAsPassengerEv>
  315f66:	1c30      	adds	r0, r6, #0
  315f68:	1c21      	adds	r1, r4, #0
  315f6a:	f038 f877 	bl	34e05c <_ZN7Vehicle12addPassengerEP9Character>
  315f6e:	bd70      	pop	{r4, r5, r6, pc}
  315f70:	5971      	ldr	r1, [r6, r5]
  315f72:	1c30      	adds	r0, r6, #0
  315f74:	f038 f872 	bl	34e05c <_ZN7Vehicle12addPassengerEP9Character>
  315f78:	5970      	ldr	r0, [r6, r5]
  315f7a:	f7ff ff6f 	bl	315e5c <_ZN9Character15initAsPassengerEv>
  315f7e:	1c20      	adds	r0, r4, #0
  315f80:	1c31      	adds	r1, r6, #0
  315f82:	f7fa fea5 	bl	310cd0 <_ZN9Character13initInVehicleEP7Vehicle>
  315f86:	e7f2      	b.n	315f6e <_ZN9Character13moveToVehicleEP7Vehicle+0x52>
  315f88:	1c20      	adds	r0, r4, #0
  315f8a:	1c31      	adds	r1, r6, #0
  315f8c:	f7fa fea0 	bl	310cd0 <_ZN9Character13initInVehicleEP7Vehicle>
  315f90:	e7ed      	b.n	315f6e <_ZN9Character13moveToVehicleEP7Vehicle+0x52>
