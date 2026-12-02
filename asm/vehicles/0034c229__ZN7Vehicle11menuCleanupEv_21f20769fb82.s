/* _ZN7Vehicle11menuCleanupEv
 * Vehicle::menuCleanup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69538
 * Address: 0x0034c229  Size: 0x50
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69538
 * Status: analysis listing
 */

0034c228 <_ZN7Vehicle11menuCleanupEv>:
  34c228:	b570      	push	{r4, r5, r6, lr}
  34c22a:	2601      	movs	r6, #1
  34c22c:	2500      	movs	r5, #0
  34c22e:	4276      	negs	r6, r6
  34c230:	1c04      	adds	r4, r0, #0
  34c232:	f738 feb3 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  34c236:	1c32      	adds	r2, r6, #0
  34c238:	1c2b      	adds	r3, r5, #0
  34c23a:	490e      	ldr	r1, [pc, #56]	(34c274 <_ZN7Vehicle11menuCleanupEv+0x4c>)
  34c23c:	f023 fa08 	bl	36f650 <_ZN12SoundManager4stopEiif>
  34c240:	f738 feac 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  34c244:	218d      	movs	r1, #141
  34c246:	1c32      	adds	r2, r6, #0
  34c248:	1c2b      	adds	r3, r5, #0
  34c24a:	0049      	lsls	r1, r1, #1
  34c24c:	f023 fa00 	bl	36f650 <_ZN12SoundManager4stopEiif>
  34c250:	23fc      	movs	r3, #252
  34c252:	005b      	lsls	r3, r3, #1
  34c254:	50e5      	str	r5, [r4, r3]
  34c256:	2399      	movs	r3, #153
  34c258:	009b      	lsls	r3, r3, #2
  34c25a:	50e5      	str	r5, [r4, r3]
  34c25c:	23c0      	movs	r3, #192
  34c25e:	005b      	lsls	r3, r3, #1
  34c260:	58e2      	ldr	r2, [r4, r3]
  34c262:	2103      	movs	r1, #3
  34c264:	1c20      	adds	r0, r4, #0
  34c266:	438a      	bics	r2, r1
  34c268:	50e2      	str	r2, [r4, r3]
  34c26a:	6822      	ldr	r2, [r4, #0]
  34c26c:	23d0      	movs	r3, #208
  34c26e:	58d3      	ldr	r3, [r2, r3]
  34c270:	4798      	blx	r3
  34c272:	bd70      	pop	{r4, r5, r6, pc}
  34c274:	0000012b 	.word	0x0000012b
