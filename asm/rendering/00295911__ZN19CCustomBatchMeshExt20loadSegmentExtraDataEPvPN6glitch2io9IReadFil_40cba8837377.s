/* _ZN19CCustomBatchMeshExt20loadSegmentExtraDataEPvPN6glitch2io9IReadFileEb
 * CCustomBatchMeshExt::loadSegmentExtraData(void*, glitch::io::IReadFile*, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54660
 * Address: 0x00295911  Size: 0x42
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CCustomBatchMeshExt
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54660
 * Status: analysis listing
 */

00295910 <_ZN19CCustomBatchMeshExt20loadSegmentExtraDataEPvPN6glitch2io9IReadFileEb>:
  295910:	b570      	push	{r4, r5, r6, lr}
  295912:	b084      	sub	sp, #16
  295914:	466c      	mov	r4, sp
  295916:	340f      	adds	r4, #15
  295918:	1c0e      	adds	r6, r1, #0
  29591a:	466d      	mov	r5, sp
  29591c:	2100      	movs	r1, #0
  29591e:	6031      	str	r1, [r6, #0]
  295920:	9200      	str	r2, [sp, #0]
  295922:	9102      	str	r1, [sp, #8]
  295924:	7021      	strb	r1, [r4, #0]
  295926:	712b      	strb	r3, [r5, #4]
  295928:	6813      	ldr	r3, [r2, #0]
  29592a:	1c10      	adds	r0, r2, #0
  29592c:	1c21      	adds	r1, r4, #0
  29592e:	68db      	ldr	r3, [r3, #12]
  295930:	2201      	movs	r2, #1
  295932:	4798      	blx	r3
  295934:	7823      	ldrb	r3, [r4, #0]
  295936:	2b00      	cmp	r3, #0
  295938:	d009      	beq.n	29594e <_ZN19CCustomBatchMeshExt20loadSegmentExtraDataEPvPN6glitch2io9IReadFileEb+0x3e>
  29593a:	f7f9 ff97 	bl	28f86c <_ZN11SSegmentExt5AllocEv>
  29593e:	1c04      	adds	r4, r0, #0
  295940:	f7f9 f928 	bl	28eb94 <_ZN11SSegmentExtC1Ev>
  295944:	4668      	mov	r0, sp
  295946:	1c21      	adds	r1, r4, #0
  295948:	f7ff fed2 	bl	2956f0 <_ZrsI11SSegmentExtER14ReadFileStreamS2_RT_>
  29594c:	6034      	str	r4, [r6, #0]
  29594e:	b004      	add	sp, #16
  295950:	bd70      	pop	{r4, r5, r6, pc}
