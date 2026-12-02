/* _ZN11FileManager16StringToBaseNameEPci
 * FileManager::StringToBaseName(char*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60660
 * Address: 0x00281955  Size: 0x22
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:FileManager
 * Source file candidate: FileManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60660
 * Status: analysis listing
 */

00281954 <_ZN11FileManager16StringToBaseNameEPci>:
  281954:	3901      	subs	r1, #1
  281956:	d40d      	bmi.n	281974 <_ZN11FileManager16StringToBaseNameEPci+0x20>
  281958:	1840      	adds	r0, r0, r1
  28195a:	2200      	movs	r2, #0
  28195c:	e002      	b.n	281964 <_ZN11FileManager16StringToBaseNameEPci+0x10>
  28195e:	3801      	subs	r0, #1
  281960:	3901      	subs	r1, #1
  281962:	d307      	bcc.n	281974 <_ZN11FileManager16StringToBaseNameEPci+0x20>
  281964:	2300      	movs	r3, #0
  281966:	56c3      	ldrsb	r3, [r0, r3]
  281968:	2b5f      	cmp	r3, #95
  28196a:	d1f8      	bne.n	28195e <_ZN11FileManager16StringToBaseNameEPci+0xa>
  28196c:	7002      	strb	r2, [r0, #0]
  28196e:	3801      	subs	r0, #1
  281970:	3901      	subs	r1, #1
  281972:	d2f7      	bcs.n	281964 <_ZN11FileManager16StringToBaseNameEPci+0x10>
  281974:	4770      	bx	lr
