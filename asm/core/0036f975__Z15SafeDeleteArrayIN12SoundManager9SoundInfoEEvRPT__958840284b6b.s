/* _Z15SafeDeleteArrayIN12SoundManager9SoundInfoEEvRPT_
 * void SafeDeleteArray<SoundManager::SoundInfo>(SoundManager::SoundInfo*&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65788
 * Address: 0x0036f975  Size: 0x3c
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:SafeDeleteArray; source-marker subsystem differs:audio
 * Source file candidate: SoundManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65788
 * Status: analysis listing
 */

0036f974 <_Z15SafeDeleteArrayIN12SoundManager9SoundInfoEEvRPT_>:
  36f974:	b570      	push	{r4, r5, r6, lr}
  36f976:	6803      	ldr	r3, [r0, #0]
  36f978:	1c06      	adds	r6, r0, #0
  36f97a:	2b00      	cmp	r3, #0
  36f97c:	d015      	beq.n	36f9aa <_Z15SafeDeleteArrayIN12SoundManager9SoundInfoEEvRPT_+0x36>
  36f97e:	1f1a      	subs	r2, r3, #4
  36f980:	6812      	ldr	r2, [r2, #0]
  36f982:	00d0      	lsls	r0, r2, #3
  36f984:	1a80      	subs	r0, r0, r2
  36f986:	00c0      	lsls	r0, r0, #3
  36f988:	1818      	adds	r0, r3, r0
  36f98a:	4283      	cmp	r3, r0
  36f98c:	d00a      	beq.n	36f9a4 <_Z15SafeDeleteArrayIN12SoundManager9SoundInfoEEvRPT_+0x30>
  36f98e:	1c04      	adds	r4, r0, #0
  36f990:	3c38      	subs	r4, #56
  36f992:	1c20      	adds	r0, r4, #0
  36f994:	3010      	adds	r0, #16
  36f996:	f1de fa65 	bl	54de64 <_ZN3vox10DataHandleD1Ev>
  36f99a:	6830      	ldr	r0, [r6, #0]
  36f99c:	1c25      	adds	r5, r4, #0
  36f99e:	3c38      	subs	r4, #56
  36f9a0:	42a8      	cmp	r0, r5
  36f9a2:	d1f6      	bne.n	36f992 <_Z15SafeDeleteArrayIN12SoundManager9SoundInfoEEvRPT_+0x1e>
  36f9a4:	3808      	subs	r0, #8
  36f9a6:	f711 fd37 	bl	281418 <_ZdaPv>
  36f9aa:	2300      	movs	r3, #0
  36f9ac:	6033      	str	r3, [r6, #0]
  36f9ae:	bd70      	pop	{r4, r5, r6, pc}
