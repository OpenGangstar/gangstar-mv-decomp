/* _ZN9Character28onMeleeHitReturnAnimationEndEPS_N16AnimationManager4ClipE
 * Character::onMeleeHitReturnAnimationEnd(Character*, AnimationManager::Clip)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47427
 * Address: 0x0030cb35  Size: 0x40
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47427
 * Status: analysis listing
 */

0030cb34 <_ZN9Character28onMeleeHitReturnAnimationEndEPS_N16AnimationManager4ClipE>:
  30cb34:	b084      	sub	sp, #16
  30cb36:	b510      	push	{r4, lr}
  30cb38:	b084      	sub	sp, #16
  30cb3a:	ac07      	add	r4, sp, #28
  30cb3c:	60a3      	str	r3, [r4, #8]
  30cb3e:	4b0c      	ldr	r3, [pc, #48]	(30cb70 <_ZN9Character28onMeleeHitReturnAnimationEndEPS_N16AnimationManager4ClipE+0x3c>)
  30cb40:	6062      	str	r2, [r4, #4]
  30cb42:	9107      	str	r1, [sp, #28]
  30cb44:	2201      	movs	r2, #1
  30cb46:	54c2      	strb	r2, [r0, r3]
  30cb48:	6801      	ldr	r1, [r0, #0]
  30cb4a:	9200      	str	r2, [sp, #0]
  30cb4c:	227d      	movs	r2, #125
  30cb4e:	9201      	str	r2, [sp, #4]
  30cb50:	23c4      	movs	r3, #196
  30cb52:	2200      	movs	r2, #0
  30cb54:	9202      	str	r2, [sp, #8]
  30cb56:	005b      	lsls	r3, r3, #1
  30cb58:	22fe      	movs	r2, #254
  30cb5a:	58cc      	ldr	r4, [r1, r3]
  30cb5c:	0592      	lsls	r2, r2, #22
  30cb5e:	2101      	movs	r1, #1
  30cb60:	2300      	movs	r3, #0
  30cb62:	47a0      	blx	r4
  30cb64:	b004      	add	sp, #16
  30cb66:	bc10      	pop	{r4}
  30cb68:	bc08      	pop	{r3}
  30cb6a:	b004      	add	sp, #16
  30cb6c:	4718      	bx	r3
  30cb6e:	46c0      	nop			(mov r8, r8)
  30cb70:	000004a9 	.word	0x000004a9
