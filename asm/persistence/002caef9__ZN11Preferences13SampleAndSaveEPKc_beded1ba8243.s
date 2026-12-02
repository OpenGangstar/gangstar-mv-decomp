/* _ZN11Preferences13SampleAndSaveEPKc
 * Preferences::SampleAndSave(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67981
 * Address: 0x002caef9  Size: 0x224
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:Preferences
 * Source file candidate: Preferences.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67981
 * Status: analysis listing
 */

002caef8 <_ZN11Preferences13SampleAndSaveEPKc>:
  2caef8:	b5f0      	push	{r4, r5, r6, r7, lr}
  2caefa:	4657      	mov	r7, sl
  2caefc:	464e      	mov	r6, r9
  2caefe:	4645      	mov	r5, r8
  2caf00:	b4e0      	push	{r5, r6, r7}
  2caf02:	4d76      	ldr	r5, [pc, #472]	(2cb0dc <_ZN11Preferences13SampleAndSaveEPKc+0x1e4>)
  2caf04:	4a76      	ldr	r2, [pc, #472]	(2cb0e0 <_ZN11Preferences13SampleAndSaveEPKc+0x1e8>)
  2caf06:	4c77      	ldr	r4, [pc, #476]	(2cb0e4 <_ZN11Preferences13SampleAndSaveEPKc+0x1ec>)
  2caf08:	447d      	add	r5, pc
  2caf0a:	58ab      	ldr	r3, [r5, r2]
  2caf0c:	4692      	mov	sl, r2
  2caf0e:	4a76      	ldr	r2, [pc, #472]	(2cb0e8 <_ZN11Preferences13SampleAndSaveEPKc+0x1f0>)
  2caf10:	681b      	ldr	r3, [r3, #0]
  2caf12:	44a5      	add	sp, r4
  2caf14:	446a      	add	r2, sp
  2caf16:	af0e      	add	r7, sp, #56
  2caf18:	6013      	str	r3, [r2, #0]
  2caf1a:	1c06      	adds	r6, r0, #0
  2caf1c:	22b2      	movs	r2, #178
  2caf1e:	1c38      	adds	r0, r7, #0
  2caf20:	f09e feba 	bl	369c98 <_ZN10FileStreamC1EPKci>
  2caf24:	1c38      	adds	r0, r7, #0
  2caf26:	f09e fd9b 	bl	369a60 <_ZNK10FileStream7IsValidEv>
  2caf2a:	2400      	movs	r4, #0
  2caf2c:	2800      	cmp	r0, #0
  2caf2e:	d114      	bne.n	2caf5a <_ZN11Preferences13SampleAndSaveEPKc+0x62>
  2caf30:	1c38      	adds	r0, r7, #0
  2caf32:	f09e fe73 	bl	369c1c <_ZN10FileStreamD1Ev>
  2caf36:	4651      	mov	r1, sl
  2caf38:	586b      	ldr	r3, [r5, r1]
  2caf3a:	496b      	ldr	r1, [pc, #428]	(2cb0e8 <_ZN11Preferences13SampleAndSaveEPKc+0x1f0>)
  2caf3c:	1c20      	adds	r0, r4, #0
  2caf3e:	4469      	add	r1, sp
  2caf40:	680a      	ldr	r2, [r1, #0]
  2caf42:	681b      	ldr	r3, [r3, #0]
  2caf44:	429a      	cmp	r2, r3
  2caf46:	d000      	beq.n	2caf4a <_ZN11Preferences13SampleAndSaveEPKc+0x52>
  2caf48:	e0c5      	b.n	2cb0d6 <_ZN11Preferences13SampleAndSaveEPKc+0x1de>
  2caf4a:	23c6      	movs	r3, #198
  2caf4c:	00db      	lsls	r3, r3, #3
  2caf4e:	449d      	add	sp, r3
  2caf50:	bc1c      	pop	{r2, r3, r4}
  2caf52:	4690      	mov	r8, r2
  2caf54:	4699      	mov	r9, r3
  2caf56:	46a2      	mov	sl, r4
  2caf58:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2caf5a:	ac0a      	add	r4, sp, #40
  2caf5c:	2200      	movs	r2, #0
  2caf5e:	1c20      	adds	r0, r4, #0
  2caf60:	1c39      	adds	r1, r7, #0
  2caf62:	f09e fcf3 	bl	36994c <_ZN10DataStreamC1ER6StreamNS_6endianE>
  2caf66:	1c21      	adds	r1, r4, #0
  2caf68:	1c30      	adds	r0, r6, #0
  2caf6a:	f7ff fbab 	bl	2ca6c4 <_ZN11Persistence13SetDataStreamEP10DataStream>
  2caf6e:	4b5f      	ldr	r3, [pc, #380]	(2cb0ec <_ZN11Preferences13SampleAndSaveEPKc+0x1f4>)
  2caf70:	ac06      	add	r4, sp, #24
  2caf72:	1c21      	adds	r1, r4, #0
  2caf74:	58eb      	ldr	r3, [r5, r3]
  2caf76:	1c30      	adds	r0, r6, #0
  2caf78:	3308      	adds	r3, #8
  2caf7a:	9306      	str	r3, [sp, #24]
  2caf7c:	4b5c      	ldr	r3, [pc, #368]	(2cb0f0 <_ZN11Preferences13SampleAndSaveEPKc+0x1f8>)
  2caf7e:	58eb      	ldr	r3, [r5, r3]
  2caf80:	681b      	ldr	r3, [r3, #0]
  2caf82:	4698      	mov	r8, r3
  2caf84:	2301      	movs	r3, #1
  2caf86:	425b      	negs	r3, r3
  2caf88:	6063      	str	r3, [r4, #4]
  2caf8a:	4b5a      	ldr	r3, [pc, #360]	(2cb0f4 <_ZN11Preferences13SampleAndSaveEPKc+0x1fc>)
  2caf8c:	60e3      	str	r3, [r4, #12]
  2caf8e:	f7ff fb9b 	bl	2ca6c8 <_ZN11Persistence10WriteBlockERKNS_5BlockE>
  2caf92:	2300      	movs	r3, #0
  2caf94:	6063      	str	r3, [r4, #4]
  2caf96:	4641      	mov	r1, r8
  2caf98:	69cb      	ldr	r3, [r1, #28]
  2caf9a:	1c30      	adds	r0, r6, #0
  2caf9c:	1c21      	adds	r1, r4, #0
  2caf9e:	60e3      	str	r3, [r4, #12]
  2cafa0:	f7ff fb92 	bl	2ca6c8 <_ZN11Persistence10WriteBlockERKNS_5BlockE>
  2cafa4:	2301      	movs	r3, #1
  2cafa6:	4642      	mov	r2, r8
  2cafa8:	6063      	str	r3, [r4, #4]
  2cafaa:	6a13      	ldr	r3, [r2, #32]
  2cafac:	4a52      	ldr	r2, [pc, #328]	(2cb0f8 <_ZN11Preferences13SampleAndSaveEPKc+0x200>)
  2cafae:	4293      	cmp	r3, r2
  2cafb0:	d100      	bne.n	2cafb4 <_ZN11Preferences13SampleAndSaveEPKc+0xbc>
  2cafb2:	e08e      	b.n	2cb0d2 <_ZN11Preferences13SampleAndSaveEPKc+0x1da>
  2cafb4:	1c21      	adds	r1, r4, #0
  2cafb6:	60e3      	str	r3, [r4, #12]
  2cafb8:	1c30      	adds	r0, r6, #0
  2cafba:	f7ff fb85 	bl	2ca6c8 <_ZN11Persistence10WriteBlockERKNS_5BlockE>
  2cafbe:	2302      	movs	r3, #2
  2cafc0:	6063      	str	r3, [r4, #4]
  2cafc2:	f7b7 fa21 	bl	282408 <_ZN11Application11GetInstanceEv>
  2cafc6:	4b4d      	ldr	r3, [pc, #308]	(2cb0fc <_ZN11Preferences13SampleAndSaveEPKc+0x204>)
  2cafc8:	1c21      	adds	r1, r4, #0
  2cafca:	58c3      	ldr	r3, [r0, r3]
  2cafcc:	1c30      	adds	r0, r6, #0
  2cafce:	685b      	ldr	r3, [r3, #4]
  2cafd0:	60e3      	str	r3, [r4, #12]
  2cafd2:	f7ff fb79 	bl	2ca6c8 <_ZN11Persistence10WriteBlockERKNS_5BlockE>
  2cafd6:	2303      	movs	r3, #3
  2cafd8:	6063      	str	r3, [r4, #4]
  2cafda:	f002 febd 	bl	2cdd58 <_ZN12StoryManager11getInstanceEv>
  2cafde:	6802      	ldr	r2, [r0, #0]
  2cafe0:	2301      	movs	r3, #1
  2cafe2:	1c21      	adds	r1, r4, #0
  2cafe4:	4013      	ands	r3, r2
  2cafe6:	60e3      	str	r3, [r4, #12]
  2cafe8:	1c30      	adds	r0, r6, #0
  2cafea:	f7ff fb6d 	bl	2ca6c8 <_ZN11Persistence10WriteBlockERKNS_5BlockE>
  2cafee:	2304      	movs	r3, #4
  2caff0:	6063      	str	r3, [r4, #4]
  2caff2:	f7b9 ffd3 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  2caff6:	f0a3 fa4d 	bl	36e494 <_ZNK12SoundManager12getSfxVolumeEv>
  2caffa:	4941      	ldr	r1, [pc, #260]	(2cb100 <_ZN11Preferences13SampleAndSaveEPKc+0x208>)
  2caffc:	f7b4 e8c6 	blx	27f18c <_stack+0x1ff18c>
  2cb000:	f7b3 ecc8 	blx	27e994 <_stack+0x1fe994>
  2cb004:	1c21      	adds	r1, r4, #0
  2cb006:	60e0      	str	r0, [r4, #12]
  2cb008:	1c30      	adds	r0, r6, #0
  2cb00a:	f7ff fb5d 	bl	2ca6c8 <_ZN11Persistence10WriteBlockERKNS_5BlockE>
  2cb00e:	2305      	movs	r3, #5
  2cb010:	6063      	str	r3, [r4, #4]
  2cb012:	f7b9 ffc3 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  2cb016:	f0a3 fa4f 	bl	36e4b8 <_ZNK12SoundManager12getVfxVolumeEv>
  2cb01a:	4939      	ldr	r1, [pc, #228]	(2cb100 <_ZN11Preferences13SampleAndSaveEPKc+0x208>)
  2cb01c:	f7b4 e8b6 	blx	27f18c <_stack+0x1ff18c>
  2cb020:	f7b3 ecb8 	blx	27e994 <_stack+0x1fe994>
  2cb024:	1c21      	adds	r1, r4, #0
  2cb026:	60e0      	str	r0, [r4, #12]
  2cb028:	1c30      	adds	r0, r6, #0
  2cb02a:	f7ff fb4d 	bl	2ca6c8 <_ZN11Persistence10WriteBlockERKNS_5BlockE>
  2cb02e:	2306      	movs	r3, #6
  2cb030:	6063      	str	r3, [r4, #4]
  2cb032:	f7b9 ffb3 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  2cb036:	f0a3 fa1b 	bl	36e470 <_ZNK12SoundManager14getMusicVolumeEv>
  2cb03a:	4931      	ldr	r1, [pc, #196]	(2cb100 <_ZN11Preferences13SampleAndSaveEPKc+0x208>)
  2cb03c:	f7b4 e8a6 	blx	27f18c <_stack+0x1ff18c>
  2cb040:	f7b3 eca8 	blx	27e994 <_stack+0x1fe994>
  2cb044:	1c21      	adds	r1, r4, #0
  2cb046:	60e0      	str	r0, [r4, #12]
  2cb048:	1c30      	adds	r0, r6, #0
  2cb04a:	f7ff fb3d 	bl	2ca6c8 <_ZN11Persistence10WriteBlockERKNS_5BlockE>
  2cb04e:	ab01      	add	r3, sp, #4
  2cb050:	4698      	mov	r8, r3
  2cb052:	1c18      	adds	r0, r3, #0
  2cb054:	f7ff fb20 	bl	2ca698 <_ZN11Persistence11BlockStringC1Ev>
  2cb058:	2307      	movs	r3, #7
  2cb05a:	4641      	mov	r1, r8
  2cb05c:	604b      	str	r3, [r1, #4]
  2cb05e:	f7b9 ff9d 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  2cb062:	4b28      	ldr	r3, [pc, #160]	(2cb104 <_ZN11Preferences13SampleAndSaveEPKc+0x20c>)
  2cb064:	4a28      	ldr	r2, [pc, #160]	(2cb108 <_ZN11Preferences13SampleAndSaveEPKc+0x210>)
  2cb066:	58eb      	ldr	r3, [r5, r3]
  2cb068:	446a      	add	r2, sp
  2cb06a:	4691      	mov	r9, r2
  2cb06c:	6819      	ldr	r1, [r3, #0]
  2cb06e:	f0a4 faa9 	bl	36f5c4 <_ZNK12SoundManager15getPlaylistNameEiPc>
  2cb072:	2380      	movs	r3, #128
  2cb074:	4641      	mov	r1, r8
  2cb076:	60cb      	str	r3, [r1, #12]
  2cb078:	4924      	ldr	r1, [pc, #144]	(2cb10c <_ZN11Preferences13SampleAndSaveEPKc+0x214>)
  2cb07a:	2302      	movs	r3, #2
  2cb07c:	2258      	movs	r2, #88
  2cb07e:	1869      	adds	r1, r5, r1
  2cb080:	2080      	movs	r0, #128
  2cb082:	f7b6 fa4d 	bl	281520 <_Z11CustomAllocjPKcii>
  2cb086:	4642      	mov	r2, r8
  2cb088:	6110      	str	r0, [r2, #16]
  2cb08a:	4649      	mov	r1, r9
  2cb08c:	f7b3 ecb8 	blx	27ea00 <_stack+0x1fea00>
  2cb090:	4641      	mov	r1, r8
  2cb092:	1c30      	adds	r0, r6, #0
  2cb094:	f7ff fb18 	bl	2ca6c8 <_ZN11Persistence10WriteBlockERKNS_5BlockE>
  2cb098:	4640      	mov	r0, r8
  2cb09a:	f7ff fc1b 	bl	2ca8d4 <_ZN11Persistence11BlockStringD1Ev>
  2cb09e:	2308      	movs	r3, #8
  2cb0a0:	6063      	str	r3, [r4, #4]
  2cb0a2:	f08d fd3b 	bl	358b1c <_ZN5Menus18OptionGameSettings14GetOrientationEv>
  2cb0a6:	1c21      	adds	r1, r4, #0
  2cb0a8:	60e0      	str	r0, [r4, #12]
  2cb0aa:	1c30      	adds	r0, r6, #0
  2cb0ac:	f7ff fb0c 	bl	2ca6c8 <_ZN11Persistence10WriteBlockERKNS_5BlockE>
  2cb0b0:	1c30      	adds	r0, r6, #0
  2cb0b2:	2100      	movs	r1, #0
  2cb0b4:	f7ff fb06 	bl	2ca6c4 <_ZN11Persistence13SetDataStreamEP10DataStream>
  2cb0b8:	1c38      	adds	r0, r7, #0
  2cb0ba:	f09e fd29 	bl	369b10 <_ZN10FileStream5CloseEv>
  2cb0be:	4b14      	ldr	r3, [pc, #80]	(2cb110 <_ZN11Preferences13SampleAndSaveEPKc+0x218>)
  2cb0c0:	2401      	movs	r4, #1
  2cb0c2:	58eb      	ldr	r3, [r5, r3]
  2cb0c4:	3308      	adds	r3, #8
  2cb0c6:	9306      	str	r3, [sp, #24]
  2cb0c8:	4b12      	ldr	r3, [pc, #72]	(2cb114 <_ZN11Preferences13SampleAndSaveEPKc+0x21c>)
  2cb0ca:	58eb      	ldr	r3, [r5, r3]
  2cb0cc:	3308      	adds	r3, #8
  2cb0ce:	930a      	str	r3, [sp, #40]
  2cb0d0:	e72e      	b.n	2caf30 <_ZN11Preferences13SampleAndSaveEPKc+0x38>
  2cb0d2:	4b11      	ldr	r3, [pc, #68]	(2cb118 <_ZN11Preferences13SampleAndSaveEPKc+0x220>)
  2cb0d4:	e76e      	b.n	2cafb4 <_ZN11Preferences13SampleAndSaveEPKc+0xbc>
  2cb0d6:	f7b3 ebbc 	blx	27e850 <_stack+0x1fe850>
  2cb0da:	46c0      	nop			(mov r8, r8)
  2cb0dc:	003a8c7c 	.word	0x003a8c7c
  2cb0e0:	00002ec8 	.word	0x00002ec8
  2cb0e4:	fffff9d0 	.word	0xfffff9d0
  2cb0e8:	0000062c 	.word	0x0000062c
  2cb0ec:	00000818 	.word	0x00000818
  2cb0f0:	000034a4 	.word	0x000034a4
  2cb0f4:	03010630 	.word	0x03010630
  2cb0f8:	00300008 	.word	0x00300008
  2cb0fc:	000179e0 	.word	0x000179e0
  2cb100:	42c80000 	.word	0x42c80000
  2cb104:	00002c00 	.word	0x00002c00
  2cb108:	000005ac 	.word	0x000005ac
  2cb10c:	fff46fac 	.word	0xfff46fac
  2cb110:	00002d38 	.word	0x00002d38
  2cb114:	00002348 	.word	0x00002348
  2cb118:	0000c004 	.word	0x0000c004
