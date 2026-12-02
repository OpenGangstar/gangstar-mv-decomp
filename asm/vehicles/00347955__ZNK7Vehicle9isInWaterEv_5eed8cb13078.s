/* _ZNK7Vehicle9isInWaterEv
 * Vehicle::isInWater() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62697
 * Address: 0x00347955  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62697
 * Status: analysis listing
 */

00347954 <_ZNK7Vehicle9isInWaterEv>:
  347954:	b570      	push	{r4, r5, r6, lr}
  347956:	6803      	ldr	r3, [r0, #0]
  347958:	b084      	sub	sp, #16
  34795a:	ac01      	add	r4, sp, #4
  34795c:	1c05      	adds	r5, r0, #0
  34795e:	6ddb      	ldr	r3, [r3, #92]
  347960:	1c20      	adds	r0, r4, #0
  347962:	1c29      	adds	r1, r5, #0
  347964:	4798      	blx	r3
  347966:	1c21      	adds	r1, r4, #0
  347968:	69a8      	ldr	r0, [r5, #24]
  34796a:	68a6      	ldr	r6, [r4, #8]
  34796c:	f75d ffac 	bl	2a58c8 <_ZN16PhysicAttributes14GetWaterHeightERKN6glitch4core8vector3dIfEE>
  347970:	1c01      	adds	r1, r0, #0
  347972:	1c30      	adds	r0, r6, #0
  347974:	2400      	movs	r4, #0
  347976:	f737 e934 	blx	27ebe0 <_stack+0x1febe0>
  34797a:	2800      	cmp	r0, #0
  34797c:	d000      	beq.n	347980 <_ZNK7Vehicle9isInWaterEv+0x2c>
  34797e:	2401      	movs	r4, #1
  347980:	0624      	lsls	r4, r4, #24
  347982:	b004      	add	sp, #16
  347984:	0e20      	lsrs	r0, r4, #24
  347986:	bd70      	pop	{r4, r5, r6, pc}
