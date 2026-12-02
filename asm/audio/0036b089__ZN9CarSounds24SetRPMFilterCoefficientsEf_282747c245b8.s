/* _ZN9CarSounds24SetRPMFilterCoefficientsEf
 * CarSounds::SetRPMFilterCoefficients(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56071
 * Address: 0x0036b089  Size: 0x4c
 * Instruction mode: Thumb
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:CarSounds
 * Source file candidate: CarSounds.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56071
 * Status: analysis listing
 */

0036b088 <_ZN9CarSounds24SetRPMFilterCoefficientsEf>:
  36b088:	b570      	push	{r4, r5, r6, lr}
  36b08a:	1c04      	adds	r4, r0, #0
  36b08c:	1c08      	adds	r0, r1, #0
  36b08e:	4910      	ldr	r1, [pc, #64]	(36b0d0 <_ZN9CarSounds24SetRPMFilterCoefficientsEf+0x48>)
  36b090:	f714 e87c 	blx	27f18c <_stack+0x1ff18c>
  36b094:	f713 edb0 	blx	27ebf8 <_stack+0x1febf8>
  36b098:	1c01      	adds	r1, r0, #0
  36b09a:	2080      	movs	r0, #128
  36b09c:	05c0      	lsls	r0, r0, #23
  36b09e:	f713 ec02 	blx	27e8a4 <_stack+0x1fe8a4>
  36b0a2:	1c05      	adds	r5, r0, #0
  36b0a4:	1c29      	adds	r1, r5, #0
  36b0a6:	f714 e872 	blx	27f18c <_stack+0x1ff18c>
  36b0aa:	21fe      	movs	r1, #254
  36b0ac:	0589      	lsls	r1, r1, #22
  36b0ae:	f713 ebfa 	blx	27e8a4 <_stack+0x1fe8a4>
  36b0b2:	f713 eb02 	blx	27e6b8 <_stack+0x1fe6b8>
  36b0b6:	1c29      	adds	r1, r5, #0
  36b0b8:	f713 ebf4 	blx	27e8a4 <_stack+0x1fe8a4>
  36b0bc:	21fe      	movs	r1, #254
  36b0be:	6460      	str	r0, [r4, #68]
  36b0c0:	0589      	lsls	r1, r1, #22
  36b0c2:	f713 ef8c 	blx	27efdc <_stack+0x1fefdc>
  36b0c6:	2300      	movs	r3, #0
  36b0c8:	6420      	str	r0, [r4, #64]
  36b0ca:	63e3      	str	r3, [r4, #60]
  36b0cc:	bd70      	pop	{r4, r5, r6, pc}
  36b0ce:	46c0      	nop			(mov r8, r8)
  36b0d0:	40490fdb 	.word	0x40490fdb
