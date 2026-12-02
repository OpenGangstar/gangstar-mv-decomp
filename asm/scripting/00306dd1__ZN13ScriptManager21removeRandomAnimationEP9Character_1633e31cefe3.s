/* _ZN13ScriptManager21removeRandomAnimationEP9Character
 * ScriptManager::removeRandomAnimation(Character*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71555
 * Address: 0x00306dd1  Size: 0x48
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71555
 * Status: analysis listing
 */

00306dd0 <_ZN13ScriptManager21removeRandomAnimationEP9Character>:
  306dd0:	b5f0      	push	{r4, r5, r6, r7, lr}
  306dd2:	22cc      	movs	r2, #204
  306dd4:	0092      	lsls	r2, r2, #2
  306dd6:	b085      	sub	sp, #20
  306dd8:	1c05      	adds	r5, r0, #0
  306dda:	1883      	adds	r3, r0, r2
  306ddc:	2400      	movs	r4, #0
  306dde:	681a      	ldr	r2, [r3, #0]
  306de0:	428a      	cmp	r2, r1
  306de2:	d005      	beq.n	306df0 <_ZN13ScriptManager21removeRandomAnimationEP9Character+0x20>
  306de4:	3401      	adds	r4, #1
  306de6:	3310      	adds	r3, #16
  306de8:	2c08      	cmp	r4, #8
  306dea:	d1f8      	bne.n	306dde <_ZN13ScriptManager21removeRandomAnimationEP9Character+0xe>
  306dec:	b005      	add	sp, #20
  306dee:	bdf0      	pop	{r4, r5, r6, r7, pc}
  306df0:	680a      	ldr	r2, [r1, #0]
  306df2:	2007      	movs	r0, #7
  306df4:	9000      	str	r0, [sp, #0]
  306df6:	2600      	movs	r6, #0
  306df8:	207d      	movs	r0, #125
  306dfa:	23c4      	movs	r3, #196
  306dfc:	9001      	str	r0, [sp, #4]
  306dfe:	005b      	lsls	r3, r3, #1
  306e00:	9602      	str	r6, [sp, #8]
  306e02:	58d7      	ldr	r7, [r2, r3]
  306e04:	3433      	adds	r4, #51
  306e06:	22fe      	movs	r2, #254
  306e08:	1c08      	adds	r0, r1, #0
  306e0a:	0592      	lsls	r2, r2, #22
  306e0c:	215b      	movs	r1, #91
  306e0e:	2300      	movs	r3, #0
  306e10:	0124      	lsls	r4, r4, #4
  306e12:	47b8      	blx	r7
  306e14:	5166      	str	r6, [r4, r5]
  306e16:	e7e9      	b.n	306dec <_ZN13ScriptManager21removeRandomAnimationEP9Character+0x1c>
