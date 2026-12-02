/* _ZN7ASprite9GetAFrameEii
 * ASprite::GetAFrame(int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48182
 * Address: 0x0036392d  Size: 0x72
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:ASprite
 * Source file candidate: ASprite.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48182
 * Status: analysis listing
 */

0036392c <_ZN7ASprite9GetAFrameEii>:
  36392c:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  36392e:	6843      	ldr	r3, [r0, #4]
  363930:	1c06      	adds	r6, r0, #0
  363932:	1c14      	adds	r4, r2, #0
  363934:	6b1d      	ldr	r5, [r3, #48]
  363936:	195b      	adds	r3, r3, r5
  363938:	004d      	lsls	r5, r1, #1
  36393a:	1869      	adds	r1, r5, r1
  36393c:	0089      	lsls	r1, r1, #2
  36393e:	185d      	adds	r5, r3, r1
  363940:	f71e fd62 	bl	282408 <_ZN11Application11GetInstanceEv>
  363944:	786f      	ldrb	r7, [r5, #1]
  363946:	782b      	ldrb	r3, [r5, #0]
  363948:	023f      	lsls	r7, r7, #8
  36394a:	431f      	orrs	r7, r3
  36394c:	043f      	lsls	r7, r7, #16
  36394e:	143f      	asrs	r7, r7, #16
  363950:	2f00      	cmp	r7, #0
  363952:	dd22      	ble.n	36399a <_ZN7ASprite9GetAFrameEii+0x6e>
  363954:	78ea      	ldrb	r2, [r5, #3]
  363956:	78a9      	ldrb	r1, [r5, #2]
  363958:	6873      	ldr	r3, [r6, #4]
  36395a:	0212      	lsls	r2, r2, #8
  36395c:	430a      	orrs	r2, r1
  36395e:	6b5e      	ldr	r6, [r3, #52]
  363960:	0412      	lsls	r2, r2, #16
  363962:	1412      	asrs	r2, r2, #16
  363964:	00d1      	lsls	r1, r2, #3
  363966:	199e      	adds	r6, r3, r6
  363968:	1889      	adds	r1, r1, r2
  36396a:	1871      	adds	r1, r6, r1
  36396c:	78cb      	ldrb	r3, [r1, #3]
  36396e:	7888      	ldrb	r0, [r1, #2]
  363970:	021b      	lsls	r3, r3, #8
  363972:	4303      	orrs	r3, r0
  363974:	2000      	movs	r0, #0
  363976:	429c      	cmp	r4, r3
  363978:	db10      	blt.n	36399c <_ZN7ASprite9GetAFrameEii+0x70>
  36397a:	3201      	adds	r2, #1
  36397c:	00d1      	lsls	r1, r2, #3
  36397e:	188a      	adds	r2, r1, r2
  363980:	e008      	b.n	363994 <_ZN7ASprite9GetAFrameEii+0x68>
  363982:	18b1      	adds	r1, r6, r2
  363984:	788d      	ldrb	r5, [r1, #2]
  363986:	78c9      	ldrb	r1, [r1, #3]
  363988:	3209      	adds	r2, #9
  36398a:	0209      	lsls	r1, r1, #8
  36398c:	4329      	orrs	r1, r5
  36398e:	185b      	adds	r3, r3, r1
  363990:	42a3      	cmp	r3, r4
  363992:	dc03      	bgt.n	36399c <_ZN7ASprite9GetAFrameEii+0x70>
  363994:	3001      	adds	r0, #1
  363996:	42b8      	cmp	r0, r7
  363998:	dbf3      	blt.n	363982 <_ZN7ASprite9GetAFrameEii+0x56>
  36399a:	1e78      	subs	r0, r7, #1
  36399c:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
