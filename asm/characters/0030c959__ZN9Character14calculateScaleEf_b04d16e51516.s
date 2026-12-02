/* _ZN9Character14calculateScaleEf
 * Character::calculateScale(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64608
 * Address: 0x0030c959  Size: 0x44
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64608
 * Status: analysis listing
 */

0030c958 <_ZN9Character14calculateScaleEf>:
  30c958:	b510      	push	{r4, lr}
  30c95a:	1c0c      	adds	r4, r1, #0
  30c95c:	1c08      	adds	r0, r1, #0
  30c95e:	21fc      	movs	r1, #252
  30c960:	0589      	lsls	r1, r1, #22
  30c962:	f771 ef6a 	blx	27e838 <_stack+0x1fe838>
  30c966:	2800      	cmp	r0, #0
  30c968:	d107      	bne.n	30c97a <_ZN9Character14calculateScaleEf+0x22>
  30c96a:	4908      	ldr	r1, [pc, #32]	(30c98c <_ZN9Character14calculateScaleEf+0x34>)
  30c96c:	1c20      	adds	r0, r4, #0
  30c96e:	f772 ec0e 	blx	27f18c <_stack+0x1ff18c>
  30c972:	4907      	ldr	r1, [pc, #28]	(30c990 <_ZN9Character14calculateScaleEf+0x38>)
  30c974:	f772 eb32 	blx	27efdc <_stack+0x1fefdc>
  30c978:	bd10      	pop	{r4, pc}
  30c97a:	1c20      	adds	r0, r4, #0
  30c97c:	4905      	ldr	r1, [pc, #20]	(30c994 <_ZN9Character14calculateScaleEf+0x3c>)
  30c97e:	f772 ec06 	blx	27f18c <_stack+0x1ff18c>
  30c982:	4905      	ldr	r1, [pc, #20]	(30c998 <_ZN9Character14calculateScaleEf+0x40>)
  30c984:	f772 eb2a 	blx	27efdc <_stack+0x1fefdc>
  30c988:	e7f6      	b.n	30c978 <_ZN9Character14calculateScaleEf+0x20>
  30c98a:	46c0      	nop			(mov r8, r8)
  30c98c:	400ccccd 	.word	0x400ccccd
  30c990:	3e99999a 	.word	0x3e99999a
  30c994:	3e7ffffc 	.word	0x3e7ffffc
  30c998:	3f400001 	.word	0x3f400001
