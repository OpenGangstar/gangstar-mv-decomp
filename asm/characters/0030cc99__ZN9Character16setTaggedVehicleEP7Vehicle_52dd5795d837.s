/* _ZN9Character16setTaggedVehicleEP7Vehicle
 * Character::setTaggedVehicle(Vehicle*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70597
 * Address: 0x0030cc99  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70597
 * Status: analysis listing
 */

0030cc98 <_ZN9Character16setTaggedVehicleEP7Vehicle>:
  30cc98:	b510      	push	{r4, lr}
  30cc9a:	4b08      	ldr	r3, [pc, #32]	(30ccbc <_ZN9Character16setTaggedVehicleEP7Vehicle+0x24>)
  30cc9c:	58c2      	ldr	r2, [r0, r3]
  30cc9e:	2a00      	cmp	r2, #0
  30cca0:	d003      	beq.n	30ccaa <_ZN9Character16setTaggedVehicleEP7Vehicle+0x12>
  30cca2:	238a      	movs	r3, #138
  30cca4:	005b      	lsls	r3, r3, #1
  30cca6:	2400      	movs	r4, #0
  30cca8:	50d4      	str	r4, [r2, r3]
  30ccaa:	4b04      	ldr	r3, [pc, #16]	(30ccbc <_ZN9Character16setTaggedVehicleEP7Vehicle+0x24>)
  30ccac:	50c1      	str	r1, [r0, r3]
  30ccae:	2900      	cmp	r1, #0
  30ccb0:	d002      	beq.n	30ccb8 <_ZN9Character16setTaggedVehicleEP7Vehicle+0x20>
  30ccb2:	238a      	movs	r3, #138
  30ccb4:	005b      	lsls	r3, r3, #1
  30ccb6:	50c8      	str	r0, [r1, r3]
  30ccb8:	bd10      	pop	{r4, pc}
  30ccba:	46c0      	nop			(mov r8, r8)
  30ccbc:	000004e4 	.word	0x000004e4
