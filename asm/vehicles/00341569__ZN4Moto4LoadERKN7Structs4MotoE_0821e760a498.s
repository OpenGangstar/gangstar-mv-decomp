/* _ZN4Moto4LoadERKN7Structs4MotoE
 * Moto::Load(Structs::Moto const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55153
 * Address: 0x00341569  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Moto
 * Source file candidate: Moto.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55153
 * Status: analysis listing
 */

00341568 <_ZN4Moto4LoadERKN7Structs4MotoE>:
  341568:	b570      	push	{r4, r5, r6, lr}
  34156a:	1c0d      	adds	r5, r1, #0
  34156c:	1c04      	adds	r4, r0, #0
  34156e:	f00c f937 	bl	34d7e0 <_ZN7Vehicle4LoadERKN7Structs7VehicleE>
  341572:	23ec      	movs	r3, #236
  341574:	58ea      	ldr	r2, [r5, r3]
  341576:	4b01      	ldr	r3, [pc, #4]	(34157c <_ZN4Moto4LoadERKN7Structs4MotoE+0x14>)
  341578:	50e2      	str	r2, [r4, r3]
  34157a:	bd70      	pop	{r4, r5, r6, pc}
  34157c:	0000045c 	.word	0x0000045c
