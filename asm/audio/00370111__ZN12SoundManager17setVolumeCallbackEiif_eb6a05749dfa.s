/* _ZN12SoundManager17setVolumeCallbackEiif
 * SoundManager::setVolumeCallback(int, int, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50371
 * Address: 0x00370111  Size: 0x5c
 * Instruction mode: Thumb
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:SoundManager
 * Source file candidate: SoundManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50371
 * Status: analysis listing
 */

00370110 <_ZN12SoundManager17setVolumeCallbackEiif>:
  370110:	b5f0      	push	{r4, r5, r6, r7, lr}
  370112:	4647      	mov	r7, r8
  370114:	b480      	push	{r7}
  370116:	4b12      	ldr	r3, [pc, #72]	(370160 <_ZN12SoundManager17setVolumeCallbackEiif+0x50>)
  370118:	1c16      	adds	r6, r2, #0
  37011a:	4a12      	ldr	r2, [pc, #72]	(370164 <_ZN12SoundManager17setVolumeCallbackEiif+0x54>)
  37011c:	447b      	add	r3, pc
  37011e:	1c05      	adds	r5, r0, #0
  370120:	589b      	ldr	r3, [r3, r2]
  370122:	1c0c      	adds	r4, r1, #0
  370124:	781b      	ldrb	r3, [r3, #0]
  370126:	2b00      	cmp	r3, #0
  370128:	d016      	beq.n	370158 <_ZN12SoundManager17setVolumeCallbackEiif+0x48>
  37012a:	2900      	cmp	r1, #0
  37012c:	db14      	blt.n	370158 <_ZN12SoundManager17setVolumeCallbackEiif+0x48>
  37012e:	f714 ff35 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  370132:	4680      	mov	r8, r0
  370134:	f714 ff32 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  370138:	f7fe f9ac 	bl	36e494 <_ZNK12SoundManager12getSfxVolumeEv>
  37013c:	490a      	ldr	r1, [pc, #40]	(370168 <_ZN12SoundManager17setVolumeCallbackEiif+0x58>)
  37013e:	1c07      	adds	r7, r0, #0
  370140:	1c30      	adds	r0, r6, #0
  370142:	f70f e824 	blx	27f18c <_stack+0x1ff18c>
  370146:	1c39      	adds	r1, r7, #0
  370148:	f70f e820 	blx	27f18c <_stack+0x1ff18c>
  37014c:	1c29      	adds	r1, r5, #0
  37014e:	1c03      	adds	r3, r0, #0
  370150:	1c22      	adds	r2, r4, #0
  370152:	4640      	mov	r0, r8
  370154:	f7fe f968 	bl	36e428 <_ZN12SoundManager9setVolumeEiif>
  370158:	bc04      	pop	{r2}
  37015a:	4690      	mov	r8, r2
  37015c:	bdf0      	pop	{r4, r5, r6, r7, pc}
  37015e:	46c0      	nop			(mov r8, r8)
  370160:	00303a68 	.word	0x00303a68
  370164:	00000a90 	.word	0x00000a90
  370168:	3c23d70a 	.word	0x3c23d70a
