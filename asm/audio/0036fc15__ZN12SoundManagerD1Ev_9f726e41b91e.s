/* _ZN12SoundManagerD1Ev
 * SoundManager::~SoundManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56168
 * Address: 0x0036fc15  Size: 0x80
 * Instruction mode: Thumb
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:SoundManager
 * Source file candidate: SoundManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56168
 * Status: analysis listing
 */

0036fc14 <_ZN12SoundManagerD1Ev>:
  36fc14:	b570      	push	{r4, r5, r6, lr}
  36fc16:	4d1c      	ldr	r5, [pc, #112]	(36fc88 <_ZN12SoundManagerD1Ev+0x74>)
  36fc18:	4b1c      	ldr	r3, [pc, #112]	(36fc8c <_ZN12SoundManagerD1Ev+0x78>)
  36fc1a:	1c04      	adds	r4, r0, #0
  36fc1c:	447d      	add	r5, pc
  36fc1e:	58eb      	ldr	r3, [r5, r3]
  36fc20:	3308      	adds	r3, #8
  36fc22:	6003      	str	r3, [r0, #0]
  36fc24:	f7ff ffb0 	bl	36fb88 <_ZN12SoundManager6unInitEv>
  36fc28:	69e0      	ldr	r0, [r4, #28]
  36fc2a:	2800      	cmp	r0, #0
  36fc2c:	d001      	beq.n	36fc32 <_ZN12SoundManagerD1Ev+0x1e>
  36fc2e:	f711 fbf3 	bl	281418 <_ZdaPv>
  36fc32:	2300      	movs	r3, #0
  36fc34:	1c20      	adds	r0, r4, #0
  36fc36:	61e3      	str	r3, [r4, #28]
  36fc38:	3018      	adds	r0, #24
  36fc3a:	f7ff fe7d 	bl	36f938 <_Z15SafeDeleteArrayIN3vox10DataHandleEEvRPT_>
  36fc3e:	2394      	movs	r3, #148
  36fc40:	009b      	lsls	r3, r3, #2
  36fc42:	18e0      	adds	r0, r4, r3
  36fc44:	f7ff fe96 	bl	36f974 <_Z15SafeDeleteArrayIN12SoundManager9SoundInfoEEvRPT_>
  36fc48:	2392      	movs	r3, #146
  36fc4a:	009b      	lsls	r3, r3, #2
  36fc4c:	58e0      	ldr	r0, [r4, r3]
  36fc4e:	2800      	cmp	r0, #0
  36fc50:	d001      	beq.n	36fc56 <_ZN12SoundManagerD1Ev+0x42>
  36fc52:	f711 fbe1 	bl	281418 <_ZdaPv>
  36fc56:	2392      	movs	r3, #146
  36fc58:	009b      	lsls	r3, r3, #2
  36fc5a:	2200      	movs	r2, #0
  36fc5c:	50e2      	str	r2, [r4, r3]
  36fc5e:	f1d9 fbc7 	bl	5493f0 <_ZN3vox9VoxEngine12GetVoxEngineEv>
  36fc62:	f1d9 fb1d 	bl	5492a0 <_ZN3vox9VoxEngine16DestroyVoxEngineEv>
  36fc66:	2397      	movs	r3, #151
  36fc68:	009b      	lsls	r3, r3, #2
  36fc6a:	18e0      	adds	r0, r4, r3
  36fc6c:	f7fe fa8a 	bl	36e184 <_ZN22RadioStationControllerD1Ev>
  36fc70:	68a0      	ldr	r0, [r4, #8]
  36fc72:	2800      	cmp	r0, #0
  36fc74:	d002      	beq.n	36fc7c <_ZN12SoundManagerD1Ev+0x68>
  36fc76:	2100      	movs	r1, #0
  36fc78:	f711 fb9e 	bl	2813b8 <_Z10CustomFreePvi>
  36fc7c:	4b04      	ldr	r3, [pc, #16]	(36fc90 <_ZN12SoundManagerD1Ev+0x7c>)
  36fc7e:	1c20      	adds	r0, r4, #0
  36fc80:	58eb      	ldr	r3, [r5, r3]
  36fc82:	3308      	adds	r3, #8
  36fc84:	6023      	str	r3, [r4, #0]
  36fc86:	bd70      	pop	{r4, r5, r6, pc}
  36fc88:	00303f68 	.word	0x00303f68
  36fc8c:	000035ec 	.word	0x000035ec
  36fc90:	00001d04 	.word	0x00001d04
