/* _ZN6MenuFXD1Ev
 * MenuFX::~MenuFX()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54177
 * Address: 0x003b3909  Size: 0x94
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MenuFX
 * Source file candidate: menufx.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54177
 * Status: analysis listing
 */

003b3908 <_ZN6MenuFXD1Ev>:
  3b3908:	b570      	push	{r4, r5, r6, lr}
  3b390a:	4b22      	ldr	r3, [pc, #136]	(3b3994 <_ZN6MenuFXD1Ev+0x8c>)
  3b390c:	4a22      	ldr	r2, [pc, #136]	(3b3998 <_ZN6MenuFXD1Ev+0x90>)
  3b390e:	1c04      	adds	r4, r0, #0
  3b3910:	447b      	add	r3, pc
  3b3912:	589a      	ldr	r2, [r3, r2]
  3b3914:	1c13      	adds	r3, r2, #0
  3b3916:	3308      	adds	r3, #8
  3b3918:	6003      	str	r3, [r0, #0]
  3b391a:	2380      	movs	r3, #128
  3b391c:	005b      	lsls	r3, r3, #1
  3b391e:	3244      	adds	r2, #68
  3b3920:	50c2      	str	r2, [r0, r3]
  3b3922:	238a      	movs	r3, #138
  3b3924:	005b      	lsls	r3, r3, #1
  3b3926:	18c0      	adds	r0, r0, r3
  3b3928:	238c      	movs	r3, #140
  3b392a:	005b      	lsls	r3, r3, #1
  3b392c:	58e3      	ldr	r3, [r4, r3]
  3b392e:	2b00      	cmp	r3, #0
  3b3930:	dd19      	ble.n	3b3966 <_ZN6MenuFXD1Ev+0x5e>
  3b3932:	238c      	movs	r3, #140
  3b3934:	005b      	lsls	r3, r3, #1
  3b3936:	2200      	movs	r2, #0
  3b3938:	50e2      	str	r2, [r4, r3]
  3b393a:	2100      	movs	r1, #0
  3b393c:	f7fd f95c 	bl	3b0bf8 <_ZN7gameswf5arrayIPN6MenuFX5StateEE7reserveEi>
  3b3940:	2384      	movs	r3, #132
  3b3942:	005b      	lsls	r3, r3, #1
  3b3944:	58e3      	ldr	r3, [r4, r3]
  3b3946:	1d60      	adds	r0, r4, #5
  3b3948:	30ff      	adds	r0, #255
  3b394a:	2b00      	cmp	r3, #0
  3b394c:	dd16      	ble.n	3b397c <_ZN6MenuFXD1Ev+0x74>
  3b394e:	2384      	movs	r3, #132
  3b3950:	005b      	lsls	r3, r3, #1
  3b3952:	2200      	movs	r2, #0
  3b3954:	50e2      	str	r2, [r4, r3]
  3b3956:	2100      	movs	r1, #0
  3b3958:	f7fd f94e 	bl	3b0bf8 <_ZN7gameswf5arrayIPN6MenuFX5StateEE7reserveEi>
  3b395c:	1c20      	adds	r0, r4, #0
  3b395e:	f7ff f961 	bl	3b2c24 <_ZN8RenderFXD2Ev>
  3b3962:	1c20      	adds	r0, r4, #0
  3b3964:	bd70      	pop	{r4, r5, r6, pc}
  3b3966:	2b00      	cmp	r3, #0
  3b3968:	dae3      	bge.n	3b3932 <_ZN6MenuFXD1Ev+0x2a>
  3b396a:	009a      	lsls	r2, r3, #2
  3b396c:	2500      	movs	r5, #0
  3b396e:	6801      	ldr	r1, [r0, #0]
  3b3970:	3301      	adds	r3, #1
  3b3972:	508d      	str	r5, [r1, r2]
  3b3974:	3204      	adds	r2, #4
  3b3976:	2b00      	cmp	r3, #0
  3b3978:	d1f9      	bne.n	3b396e <_ZN6MenuFXD1Ev+0x66>
  3b397a:	e7da      	b.n	3b3932 <_ZN6MenuFXD1Ev+0x2a>
  3b397c:	2b00      	cmp	r3, #0
  3b397e:	dae6      	bge.n	3b394e <_ZN6MenuFXD1Ev+0x46>
  3b3980:	009a      	lsls	r2, r3, #2
  3b3982:	2500      	movs	r5, #0
  3b3984:	6801      	ldr	r1, [r0, #0]
  3b3986:	3301      	adds	r3, #1
  3b3988:	508d      	str	r5, [r1, r2]
  3b398a:	3204      	adds	r2, #4
  3b398c:	2b00      	cmp	r3, #0
  3b398e:	d1f9      	bne.n	3b3984 <_ZN6MenuFXD1Ev+0x7c>
  3b3990:	e7dd      	b.n	3b394e <_ZN6MenuFXD1Ev+0x46>
  3b3992:	46c0      	nop			(mov r8, r8)
  3b3994:	002c0274 	.word	0x002c0274
  3b3998:	00001c50 	.word	0x00001c50
