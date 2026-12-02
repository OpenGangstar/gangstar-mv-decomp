/* _ZN9SpawnZoneC2Ev
 * SpawnZone::SpawnZone()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69276
 * Address: 0x0032e951  Size: 0x6c
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SpawnZone
 * Source file candidate: SpawnPoint.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69276
 * Status: analysis listing
 */

0032e950 <_ZN9SpawnZoneC2Ev>:
  32e950:	b570      	push	{r4, r5, r6, lr}
  32e952:	2101      	movs	r1, #1
  32e954:	4d16      	ldr	r5, [pc, #88]	(32e9b0 <_ZN9SpawnZoneC2Ev+0x60>)
  32e956:	1c04      	adds	r4, r0, #0
  32e958:	f7fd fb0c 	bl	32bf74 <_ZN10SpawnPointC2Eb>
  32e95c:	4b15      	ldr	r3, [pc, #84]	(32e9b4 <_ZN9SpawnZoneC2Ev+0x64>)
  32e95e:	447d      	add	r5, pc
  32e960:	1c20      	adds	r0, r4, #0
  32e962:	58eb      	ldr	r3, [r5, r3]
  32e964:	3058      	adds	r0, #88
  32e966:	2500      	movs	r5, #0
  32e968:	3308      	adds	r3, #8
  32e96a:	6023      	str	r3, [r4, #0]
  32e96c:	4b12      	ldr	r3, [pc, #72]	(32e9b8 <_ZN9SpawnZoneC2Ev+0x68>)
  32e96e:	64e5      	str	r5, [r4, #76]
  32e970:	6525      	str	r5, [r4, #80]
  32e972:	6323      	str	r3, [r4, #48]
  32e974:	6363      	str	r3, [r4, #52]
  32e976:	63a3      	str	r3, [r4, #56]
  32e978:	23fe      	movs	r3, #254
  32e97a:	059b      	lsls	r3, r3, #22
  32e97c:	63e3      	str	r3, [r4, #60]
  32e97e:	6423      	str	r3, [r4, #64]
  32e980:	6463      	str	r3, [r4, #68]
  32e982:	1c23      	adds	r3, r4, #0
  32e984:	3368      	adds	r3, #104
  32e986:	6565      	str	r5, [r4, #84]
  32e988:	66a0      	str	r0, [r4, #104]
  32e98a:	66e3      	str	r3, [r4, #108]
  32e98c:	f7fe fde4 	bl	32d558 <_ZN9stlp_priv12_String_baseIcSaIcEE17_M_allocate_blockEj.clone.5>
  32e990:	6ea3      	ldr	r3, [r4, #104]
  32e992:	1c20      	adds	r0, r4, #0
  32e994:	701d      	strb	r5, [r3, #0]
  32e996:	2380      	movs	r3, #128
  32e998:	50e5      	str	r5, [r4, r3]
  32e99a:	2384      	movs	r3, #132
  32e99c:	6725      	str	r5, [r4, #112]
  32e99e:	6765      	str	r5, [r4, #116]
  32e9a0:	67a5      	str	r5, [r4, #120]
  32e9a2:	67e5      	str	r5, [r4, #124]
  32e9a4:	50e5      	str	r5, [r4, r3]
  32e9a6:	f7ff ff83 	bl	32e8b0 <_ZN9SpawnZone3AddEPS_>
  32e9aa:	1c20      	adds	r0, r4, #0
  32e9ac:	bd70      	pop	{r4, r5, r6, pc}
  32e9ae:	46c0      	nop			(mov r8, r8)
  32e9b0:	00345226 	.word	0x00345226
  32e9b4:	00003590 	.word	0x00003590
  32e9b8:	bf800000 	.word	0xbf800000
