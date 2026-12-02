/* _ZN9CarSounds18UpdateStartupSoundEv
 * CarSounds::UpdateStartupSound()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63622
 * Address: 0x0036abed  Size: 0x5c
 * Instruction mode: Thumb
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:CarSounds
 * Source file candidate: CarSounds.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63622
 * Status: analysis listing
 */

0036abec <_ZN9CarSounds18UpdateStartupSoundEv>:
  36abec:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  36abee:	4657      	mov	r7, sl
  36abf0:	4646      	mov	r6, r8
  36abf2:	b4c0      	push	{r6, r7}
  36abf4:	6942      	ldr	r2, [r0, #20]
  36abf6:	4b12      	ldr	r3, [pc, #72]	(36ac40 <_ZN9CarSounds18UpdateStartupSoundEv+0x54>)
  36abf8:	25e6      	movs	r5, #230
  36abfa:	4690      	mov	r8, r2
  36abfc:	22ea      	movs	r2, #234
  36abfe:	0052      	lsls	r2, r2, #1
  36ac00:	5882      	ldr	r2, [r0, r2]
  36ac02:	447b      	add	r3, pc
  36ac04:	27e8      	movs	r7, #232
  36ac06:	4692      	mov	sl, r2
  36ac08:	4a0e      	ldr	r2, [pc, #56]	(36ac44 <_ZN9CarSounds18UpdateStartupSoundEv+0x58>)
  36ac0a:	1c04      	adds	r4, r0, #0
  36ac0c:	006d      	lsls	r5, r5, #1
  36ac0e:	589e      	ldr	r6, [r3, r2]
  36ac10:	007f      	lsls	r7, r7, #1
  36ac12:	5940      	ldr	r0, [r0, r5]
  36ac14:	59e1      	ldr	r1, [r4, r7]
  36ac16:	6833      	ldr	r3, [r6, #0]
  36ac18:	4798      	blx	r3
  36ac1a:	2800      	cmp	r0, #0
  36ac1c:	d10c      	bne.n	36ac38 <_ZN9CarSounds18UpdateStartupSoundEv+0x4c>
  36ac1e:	4651      	mov	r1, sl
  36ac20:	4640      	mov	r0, r8
  36ac22:	f714 eab4 	blx	27f18c <_stack+0x1ff18c>
  36ac26:	5965      	ldr	r5, [r4, r5]
  36ac28:	23fe      	movs	r3, #254
  36ac2a:	1c02      	adds	r2, r0, #0
  36ac2c:	6876      	ldr	r6, [r6, #4]
  36ac2e:	1c28      	adds	r0, r5, #0
  36ac30:	2100      	movs	r1, #0
  36ac32:	059b      	lsls	r3, r3, #22
  36ac34:	47b0      	blx	r6
  36ac36:	51e0      	str	r0, [r4, r7]
  36ac38:	bc0c      	pop	{r2, r3}
  36ac3a:	4690      	mov	r8, r2
  36ac3c:	469a      	mov	sl, r3
  36ac3e:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  36ac40:	00308f82 	.word	0x00308f82
  36ac44:	00002e68 	.word	0x00002e68
