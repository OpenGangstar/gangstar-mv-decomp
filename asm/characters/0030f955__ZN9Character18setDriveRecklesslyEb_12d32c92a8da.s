/* _ZN9Character18setDriveRecklesslyEb
 * Character::setDriveRecklessly(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71184
 * Address: 0x0030f955  Size: 0x60
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71184
 * Status: analysis listing
 */

0030f954 <_ZN9Character18setDriveRecklesslyEb>:
  30f954:	b510      	push	{r4, lr}
  30f956:	1c04      	adds	r4, r0, #0
  30f958:	2900      	cmp	r1, #0
  30f95a:	d01b      	beq.n	30f994 <_ZN9Character18setDriveRecklesslyEb+0x40>
  30f95c:	23ab      	movs	r3, #171
  30f95e:	00db      	lsls	r3, r3, #3
  30f960:	58c3      	ldr	r3, [r0, r3]
  30f962:	2b00      	cmp	r3, #0
  30f964:	d010      	beq.n	30f988 <_ZN9Character18setDriveRecklesslyEb+0x34>
  30f966:	22a8      	movs	r2, #168
  30f968:	0092      	lsls	r2, r2, #2
  30f96a:	5899      	ldr	r1, [r3, r2]
  30f96c:	22c0      	movs	r2, #192
  30f96e:	0052      	lsls	r2, r2, #1
  30f970:	5898      	ldr	r0, [r3, r2]
  30f972:	0082      	lsls	r2, r0, #2
  30f974:	d402      	bmi.n	30f97c <_ZN9Character18setDriveRecklesslyEb+0x28>
  30f976:	22a7      	movs	r2, #167
  30f978:	0092      	lsls	r2, r2, #2
  30f97a:	5099      	str	r1, [r3, r2]
  30f97c:	2180      	movs	r1, #128
  30f97e:	22c0      	movs	r2, #192
  30f980:	0149      	lsls	r1, r1, #5
  30f982:	0052      	lsls	r2, r2, #1
  30f984:	4301      	orrs	r1, r0
  30f986:	5099      	str	r1, [r3, r2]
  30f988:	4b09      	ldr	r3, [pc, #36]	(30f9b0 <_ZN9Character18setDriveRecklesslyEb+0x5c>)
  30f98a:	2204      	movs	r2, #4
  30f98c:	58e1      	ldr	r1, [r4, r3]
  30f98e:	430a      	orrs	r2, r1
  30f990:	50e2      	str	r2, [r4, r3]
  30f992:	bd10      	pop	{r4, pc}
  30f994:	23ab      	movs	r3, #171
  30f996:	00db      	lsls	r3, r3, #3
  30f998:	58c0      	ldr	r0, [r0, r3]
  30f99a:	2800      	cmp	r0, #0
  30f99c:	d001      	beq.n	30f9a2 <_ZN9Character18setDriveRecklesslyEb+0x4e>
  30f99e:	f7ff ffc1 	bl	30f924 <_ZN7Vehicle10clearChaseEv>
  30f9a2:	4b03      	ldr	r3, [pc, #12]	(30f9b0 <_ZN9Character18setDriveRecklesslyEb+0x5c>)
  30f9a4:	2104      	movs	r1, #4
  30f9a6:	58e2      	ldr	r2, [r4, r3]
  30f9a8:	438a      	bics	r2, r1
  30f9aa:	50e2      	str	r2, [r4, r3]
  30f9ac:	e7f1      	b.n	30f992 <_ZN9Character18setDriveRecklesslyEb+0x3e>
  30f9ae:	46c0      	nop			(mov r8, r8)
  30f9b0:	00000584 	.word	0x00000584
