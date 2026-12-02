/* _ZN6CSound4InitEN3vox10DataHandleEPKc
 * CSound::Init(vox::DataHandle, char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64607
 * Address: 0x0036d975  Size: 0xa8
 * Instruction mode: Thumb
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:CSound
 * Source file candidate: CSound.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64607
 * Status: analysis listing
 */

0036d974 <_ZN6CSound4InitEN3vox10DataHandleEPKc>:
  36d974:	b5f0      	push	{r4, r5, r6, r7, lr}
  36d976:	4647      	mov	r7, r8
  36d978:	b480      	push	{r7}
  36d97a:	2304      	movs	r3, #4
  36d97c:	2400      	movs	r4, #0
  36d97e:	6603      	str	r3, [r0, #96]
  36d980:	2358      	movs	r3, #88
  36d982:	b08c      	sub	sp, #48
  36d984:	54c4      	strb	r4, [r0, r3]
  36d986:	6742      	str	r2, [r0, #116]
  36d988:	6684      	str	r4, [r0, #104]
  36d98a:	66c4      	str	r4, [r0, #108]
  36d98c:	6704      	str	r4, [r0, #112]
  36d98e:	6784      	str	r4, [r0, #120]
  36d990:	6644      	str	r4, [r0, #100]
  36d992:	1c07      	adds	r7, r0, #0
  36d994:	1c0e      	adds	r6, r1, #0
  36d996:	f1db fd2b 	bl	5493f0 <_ZN3vox9VoxEngine12GetVoxEngineEv>
  36d99a:	2308      	movs	r3, #8
  36d99c:	19db      	adds	r3, r3, r7
  36d99e:	1c05      	adds	r5, r0, #0
  36d9a0:	4698      	mov	r8, r3
  36d9a2:	1c31      	adds	r1, r6, #0
  36d9a4:	1c18      	adds	r0, r3, #0
  36d9a6:	ae02      	add	r6, sp, #8
  36d9a8:	f1e0 fa36 	bl	54de18 <_ZN3vox10DataHandleaSERKS0_>
  36d9ac:	3730      	adds	r7, #48
  36d9ae:	4642      	mov	r2, r8
  36d9b0:	1c30      	adds	r0, r6, #0
  36d9b2:	1c29      	adds	r1, r5, #0
  36d9b4:	2300      	movs	r3, #0
  36d9b6:	9400      	str	r4, [sp, #0]
  36d9b8:	f1db fabe 	bl	548f38 <_ZN3vox9VoxEngine13CreateEmitterERNS_10DataHandleEiPv>
  36d9bc:	1c31      	adds	r1, r6, #0
  36d9be:	1c38      	adds	r0, r7, #0
  36d9c0:	f1de fdd4 	bl	54c56c <_ZN3vox13EmitterHandleaSERKS0_>
  36d9c4:	1c30      	adds	r0, r6, #0
  36d9c6:	f1de fdf7 	bl	54c5b8 <_ZN3vox13EmitterHandleD1Ev>
  36d9ca:	1c28      	adds	r0, r5, #0
  36d9cc:	1c39      	adds	r1, r7, #0
  36d9ce:	2200      	movs	r2, #0
  36d9d0:	2301      	movs	r3, #1
  36d9d2:	f1db f82b 	bl	548a2c <_ZN3vox9VoxEngine22Set3DEmitterParameteriERNS_13EmitterHandleEii>
  36d9d6:	1c28      	adds	r0, r5, #0
  36d9d8:	1c39      	adds	r1, r7, #0
  36d9da:	2201      	movs	r2, #1
  36d9dc:	4b0d      	ldr	r3, [pc, #52]	(36da14 <_ZN6CSound4InitEN3vox10DataHandleEPKc+0xa0>)
  36d9de:	f1db f835 	bl	548a4c <_ZN3vox9VoxEngine22Set3DEmitterParameterfERNS_13EmitterHandleEif>
  36d9e2:	1c28      	adds	r0, r5, #0
  36d9e4:	1c39      	adds	r1, r7, #0
  36d9e6:	2202      	movs	r2, #2
  36d9e8:	4b0b      	ldr	r3, [pc, #44]	(36da18 <_ZN6CSound4InitEN3vox10DataHandleEPKc+0xa4>)
  36d9ea:	f1db f82f 	bl	548a4c <_ZN3vox9VoxEngine22Set3DEmitterParameterfERNS_13EmitterHandleEif>
  36d9ee:	23fe      	movs	r3, #254
  36d9f0:	1c28      	adds	r0, r5, #0
  36d9f2:	1c39      	adds	r1, r7, #0
  36d9f4:	2203      	movs	r2, #3
  36d9f6:	059b      	lsls	r3, r3, #22
  36d9f8:	f1db f828 	bl	548a4c <_ZN3vox9VoxEngine22Set3DEmitterParameterfERNS_13EmitterHandleEif>
  36d9fc:	2300      	movs	r3, #0
  36d9fe:	1c28      	adds	r0, r5, #0
  36da00:	1c39      	adds	r1, r7, #0
  36da02:	1c1a      	adds	r2, r3, #0
  36da04:	9300      	str	r3, [sp, #0]
  36da06:	f1db f869 	bl	548adc <_ZN3vox9VoxEngine20Set3DEmitterPositionERNS_13EmitterHandleEfff>
  36da0a:	b00c      	add	sp, #48
  36da0c:	bc04      	pop	{r2}
  36da0e:	4690      	mov	r8, r2
  36da10:	bdf0      	pop	{r4, r5, r6, r7, pc}
  36da12:	46c0      	nop			(mov r8, r8)
  36da14:	458ca000 	.word	0x458ca000
  36da18:	42c80000 	.word	0x42c80000
