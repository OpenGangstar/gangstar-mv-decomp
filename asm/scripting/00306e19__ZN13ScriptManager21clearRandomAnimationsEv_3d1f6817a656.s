/* _ZN13ScriptManager21clearRandomAnimationsEv
 * ScriptManager::clearRandomAnimations()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53809
 * Address: 0x00306e19  Size: 0x4a
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53809
 * Status: analysis listing
 */

00306e18 <_ZN13ScriptManager21clearRandomAnimationsEv>:
  306e18:	b5f0      	push	{r4, r5, r6, r7, lr}
  306e1a:	4647      	mov	r7, r8
  306e1c:	b480      	push	{r7}
  306e1e:	22cc      	movs	r2, #204
  306e20:	0092      	lsls	r2, r2, #2
  306e22:	27c4      	movs	r7, #196
  306e24:	2307      	movs	r3, #7
  306e26:	b084      	sub	sp, #16
  306e28:	1884      	adds	r4, r0, r2
  306e2a:	2500      	movs	r5, #0
  306e2c:	007f      	lsls	r7, r7, #1
  306e2e:	4698      	mov	r8, r3
  306e30:	2600      	movs	r6, #0
  306e32:	6820      	ldr	r0, [r4, #0]
  306e34:	2800      	cmp	r0, #0
  306e36:	d00c      	beq.n	306e52 <_ZN13ScriptManager21clearRandomAnimationsEv+0x3a>
  306e38:	6803      	ldr	r3, [r0, #0]
  306e3a:	4642      	mov	r2, r8
  306e3c:	9200      	str	r2, [sp, #0]
  306e3e:	9601      	str	r6, [sp, #4]
  306e40:	9602      	str	r6, [sp, #8]
  306e42:	59db      	ldr	r3, [r3, r7]
  306e44:	22fe      	movs	r2, #254
  306e46:	215b      	movs	r1, #91
  306e48:	469c      	mov	ip, r3
  306e4a:	0592      	lsls	r2, r2, #22
  306e4c:	2300      	movs	r3, #0
  306e4e:	47e0      	blx	ip
  306e50:	6026      	str	r6, [r4, #0]
  306e52:	3501      	adds	r5, #1
  306e54:	3410      	adds	r4, #16
  306e56:	2d08      	cmp	r5, #8
  306e58:	d1eb      	bne.n	306e32 <_ZN13ScriptManager21clearRandomAnimationsEv+0x1a>
  306e5a:	b004      	add	sp, #16
  306e5c:	bc04      	pop	{r2}
  306e5e:	4690      	mov	r8, r2
  306e60:	bdf0      	pop	{r4, r5, r6, r7, pc}
