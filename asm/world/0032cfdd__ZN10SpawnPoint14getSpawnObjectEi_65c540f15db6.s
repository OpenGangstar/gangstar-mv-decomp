/* _ZN10SpawnPoint14getSpawnObjectEi
 * SpawnPoint::getSpawnObject(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63847
 * Address: 0x0032cfdd  Size: 0x98
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SpawnPoint
 * Source file candidate: SpawnPoint.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63847
 * Status: analysis listing
 */

0032cfdc <_ZN10SpawnPoint14getSpawnObjectEi>:
  32cfdc:	b5f0      	push	{r4, r5, r6, r7, lr}
  32cfde:	4657      	mov	r7, sl
  32cfe0:	464e      	mov	r6, r9
  32cfe2:	4645      	mov	r5, r8
  32cfe4:	b4e0      	push	{r5, r6, r7}
  32cfe6:	4a1f      	ldr	r2, [pc, #124]	(32d064 <_ZN10SpawnPoint14getSpawnObjectEi+0x88>)
  32cfe8:	4b1f      	ldr	r3, [pc, #124]	(32d068 <_ZN10SpawnPoint14getSpawnObjectEi+0x8c>)
  32cfea:	2680      	movs	r6, #128
  32cfec:	4690      	mov	r8, r2
  32cfee:	44f8      	add	r8, pc
  32cff0:	4642      	mov	r2, r8
  32cff2:	58d3      	ldr	r3, [r2, r3]
  32cff4:	1c07      	adds	r7, r0, #0
  32cff6:	2500      	movs	r5, #0
  32cff8:	681b      	ldr	r3, [r3, #0]
  32cffa:	0076      	lsls	r6, r6, #1
  32cffc:	4699      	mov	r9, r3
  32cffe:	4b1b      	ldr	r3, [pc, #108]	(32d06c <_ZN10SpawnPoint14getSpawnObjectEi+0x90>)
  32d000:	469a      	mov	sl, r3
  32d002:	4452      	add	r2, sl
  32d004:	6814      	ldr	r4, [r2, #0]
  32d006:	6820      	ldr	r0, [r4, #0]
  32d008:	2800      	cmp	r0, #0
  32d00a:	d003      	beq.n	32d014 <_ZN10SpawnPoint14getSpawnObjectEi+0x38>
  32d00c:	f774 fe48 	bl	2a1ca0 <_ZN11LevelObject11GetMetatypeEv>
  32d010:	42b8      	cmp	r0, r7
  32d012:	d005      	beq.n	32d020 <_ZN10SpawnPoint14getSpawnObjectEi+0x44>
  32d014:	3501      	adds	r5, #1
  32d016:	3404      	adds	r4, #4
  32d018:	42b5      	cmp	r5, r6
  32d01a:	d1f4      	bne.n	32d006 <_ZN10SpawnPoint14getSpawnObjectEi+0x2a>
  32d01c:	2400      	movs	r4, #0
  32d01e:	e01b      	b.n	32d058 <_ZN10SpawnPoint14getSpawnObjectEi+0x7c>
  32d020:	4642      	mov	r2, r8
  32d022:	4452      	add	r2, sl
  32d024:	6813      	ldr	r3, [r2, #0]
  32d026:	00ad      	lsls	r5, r5, #2
  32d028:	2200      	movs	r2, #0
  32d02a:	58ec      	ldr	r4, [r5, r3]
  32d02c:	50ea      	str	r2, [r5, r3]
  32d02e:	1c20      	adds	r0, r4, #0
  32d030:	f771 faa6 	bl	29e580 <_ZN17GameObjectManager5isCopEP11LevelObject>
  32d034:	2800      	cmp	r0, #0
  32d036:	d005      	beq.n	32d044 <_ZN10SpawnPoint14getSpawnObjectEi+0x68>
  32d038:	4b0d      	ldr	r3, [pc, #52]	(32d070 <_ZN10SpawnPoint14getSpawnObjectEi+0x94>)
  32d03a:	4642      	mov	r2, r8
  32d03c:	58d3      	ldr	r3, [r2, r3]
  32d03e:	781a      	ldrb	r2, [r3, #0]
  32d040:	3201      	adds	r2, #1
  32d042:	701a      	strb	r2, [r3, #0]
  32d044:	2c00      	cmp	r4, #0
  32d046:	d007      	beq.n	32d058 <_ZN10SpawnPoint14getSpawnObjectEi+0x7c>
  32d048:	1c20      	adds	r0, r4, #0
  32d04a:	f772 fa9d 	bl	29f588 <_ZNK11LevelObject15getFrameActionsEv>
  32d04e:	1c21      	adds	r1, r4, #0
  32d050:	1c02      	adds	r2, r0, #0
  32d052:	4648      	mov	r0, r9
  32d054:	f770 fd1c 	bl	29da90 <_ZN17GameObjectManager3AddEP11LevelObjecti>
  32d058:	1c20      	adds	r0, r4, #0
  32d05a:	bc1c      	pop	{r2, r3, r4}
  32d05c:	4690      	mov	r8, r2
  32d05e:	4699      	mov	r9, r3
  32d060:	46a2      	mov	sl, r4
  32d062:	bdf0      	pop	{r4, r5, r6, r7, pc}
  32d064:	00346b96 	.word	0x00346b96
  32d068:	000021ac 	.word	0x000021ac
  32d06c:	00002070 	.word	0x00002070
  32d070:	000030c4 	.word	0x000030c4
