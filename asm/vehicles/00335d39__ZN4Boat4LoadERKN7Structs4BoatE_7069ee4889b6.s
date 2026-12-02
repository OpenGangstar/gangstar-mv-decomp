/* _ZN4Boat4LoadERKN7Structs4BoatE
 * Boat::Load(Structs::Boat const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57225
 * Address: 0x00335d39  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Boat
 * Source file candidate: Boat.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57225
 * Status: analysis listing
 */

00335d38 <_ZN4Boat4LoadERKN7Structs4BoatE>:
  335d38:	b570      	push	{r4, r5, r6, lr}
  335d3a:	1c05      	adds	r5, r0, #0
  335d3c:	1c0e      	adds	r6, r1, #0
  335d3e:	f017 fd4f 	bl	34d7e0 <_ZN7Vehicle4LoadERKN7Structs7VehicleE>
  335d42:	23ec      	movs	r3, #236
  335d44:	5cf2      	ldrb	r2, [r6, r3]
  335d46:	4b05      	ldr	r3, [pc, #20]	(335d5c <_ZN4Boat4LoadERKN7Structs4BoatE+0x24>)
  335d48:	248b      	movs	r4, #139
  335d4a:	00e4      	lsls	r4, r4, #3
  335d4c:	54ea      	strb	r2, [r5, r3]
  335d4e:	23f0      	movs	r3, #240
  335d50:	58f0      	ldr	r0, [r6, r3]
  335d52:	f749 e81e 	blx	27ed90 <_stack+0x1fed90>
  335d56:	5128      	str	r0, [r5, r4]
  335d58:	bd70      	pop	{r4, r5, r6, pc}
  335d5a:	46c0      	nop			(mov r8, r8)
  335d5c:	0000043c 	.word	0x0000043c
