/* _ZNK9SpawnZone8GetFrontERK14SpawnPointInfo
 * SpawnZone::GetFront(SpawnPointInfo const&) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57794
 * Address: 0x0032c411  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SpawnZone
 * Source file candidate: SpawnPoint.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57794
 * Status: analysis listing
 */

0032c410 <_ZNK9SpawnZone8GetFrontERK14SpawnPointInfo>:
  32c410:	b510      	push	{r4, lr}
  32c412:	1c04      	adds	r4, r0, #0
  32c414:	4807      	ldr	r0, [pc, #28]	(32c434 <_ZNK9SpawnZone8GetFrontERK14SpawnPointInfo+0x24>)
  32c416:	b084      	sub	sp, #16
  32c418:	2300      	movs	r3, #0
  32c41a:	1c11      	adds	r1, r2, #0
  32c41c:	aa01      	add	r2, sp, #4
  32c41e:	6050      	str	r0, [r2, #4]
  32c420:	3114      	adds	r1, #20
  32c422:	1c20      	adds	r0, r4, #0
  32c424:	6093      	str	r3, [r2, #8]
  32c426:	9301      	str	r3, [sp, #4]
  32c428:	f762 f88c 	bl	28e544 <_ZNK6glitch4core10quaternionmlERKNS0_8vector3dIfEE>
  32c42c:	b004      	add	sp, #16
  32c42e:	1c20      	adds	r0, r4, #0
  32c430:	bd10      	pop	{r4, pc}
  32c432:	46c0      	nop			(mov r8, r8)
  32c434:	bf800000 	.word	0xbf800000
