/* _ZN9Character23onMeleeKickAnimationEndEPS_N16AnimationManager4ClipE
 * Character::onMeleeKickAnimationEnd(Character*, AnimationManager::Clip)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58303
 * Address: 0x0030cad9  Size: 0x5c
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58303
 * Status: analysis listing
 */

0030cad8 <_ZN9Character23onMeleeKickAnimationEndEPS_N16AnimationManager4ClipE>:
  30cad8:	b084      	sub	sp, #16
  30cada:	b510      	push	{r4, lr}
  30cadc:	b084      	sub	sp, #16
  30cade:	ac07      	add	r4, sp, #28
  30cae0:	60a3      	str	r3, [r4, #8]
  30cae2:	4b13      	ldr	r3, [pc, #76]	(30cb30 <_ZN9Character23onMeleeKickAnimationEndEPS_N16AnimationManager4ClipE+0x58>)
  30cae4:	9107      	str	r1, [sp, #28]
  30cae6:	6062      	str	r2, [r4, #4]
  30cae8:	58c2      	ldr	r2, [r0, r3]
  30caea:	2a00      	cmp	r2, #0
  30caec:	dd19      	ble.n	30cb22 <_ZN9Character23onMeleeKickAnimationEndEPS_N16AnimationManager4ClipE+0x4a>
  30caee:	3a01      	subs	r2, #1
  30caf0:	50c2      	str	r2, [r0, r3]
  30caf2:	2387      	movs	r3, #135
  30caf4:	00db      	lsls	r3, r3, #3
  30caf6:	2200      	movs	r2, #0
  30caf8:	50c2      	str	r2, [r0, r3]
  30cafa:	2101      	movs	r1, #1
  30cafc:	6802      	ldr	r2, [r0, #0]
  30cafe:	9100      	str	r1, [sp, #0]
  30cb00:	217d      	movs	r1, #125
  30cb02:	9101      	str	r1, [sp, #4]
  30cb04:	23c4      	movs	r3, #196
  30cb06:	2100      	movs	r1, #0
  30cb08:	9102      	str	r1, [sp, #8]
  30cb0a:	005b      	lsls	r3, r3, #1
  30cb0c:	58d4      	ldr	r4, [r2, r3]
  30cb0e:	22fe      	movs	r2, #254
  30cb10:	2101      	movs	r1, #1
  30cb12:	0592      	lsls	r2, r2, #22
  30cb14:	2300      	movs	r3, #0
  30cb16:	47a0      	blx	r4
  30cb18:	b004      	add	sp, #16
  30cb1a:	bc10      	pop	{r4}
  30cb1c:	bc08      	pop	{r3}
  30cb1e:	b004      	add	sp, #16
  30cb20:	4718      	bx	r3
  30cb22:	2387      	movs	r3, #135
  30cb24:	2201      	movs	r2, #1
  30cb26:	00db      	lsls	r3, r3, #3
  30cb28:	4252      	negs	r2, r2
  30cb2a:	50c2      	str	r2, [r0, r3]
  30cb2c:	e7e5      	b.n	30cafa <_ZN9Character23onMeleeKickAnimationEndEPS_N16AnimationManager4ClipE+0x22>
  30cb2e:	46c0      	nop			(mov r8, r8)
  30cb30:	00000434 	.word	0x00000434
