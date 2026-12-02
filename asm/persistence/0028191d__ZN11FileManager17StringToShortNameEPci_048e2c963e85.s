/* _ZN11FileManager17StringToShortNameEPci
 * FileManager::StringToShortName(char*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60498
 * Address: 0x0028191d  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:FileManager
 * Source file candidate: FileManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60498
 * Status: analysis listing
 */

0028191c <_ZN11FileManager17StringToShortNameEPci>:
  28191c:	b570      	push	{r4, r5, r6, lr}
  28191e:	2901      	cmp	r1, #1
  281920:	dd17      	ble.n	281952 <_ZN11FileManager17StringToShortNameEPci+0x36>
  281922:	1e4c      	subs	r4, r1, #1
  281924:	2300      	movs	r3, #0
  281926:	255f      	movs	r5, #95
  281928:	e00b      	b.n	281942 <_ZN11FileManager17StringToShortNameEPci+0x26>
  28192a:	26bf      	movs	r6, #191
  28192c:	0636      	lsls	r6, r6, #24
  28192e:	0e0a      	lsrs	r2, r1, #24
  281930:	1989      	adds	r1, r1, r6
  281932:	0e09      	lsrs	r1, r1, #24
  281934:	2919      	cmp	r1, #25
  281936:	d801      	bhi.n	28193c <_ZN11FileManager17StringToShortNameEPci+0x20>
  281938:	3220      	adds	r2, #32
  28193a:	54c2      	strb	r2, [r0, r3]
  28193c:	3301      	adds	r3, #1
  28193e:	42a3      	cmp	r3, r4
  281940:	d007      	beq.n	281952 <_ZN11FileManager17StringToShortNameEPci+0x36>
  281942:	5cc2      	ldrb	r2, [r0, r3]
  281944:	0611      	lsls	r1, r2, #24
  281946:	2a2e      	cmp	r2, #46
  281948:	d1ef      	bne.n	28192a <_ZN11FileManager17StringToShortNameEPci+0xe>
  28194a:	54c5      	strb	r5, [r0, r3]
  28194c:	3301      	adds	r3, #1
  28194e:	42a3      	cmp	r3, r4
  281950:	d1f7      	bne.n	281942 <_ZN11FileManager17StringToShortNameEPci+0x26>
  281952:	bd70      	pop	{r4, r5, r6, pc}
