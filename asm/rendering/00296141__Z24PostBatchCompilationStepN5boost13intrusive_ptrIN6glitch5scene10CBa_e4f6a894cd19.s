/* _Z24PostBatchCompilationStepN5boost13intrusive_ptrIN6glitch5scene10CBatchMeshEEE
 * PostBatchCompilationStep(boost::intrusive_ptr<glitch::scene::CBatchMesh>)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59887
 * Address: 0x00296141  Size: 0xac
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:PostBatchCompilationStep
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59887
 * Status: analysis listing
 */

00296140 <_Z24PostBatchCompilationStepN5boost13intrusive_ptrIN6glitch5scene10CBatchMeshEEE>:
  296140:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  296142:	4657      	mov	r7, sl
  296144:	4646      	mov	r6, r8
  296146:	b4c0      	push	{r6, r7}
  296148:	4b26      	ldr	r3, [pc, #152]	(2961e4 <_Z24PostBatchCompilationStepN5boost13intrusive_ptrIN6glitch5scene10CBatchMeshEEE+0xa4>)
  29614a:	4a27      	ldr	r2, [pc, #156]	(2961e8 <_Z24PostBatchCompilationStepN5boost13intrusive_ptrIN6glitch5scene10CBatchMeshEEE+0xa8>)
  29614c:	6805      	ldr	r5, [r0, #0]
  29614e:	447b      	add	r3, pc
  296150:	589f      	ldr	r7, [r3, r2]
  296152:	68bc      	ldr	r4, [r7, #8]
  296154:	46ba      	mov	sl, r7
  296156:	4554      	cmp	r4, sl
  296158:	d031      	beq.n	2961be <_Z24PostBatchCompilationStepN5boost13intrusive_ptrIN6glitch5scene10CBatchMeshEEE+0x7e>
  29615a:	1c20      	adds	r0, r4, #0
  29615c:	3010      	adds	r0, #16
  29615e:	f7ff ff95 	bl	29608c <_ZNSt3mapISsjSt4lessISsESaISt4pairIKSsjEEEixISsEERjRKT_.clone.13>
  296162:	6806      	ldr	r6, [r0, #0]
  296164:	1c20      	adds	r0, r4, #0
  296166:	3028      	adds	r0, #40
  296168:	f7ff ff90 	bl	29608c <_ZNSt3mapISsjSt4lessISsESaISt4pairIKSsjEEEixISsEERjRKT_.clone.13>
  29616c:	6f2a      	ldr	r2, [r5, #112]
  29616e:	68ab      	ldr	r3, [r5, #8]
  296170:	1c01      	adds	r1, r0, #0
  296172:	4356      	muls	r6, r2
  296174:	6a2f      	ldr	r7, [r5, #32]
  296176:	199e      	adds	r6, r3, r6
  296178:	6af0      	ldr	r0, [r6, #44]
  29617a:	680e      	ldr	r6, [r1, #0]
  29617c:	6969      	ldr	r1, [r5, #20]
  29617e:	46bc      	mov	ip, r7
  296180:	00f6      	lsls	r6, r6, #3
  296182:	198e      	adds	r6, r1, r6
  296184:	6831      	ldr	r1, [r6, #0]
  296186:	008f      	lsls	r7, r1, #2
  296188:	46b8      	mov	r8, r7
  29618a:	4441      	add	r1, r8
  29618c:	0089      	lsls	r1, r1, #2
  29618e:	4461      	add	r1, ip
  296190:	8989      	ldrh	r1, [r1, #12]
  296192:	468c      	mov	ip, r1
  296194:	6871      	ldr	r1, [r6, #4]
  296196:	4461      	add	r1, ip
  296198:	4351      	muls	r1, r2
  29619a:	1859      	adds	r1, r3, r1
  29619c:	2800      	cmp	r0, #0
  29619e:	d003      	beq.n	2961a8 <_Z24PostBatchCompilationStepN5boost13intrusive_ptrIN6glitch5scene10CBatchMeshEEE+0x68>
  2961a0:	2900      	cmp	r1, #0
  2961a2:	d001      	beq.n	2961a8 <_Z24PostBatchCompilationStepN5boost13intrusive_ptrIN6glitch5scene10CBatchMeshEEE+0x68>
  2961a4:	f7f8 fd0a 	bl	28ebbc <_ZN11SSegmentExt9AddTargetEPN6glitch5scene10CBatchMesh8SSegmentE>
  2961a8:	68e2      	ldr	r2, [r4, #12]
  2961aa:	2a00      	cmp	r2, #0
  2961ac:	d101      	bne.n	2961b2 <_Z24PostBatchCompilationStepN5boost13intrusive_ptrIN6glitch5scene10CBatchMeshEEE+0x72>
  2961ae:	e00a      	b.n	2961c6 <_Z24PostBatchCompilationStepN5boost13intrusive_ptrIN6glitch5scene10CBatchMeshEEE+0x86>
  2961b0:	1c1a      	adds	r2, r3, #0
  2961b2:	6893      	ldr	r3, [r2, #8]
  2961b4:	2b00      	cmp	r3, #0
  2961b6:	d1fb      	bne.n	2961b0 <_Z24PostBatchCompilationStepN5boost13intrusive_ptrIN6glitch5scene10CBatchMeshEEE+0x70>
  2961b8:	1c14      	adds	r4, r2, #0
  2961ba:	4554      	cmp	r4, sl
  2961bc:	d1cd      	bne.n	29615a <_Z24PostBatchCompilationStepN5boost13intrusive_ptrIN6glitch5scene10CBatchMeshEEE+0x1a>
  2961be:	bc0c      	pop	{r2, r3}
  2961c0:	4690      	mov	r8, r2
  2961c2:	469a      	mov	sl, r3
  2961c4:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  2961c6:	6863      	ldr	r3, [r4, #4]
  2961c8:	2200      	movs	r2, #0
  2961ca:	68d9      	ldr	r1, [r3, #12]
  2961cc:	428c      	cmp	r4, r1
  2961ce:	d105      	bne.n	2961dc <_Z24PostBatchCompilationStepN5boost13intrusive_ptrIN6glitch5scene10CBatchMeshEEE+0x9c>
  2961d0:	1c1c      	adds	r4, r3, #0
  2961d2:	685b      	ldr	r3, [r3, #4]
  2961d4:	68da      	ldr	r2, [r3, #12]
  2961d6:	42a2      	cmp	r2, r4
  2961d8:	d0fa      	beq.n	2961d0 <_Z24PostBatchCompilationStepN5boost13intrusive_ptrIN6glitch5scene10CBatchMeshEEE+0x90>
  2961da:	68e2      	ldr	r2, [r4, #12]
  2961dc:	4293      	cmp	r3, r2
  2961de:	d0ba      	beq.n	296156 <_Z24PostBatchCompilationStepN5boost13intrusive_ptrIN6glitch5scene10CBatchMeshEEE+0x16>
  2961e0:	1c1c      	adds	r4, r3, #0
  2961e2:	e7b8      	b.n	296156 <_Z24PostBatchCompilationStepN5boost13intrusive_ptrIN6glitch5scene10CBatchMeshEEE+0x16>
  2961e4:	003dda36 	.word	0x003dda36
  2961e8:	00001758 	.word	0x00001758
