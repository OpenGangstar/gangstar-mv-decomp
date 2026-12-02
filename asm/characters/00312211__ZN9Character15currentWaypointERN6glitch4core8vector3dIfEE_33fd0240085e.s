/* _ZN9Character15currentWaypointERN6glitch4core8vector3dIfEE
 * Character::currentWaypoint(glitch::core::vector3d<float>&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56537
 * Address: 0x00312211  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56537
 * Status: analysis listing
 */

00312210 <_ZN9Character15currentWaypointERN6glitch4core8vector3dIfEE>:
  312210:	b510      	push	{r4, lr}
  312212:	1c0a      	adds	r2, r1, #0
  312214:	21bc      	movs	r1, #188
  312216:	00c9      	lsls	r1, r1, #3
  312218:	5844      	ldr	r4, [r0, r1]
  31221a:	1c03      	adds	r3, r0, #0
  31221c:	2000      	movs	r0, #0
  31221e:	2c00      	cmp	r4, #0
  312220:	d004      	beq.n	31222c <_ZN9Character15currentWaypointERN6glitch4core8vector3dIfEE+0x1c>
  312222:	4903      	ldr	r1, [pc, #12]	(312230 <_ZN9Character15currentWaypointERN6glitch4core8vector3dIfEE+0x20>)
  312224:	1c20      	adds	r0, r4, #0
  312226:	5859      	ldr	r1, [r3, r1]
  312228:	f014 fdb6 	bl	326d98 <_ZNK4Path11getWaypointEiRN6glitch4core8vector3dIfEE>
  31222c:	bd10      	pop	{r4, pc}
  31222e:	46c0      	nop			(mov r8, r8)
  312230:	000005ec 	.word	0x000005ec
