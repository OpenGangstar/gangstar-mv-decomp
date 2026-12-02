/* _ZN13StringManager9formatURLEPKcPc
 * StringManager::formatURL(char const*, char*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52126
 * Address: 0x00365ea9  Size: 0x40
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:StringManager
 * Source file candidate: StringManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52126
 * Status: analysis listing
 */

00365ea8 <_ZN13StringManager9formatURLEPKcPc>:
  365ea8:	b570      	push	{r4, r5, r6, lr}
  365eaa:	4c0c      	ldr	r4, [pc, #48]	(365edc <_ZN13StringManager9formatURLEPKcPc+0x34>)
  365eac:	1c0d      	adds	r5, r1, #0
  365eae:	490c      	ldr	r1, [pc, #48]	(365ee0 <_ZN13StringManager9formatURLEPKcPc+0x38>)
  365eb0:	447c      	add	r4, pc
  365eb2:	1c06      	adds	r6, r0, #0
  365eb4:	2217      	movs	r2, #23
  365eb6:	1861      	adds	r1, r4, r1
  365eb8:	1c28      	adds	r0, r5, #0
  365eba:	f718 eef8 	blx	27ecac <_stack+0x1fecac>
  365ebe:	1c31      	adds	r1, r6, #0
  365ec0:	1c28      	adds	r0, r5, #0
  365ec2:	f719 e96a 	blx	27f198 <_stack+0x1ff198>
  365ec6:	1c28      	adds	r0, r5, #0
  365ec8:	f718 eae2 	blx	27e490 <_stack+0x1fe490>
  365ecc:	4905      	ldr	r1, [pc, #20]	(365ee4 <_ZN13StringManager9formatURLEPKcPc+0x3c>)
  365ece:	1828      	adds	r0, r5, r0
  365ed0:	2208      	movs	r2, #8
  365ed2:	1861      	adds	r1, r4, r1
  365ed4:	f718 eeea 	blx	27ecac <_stack+0x1fecac>
  365ed8:	bd70      	pop	{r4, r5, r6, pc}
  365eda:	46c0      	nop			(mov r8, r8)
  365edc:	0030dcd4 	.word	0x0030dcd4
  365ee0:	fff51170 	.word	0xfff51170
  365ee4:	fff4f4ec 	.word	0xfff4f4ec
