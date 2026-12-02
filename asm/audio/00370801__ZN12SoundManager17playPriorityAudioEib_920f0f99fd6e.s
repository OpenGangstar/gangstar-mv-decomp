/* _ZN12SoundManager17playPriorityAudioEib
 * SoundManager::playPriorityAudio(int, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47405
 * Address: 0x00370801  Size: 0x44
 * Instruction mode: Thumb
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:SoundManager
 * Source file candidate: SoundManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47405
 * Status: analysis listing
 */

00370800 <_ZN12SoundManager17playPriorityAudioEib>:
  370800:	b570      	push	{r4, r5, r6, lr}
  370802:	b086      	sub	sp, #24
  370804:	1c15      	adds	r5, r2, #0
  370806:	1c0e      	adds	r6, r1, #0
  370808:	f714 fbc8 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  37080c:	f7fd ff68 	bl	36e6e0 <_ZN12SoundManager13beginCutsceneEv>
  370810:	f714 fbc4 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  370814:	23fe      	movs	r3, #254
  370816:	059b      	lsls	r3, r3, #22
  370818:	4c08      	ldr	r4, [pc, #32]	(37083c <_ZN12SoundManager17playPriorityAudioEib+0x3c>)
  37081a:	9300      	str	r3, [sp, #0]
  37081c:	9303      	str	r3, [sp, #12]
  37081e:	4b08      	ldr	r3, [pc, #32]	(370840 <_ZN12SoundManager17playPriorityAudioEib+0x40>)
  370820:	447c      	add	r4, pc
  370822:	2200      	movs	r2, #0
  370824:	58e3      	ldr	r3, [r4, r3]
  370826:	9201      	str	r2, [sp, #4]
  370828:	2201      	movs	r2, #1
  37082a:	9202      	str	r2, [sp, #8]
  37082c:	9304      	str	r3, [sp, #16]
  37082e:	1c31      	adds	r1, r6, #0
  370830:	1c2b      	adds	r3, r5, #0
  370832:	2200      	movs	r2, #0
  370834:	f7ff fe90 	bl	370558 <_ZN12SoundManager6playExEiPKN6glitch4core8vector3dIfEEbfibfPFvvE>
  370838:	b006      	add	sp, #24
  37083a:	bd70      	pop	{r4, r5, r6, pc}
  37083c:	00303364 	.word	0x00303364
  370840:	00002350 	.word	0x00002350
