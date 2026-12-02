/* _ZN12SoundManagerD2Ev
 * SoundManager::~SoundManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50848
 * Address: 0x0036fca9  Size: 0x80
 * Instruction mode: Thumb
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:SoundManager
 * Source file candidate: SoundManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50848
 * Status: analysis listing
 */

0036fca8 <_ZN12SoundManagerD2Ev>:
  36fca8:	b570      	push	{r4, r5, r6, lr}
  36fcaa:	4d1c      	ldr	r5, [pc, #112]	(36fd1c <_ZN12SoundManagerD2Ev+0x74>)
  36fcac:	4b1c      	ldr	r3, [pc, #112]	(36fd20 <_ZN12SoundManagerD2Ev+0x78>)
  36fcae:	1c04      	adds	r4, r0, #0
  36fcb0:	447d      	add	r5, pc
  36fcb2:	58eb      	ldr	r3, [r5, r3]
  36fcb4:	3308      	adds	r3, #8
  36fcb6:	6003      	str	r3, [r0, #0]
  36fcb8:	f7ff ff66 	bl	36fb88 <_ZN12SoundManager6unInitEv>
  36fcbc:	69e0      	ldr	r0, [r4, #28]
  36fcbe:	2800      	cmp	r0, #0
  36fcc0:	d001      	beq.n	36fcc6 <_ZN12SoundManagerD2Ev+0x1e>
  36fcc2:	f711 fba9 	bl	281418 <_ZdaPv>
  36fcc6:	2300      	movs	r3, #0
  36fcc8:	1c20      	adds	r0, r4, #0
  36fcca:	61e3      	str	r3, [r4, #28]
  36fccc:	3018      	adds	r0, #24
  36fcce:	f7ff fe33 	bl	36f938 <_Z15SafeDeleteArrayIN3vox10DataHandleEEvRPT_>
  36fcd2:	2394      	movs	r3, #148
  36fcd4:	009b      	lsls	r3, r3, #2
  36fcd6:	18e0      	adds	r0, r4, r3
  36fcd8:	f7ff fe4c 	bl	36f974 <_Z15SafeDeleteArrayIN12SoundManager9SoundInfoEEvRPT_>
  36fcdc:	2392      	movs	r3, #146
  36fcde:	009b      	lsls	r3, r3, #2
  36fce0:	58e0      	ldr	r0, [r4, r3]
  36fce2:	2800      	cmp	r0, #0
  36fce4:	d001      	beq.n	36fcea <_ZN12SoundManagerD2Ev+0x42>
  36fce6:	f711 fb97 	bl	281418 <_ZdaPv>
  36fcea:	2392      	movs	r3, #146
  36fcec:	009b      	lsls	r3, r3, #2
  36fcee:	2200      	movs	r2, #0
  36fcf0:	50e2      	str	r2, [r4, r3]
  36fcf2:	f1d9 fb7d 	bl	5493f0 <_ZN3vox9VoxEngine12GetVoxEngineEv>
  36fcf6:	f1d9 fad3 	bl	5492a0 <_ZN3vox9VoxEngine16DestroyVoxEngineEv>
  36fcfa:	2397      	movs	r3, #151
  36fcfc:	009b      	lsls	r3, r3, #2
  36fcfe:	18e0      	adds	r0, r4, r3
  36fd00:	f7fe fa40 	bl	36e184 <_ZN22RadioStationControllerD1Ev>
  36fd04:	68a0      	ldr	r0, [r4, #8]
  36fd06:	2800      	cmp	r0, #0
  36fd08:	d002      	beq.n	36fd10 <_ZN12SoundManagerD2Ev+0x68>
  36fd0a:	2100      	movs	r1, #0
  36fd0c:	f711 fb54 	bl	2813b8 <_Z10CustomFreePvi>
  36fd10:	4b04      	ldr	r3, [pc, #16]	(36fd24 <_ZN12SoundManagerD2Ev+0x7c>)
  36fd12:	1c20      	adds	r0, r4, #0
  36fd14:	58eb      	ldr	r3, [r5, r3]
  36fd16:	3308      	adds	r3, #8
  36fd18:	6023      	str	r3, [r4, #0]
  36fd1a:	bd70      	pop	{r4, r5, r6, pc}
  36fd1c:	00303ed4 	.word	0x00303ed4
  36fd20:	000035ec 	.word	0x000035ec
  36fd24:	00001d04 	.word	0x00001d04
