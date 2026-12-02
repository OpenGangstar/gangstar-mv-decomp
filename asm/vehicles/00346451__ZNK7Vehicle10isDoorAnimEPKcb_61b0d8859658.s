/* _ZNK7Vehicle10isDoorAnimEPKcb
 * Vehicle::isDoorAnim(char const*, bool) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58056
 * Address: 0x00346451  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58056
 * Status: analysis listing
 */

00346450 <_ZNK7Vehicle10isDoorAnimEPKcb>:
  346450:	b570      	push	{r4, r5, r6, lr}
  346452:	2a00      	cmp	r2, #0
  346454:	d112      	bne.n	34647c <_ZNK7Vehicle10isDoorAnimEPKcb+0x2c>
  346456:	23a4      	movs	r3, #164
  346458:	009b      	lsls	r3, r3, #2
  34645a:	58c4      	ldr	r4, [r0, r3]
  34645c:	6823      	ldr	r3, [r4, #0]
  34645e:	1c20      	adds	r0, r4, #0
  346460:	6b9b      	ldr	r3, [r3, #56]
  346462:	4798      	blx	r3
  346464:	6823      	ldr	r3, [r4, #0]
  346466:	1c05      	adds	r5, r0, #0
  346468:	1c20      	adds	r0, r4, #0
  34646a:	6c5b      	ldr	r3, [r3, #68]
  34646c:	4798      	blx	r3
  34646e:	6803      	ldr	r3, [r0, #0]
  346470:	6b9b      	ldr	r3, [r3, #56]
  346472:	4798      	blx	r3
  346474:	1a28      	subs	r0, r5, r0
  346476:	4245      	negs	r5, r0
  346478:	4168      	adcs	r0, r5
  34647a:	bd70      	pop	{r4, r5, r6, pc}
  34647c:	23a3      	movs	r3, #163
  34647e:	009b      	lsls	r3, r3, #2
  346480:	58c4      	ldr	r4, [r0, r3]
  346482:	e7eb      	b.n	34645c <_ZNK7Vehicle10isDoorAnimEPKcb+0xc>
