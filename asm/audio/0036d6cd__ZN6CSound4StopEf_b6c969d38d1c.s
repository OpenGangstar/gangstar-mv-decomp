/* _ZN6CSound4StopEf
 * CSound::Stop(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57027
 * Address: 0x0036d6cd  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:CSound
 * Source file candidate: CSound.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57027
 * Status: analysis listing
 */

0036d6cc <_ZN6CSound4StopEf>:
  36d6cc:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  36d6ce:	2303      	movs	r3, #3
  36d6d0:	6643      	str	r3, [r0, #100]
  36d6d2:	1c0e      	adds	r6, r1, #0
  36d6d4:	1c04      	adds	r4, r0, #0
  36d6d6:	f1db fe8b 	bl	5493f0 <_ZN3vox9VoxEngine12GetVoxEngineEv>
  36d6da:	4907      	ldr	r1, [pc, #28]	(36d6f8 <_ZN6CSound4StopEf+0x2c>)
  36d6dc:	1c05      	adds	r5, r0, #0
  36d6de:	1c30      	adds	r0, r6, #0
  36d6e0:	f711 ece8 	blx	27f0b4 <_stack+0x1ff0b4>
  36d6e4:	1c27      	adds	r7, r4, #0
  36d6e6:	3730      	adds	r7, #48
  36d6e8:	1c02      	adds	r2, r0, #0
  36d6ea:	1c39      	adds	r1, r7, #0
  36d6ec:	1c28      	adds	r0, r5, #0
  36d6ee:	f1db fb4f 	bl	548d90 <_ZN3vox9VoxEngine4StopERNS_13EmitterHandleEf>
  36d6f2:	2302      	movs	r3, #2
  36d6f4:	6623      	str	r3, [r4, #96]
  36d6f6:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  36d6f8:	447a0000 	.word	0x447a0000
