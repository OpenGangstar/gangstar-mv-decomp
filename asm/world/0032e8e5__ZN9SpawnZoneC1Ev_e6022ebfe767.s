/* _ZN9SpawnZoneC1Ev
 * SpawnZone::SpawnZone()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67715
 * Address: 0x0032e8e5  Size: 0x6c
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SpawnZone
 * Source file candidate: SpawnPoint.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67715
 * Status: analysis listing
 */

0032e8e4 <_ZN9SpawnZoneC1Ev>:
  32e8e4:	b570      	push	{r4, r5, r6, lr}
  32e8e6:	2101      	movs	r1, #1
  32e8e8:	4d16      	ldr	r5, [pc, #88]	(32e944 <_ZN9SpawnZoneC1Ev+0x60>)
  32e8ea:	1c04      	adds	r4, r0, #0
  32e8ec:	f7fd fb42 	bl	32bf74 <_ZN10SpawnPointC2Eb>
  32e8f0:	4b15      	ldr	r3, [pc, #84]	(32e948 <_ZN9SpawnZoneC1Ev+0x64>)
  32e8f2:	447d      	add	r5, pc
  32e8f4:	1c20      	adds	r0, r4, #0
  32e8f6:	58eb      	ldr	r3, [r5, r3]
  32e8f8:	3058      	adds	r0, #88
  32e8fa:	2500      	movs	r5, #0
  32e8fc:	3308      	adds	r3, #8
  32e8fe:	6023      	str	r3, [r4, #0]
  32e900:	4b12      	ldr	r3, [pc, #72]	(32e94c <_ZN9SpawnZoneC1Ev+0x68>)
  32e902:	64e5      	str	r5, [r4, #76]
  32e904:	6525      	str	r5, [r4, #80]
  32e906:	6323      	str	r3, [r4, #48]
  32e908:	6363      	str	r3, [r4, #52]
  32e90a:	63a3      	str	r3, [r4, #56]
  32e90c:	23fe      	movs	r3, #254
  32e90e:	059b      	lsls	r3, r3, #22
  32e910:	63e3      	str	r3, [r4, #60]
  32e912:	6423      	str	r3, [r4, #64]
  32e914:	6463      	str	r3, [r4, #68]
  32e916:	1c23      	adds	r3, r4, #0
  32e918:	3368      	adds	r3, #104
  32e91a:	6565      	str	r5, [r4, #84]
  32e91c:	66a0      	str	r0, [r4, #104]
  32e91e:	66e3      	str	r3, [r4, #108]
  32e920:	f7fe fe1a 	bl	32d558 <_ZN9stlp_priv12_String_baseIcSaIcEE17_M_allocate_blockEj.clone.5>
  32e924:	6ea3      	ldr	r3, [r4, #104]
  32e926:	1c20      	adds	r0, r4, #0
  32e928:	701d      	strb	r5, [r3, #0]
  32e92a:	2380      	movs	r3, #128
  32e92c:	50e5      	str	r5, [r4, r3]
  32e92e:	2384      	movs	r3, #132
  32e930:	6725      	str	r5, [r4, #112]
  32e932:	6765      	str	r5, [r4, #116]
  32e934:	67a5      	str	r5, [r4, #120]
  32e936:	67e5      	str	r5, [r4, #124]
  32e938:	50e5      	str	r5, [r4, r3]
  32e93a:	f7ff ffb9 	bl	32e8b0 <_ZN9SpawnZone3AddEPS_>
  32e93e:	1c20      	adds	r0, r4, #0
  32e940:	bd70      	pop	{r4, r5, r6, pc}
  32e942:	46c0      	nop			(mov r8, r8)
  32e944:	00345292 	.word	0x00345292
  32e948:	00003590 	.word	0x00003590
  32e94c:	bf800000 	.word	0xbf800000
