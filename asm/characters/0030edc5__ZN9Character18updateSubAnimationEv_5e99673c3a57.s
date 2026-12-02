/* _ZN9Character18updateSubAnimationEv
 * Character::updateSubAnimation()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46890
 * Address: 0x0030edc5  Size: 0xac
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46890
 * Status: analysis listing
 */

0030edc4 <_ZN9Character18updateSubAnimationEv>:
  30edc4:	b530      	push	{r4, r5, lr}
  30edc6:	23cf      	movs	r3, #207
  30edc8:	009b      	lsls	r3, r3, #2
  30edca:	1c04      	adds	r4, r0, #0
  30edcc:	b085      	sub	sp, #20
  30edce:	58c0      	ldr	r0, [r0, r3]
  30edd0:	f020 fff8 	bl	32fdc4 <_ZN16AnimationManager15isFullAnimationEi>
  30edd4:	2800      	cmp	r0, #0
  30edd6:	d001      	beq.n	30eddc <_ZN9Character18updateSubAnimationEv+0x18>
  30edd8:	b005      	add	sp, #20
  30edda:	bd30      	pop	{r4, r5, pc}
  30eddc:	f790 fa36 	bl	29f24c <_ZN16AnimationManager11getInstanceEv>
  30ede0:	23d3      	movs	r3, #211
  30ede2:	009b      	lsls	r3, r3, #2
  30ede4:	58e3      	ldr	r3, [r4, r3]
  30ede6:	2b00      	cmp	r3, #0
  30ede8:	db04      	blt.n	30edf4 <_ZN9Character18updateSubAnimationEv+0x30>
  30edea:	23d1      	movs	r3, #209
  30edec:	009b      	lsls	r3, r3, #2
  30edee:	5ce3      	ldrb	r3, [r4, r3]
  30edf0:	2b00      	cmp	r3, #0
  30edf2:	d01f      	beq.n	30ee34 <_ZN9Character18updateSubAnimationEv+0x70>
  30edf4:	23ce      	movs	r3, #206
  30edf6:	009b      	lsls	r3, r3, #2
  30edf8:	58e3      	ldr	r3, [r4, r3]
  30edfa:	2b7b      	cmp	r3, #123
  30edfc:	d018      	beq.n	30ee30 <_ZN9Character18updateSubAnimationEv+0x6c>
  30edfe:	2b03      	cmp	r3, #3
  30ee00:	d016      	beq.n	30ee30 <_ZN9Character18updateSubAnimationEv+0x6c>
  30ee02:	21a9      	movs	r1, #169
  30ee04:	2ba4      	cmp	r3, #164
  30ee06:	d003      	beq.n	30ee10 <_ZN9Character18updateSubAnimationEv+0x4c>
  30ee08:	2106      	movs	r1, #6
  30ee0a:	2b05      	cmp	r3, #5
  30ee0c:	d000      	beq.n	30ee10 <_ZN9Character18updateSubAnimationEv+0x4c>
  30ee0e:	215b      	movs	r1, #91
  30ee10:	2006      	movs	r0, #6
  30ee12:	6822      	ldr	r2, [r4, #0]
  30ee14:	9000      	str	r0, [sp, #0]
  30ee16:	207d      	movs	r0, #125
  30ee18:	9001      	str	r0, [sp, #4]
  30ee1a:	23c4      	movs	r3, #196
  30ee1c:	2000      	movs	r0, #0
  30ee1e:	9002      	str	r0, [sp, #8]
  30ee20:	005b      	lsls	r3, r3, #1
  30ee22:	58d5      	ldr	r5, [r2, r3]
  30ee24:	22fe      	movs	r2, #254
  30ee26:	1c20      	adds	r0, r4, #0
  30ee28:	0592      	lsls	r2, r2, #22
  30ee2a:	2300      	movs	r3, #0
  30ee2c:	47a8      	blx	r5
  30ee2e:	e7d3      	b.n	30edd8 <_ZN9Character18updateSubAnimationEv+0x14>
  30ee30:	217d      	movs	r1, #125
  30ee32:	e7ed      	b.n	30ee10 <_ZN9Character18updateSubAnimationEv+0x4c>
  30ee34:	1c20      	adds	r0, r4, #0
  30ee36:	302c      	adds	r0, #44
  30ee38:	f025 fecc 	bl	334bd4 <_ZNK17CharacterAnimator19isSubAnimationEndedEv>
  30ee3c:	2800      	cmp	r0, #0
  30ee3e:	d009      	beq.n	30ee54 <_ZN9Character18updateSubAnimationEv+0x90>
  30ee40:	23d6      	movs	r3, #214
  30ee42:	009b      	lsls	r3, r3, #2
  30ee44:	58e3      	ldr	r3, [r4, r3]
  30ee46:	2b7f      	cmp	r3, #127
  30ee48:	d0c6      	beq.n	30edd8 <_ZN9Character18updateSubAnimationEv+0x14>
  30ee4a:	2b01      	cmp	r3, #1
  30ee4c:	d0c4      	beq.n	30edd8 <_ZN9Character18updateSubAnimationEv+0x14>
  30ee4e:	2b79      	cmp	r3, #121
  30ee50:	d1d0      	bne.n	30edf4 <_ZN9Character18updateSubAnimationEv+0x30>
  30ee52:	e7c1      	b.n	30edd8 <_ZN9Character18updateSubAnimationEv+0x14>
  30ee54:	4b05      	ldr	r3, [pc, #20]	(30ee6c <_ZN9Character18updateSubAnimationEv+0xa8>)
  30ee56:	58e3      	ldr	r3, [r4, r3]
  30ee58:	07da      	lsls	r2, r3, #31
  30ee5a:	d5bd      	bpl.n	30edd8 <_ZN9Character18updateSubAnimationEv+0x14>
  30ee5c:	f7f9 ff94 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  30ee60:	f7f7 ff7a 	bl	306d58 <_ZNK13ScriptManager13isInCinematicEv>
  30ee64:	2800      	cmp	r0, #0
  30ee66:	d0b7      	beq.n	30edd8 <_ZN9Character18updateSubAnimationEv+0x14>
  30ee68:	e7ea      	b.n	30ee40 <_ZN9Character18updateSubAnimationEv+0x7c>
  30ee6a:	46c0      	nop			(mov r8, r8)
  30ee6c:	00000584 	.word	0x00000584
