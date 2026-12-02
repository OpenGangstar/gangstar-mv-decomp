/* _ZN12StreamReader12readStringExEP11IStreamBasePcy
 * StreamReader::readStringEx(IStreamBase*, char*, unsigned long long)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57336
 * Address: 0x00281889  Size: 0x22
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:StreamReader
 * Source file candidate: StreamReader.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57336
 * Status: analysis listing
 */

00281888 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>:
  281888:	b570      	push	{r4, r5, r6, lr}
  28188a:	1c1d      	adds	r5, r3, #0
  28188c:	6803      	ldr	r3, [r0, #0]
  28188e:	1c14      	adds	r4, r2, #0
  281890:	695e      	ldr	r6, [r3, #20]
  281892:	1c2b      	adds	r3, r5, #0
  281894:	47b0      	blx	r6
  281896:	2300      	movs	r3, #0
  281898:	42a0      	cmp	r0, r4
  28189a:	d002      	beq.n	2818a2 <_ZN12StreamReader12readStringExEP11IStreamBasePcy+0x1a>
  28189c:	061b      	lsls	r3, r3, #24
  28189e:	0e18      	lsrs	r0, r3, #24
  2818a0:	bd70      	pop	{r4, r5, r6, pc}
  2818a2:	42a9      	cmp	r1, r5
  2818a4:	d1fa      	bne.n	28189c <_ZN12StreamReader12readStringExEP11IStreamBasePcy+0x14>
  2818a6:	2301      	movs	r3, #1
  2818a8:	e7f8      	b.n	28189c <_ZN12StreamReader12readStringExEP11IStreamBasePcy+0x14>
