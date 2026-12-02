/* _ZN21CStreamTextureManager3GetEv
 * CStreamTextureManager::Get()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52610
 * Address: 0x002e17e1  Size: 0x54
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CStreamTextureManager
 * Source file candidate: CStreamTextureManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52610
 * Status: analysis listing
 */

002e17e0 <_ZN21CStreamTextureManager3GetEv>:
  2e17e0:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  2e17e2:	4c10      	ldr	r4, [pc, #64]	(2e1824 <_ZN21CStreamTextureManager3GetEv+0x44>)
  2e17e4:	4d10      	ldr	r5, [pc, #64]	(2e1828 <_ZN21CStreamTextureManager3GetEv+0x48>)
  2e17e6:	447c      	add	r4, pc
  2e17e8:	1966      	adds	r6, r4, r5
  2e17ea:	68f3      	ldr	r3, [r6, #12]
  2e17ec:	07da      	lsls	r2, r3, #31
  2e17ee:	d503      	bpl.n	2e17f8 <_ZN21CStreamTextureManager3GetEv+0x18>
  2e17f0:	1964      	adds	r4, r4, r5
  2e17f2:	1c20      	adds	r0, r4, #0
  2e17f4:	3010      	adds	r0, #16
  2e17f6:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  2e17f8:	1c37      	adds	r7, r6, #0
  2e17fa:	370c      	adds	r7, #12
  2e17fc:	1c38      	adds	r0, r7, #0
  2e17fe:	f79d ea08 	blx	27ec10 <_stack+0x1fec10>
  2e1802:	2800      	cmp	r0, #0
  2e1804:	d0f4      	beq.n	2e17f0 <_ZN21CStreamTextureManager3GetEv+0x10>
  2e1806:	3610      	adds	r6, #16
  2e1808:	1c30      	adds	r0, r6, #0
  2e180a:	f7ff ffcf 	bl	2e17ac <_ZN21CStreamTextureManagerC1Ev>
  2e180e:	1c38      	adds	r0, r7, #0
  2e1810:	f79d eb1e 	blx	27ee50 <_stack+0x1fee50>
  2e1814:	4b05      	ldr	r3, [pc, #20]	(2e182c <_ZN21CStreamTextureManager3GetEv+0x4c>)
  2e1816:	1c30      	adds	r0, r6, #0
  2e1818:	58e1      	ldr	r1, [r4, r3]
  2e181a:	4b05      	ldr	r3, [pc, #20]	(2e1830 <_ZN21CStreamTextureManager3GetEv+0x50>)
  2e181c:	58e2      	ldr	r2, [r4, r3]
  2e181e:	f79d e812 	blx	27e844 <_stack+0x1fe844>
  2e1822:	e7e5      	b.n	2e17f0 <_ZN21CStreamTextureManager3GetEv+0x10>
  2e1824:	0039239e 	.word	0x0039239e
  2e1828:	00431c04 	.word	0x00431c04
  2e182c:	00000a28 	.word	0x00000a28
  2e1830:	00001220 	.word	0x00001220
