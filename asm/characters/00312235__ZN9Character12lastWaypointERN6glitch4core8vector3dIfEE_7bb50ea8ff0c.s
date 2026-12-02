/* _ZN9Character12lastWaypointERN6glitch4core8vector3dIfEE
 * Character::lastWaypoint(glitch::core::vector3d<float>&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63038
 * Address: 0x00312235  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63038
 * Status: analysis listing
 */

00312234 <_ZN9Character12lastWaypointERN6glitch4core8vector3dIfEE>:
  312234:	b510      	push	{r4, lr}
  312236:	23bc      	movs	r3, #188
  312238:	00db      	lsls	r3, r3, #3
  31223a:	58c3      	ldr	r3, [r0, r3]
  31223c:	1c0a      	adds	r2, r1, #0
  31223e:	2000      	movs	r0, #0
  312240:	2b00      	cmp	r3, #0
  312242:	d009      	beq.n	312258 <_ZN9Character12lastWaypointERN6glitch4core8vector3dIfEE+0x24>
  312244:	6ed8      	ldr	r0, [r3, #108]
  312246:	6e99      	ldr	r1, [r3, #104]
  312248:	1a41      	subs	r1, r0, r1
  31224a:	4804      	ldr	r0, [pc, #16]	(31225c <_ZN9Character12lastWaypointERN6glitch4core8vector3dIfEE+0x28>)
  31224c:	1089      	asrs	r1, r1, #2
  31224e:	4341      	muls	r1, r0
  312250:	1c18      	adds	r0, r3, #0
  312252:	3901      	subs	r1, #1
  312254:	f014 fda0 	bl	326d98 <_ZNK4Path11getWaypointEiRN6glitch4core8vector3dIfEE>
  312258:	bd10      	pop	{r4, pc}
  31225a:	46c0      	nop			(mov r8, r8)
  31225c:	aaaaaaab 	.word	0xaaaaaaab
