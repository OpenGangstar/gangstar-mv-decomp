/* _ZN4Moto4stepEv
 * Moto::step()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51918
 * Address: 0x003448e9  Size: 0x8b4
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Moto
 * Source file candidate: Moto.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51918
 * Status: analysis listing
 */

003448e8 <_ZN4Moto4stepEv>:
  3448e8:	b5f0      	push	{r4, r5, r6, r7, lr}
  3448ea:	465f      	mov	r7, fp
  3448ec:	4656      	mov	r6, sl
  3448ee:	464d      	mov	r5, r9
  3448f0:	4644      	mov	r4, r8
  3448f2:	b4f0      	push	{r4, r5, r6, r7}
  3448f4:	b0db      	sub	sp, #364
  3448f6:	1c04      	adds	r4, r0, #0
  3448f8:	f75a ff12 	bl	29f720 <_ZNK11LevelObject9isEnabledEv>
  3448fc:	2800      	cmp	r0, #0
  3448fe:	d100      	bne.n	344902 <_ZN4Moto4stepEv+0x1a>
  344900:	e3bd      	b.n	34507e <_ZN4Moto4stepEv+0x796>
  344902:	23bc      	movs	r3, #188
  344904:	005b      	lsls	r3, r3, #1
  344906:	2200      	movs	r2, #0
  344908:	50e2      	str	r2, [r4, r3]
  34490a:	23a0      	movs	r3, #160
  34490c:	009b      	lsls	r3, r3, #2
  34490e:	58e0      	ldr	r0, [r4, r3]
  344910:	2800      	cmp	r0, #0
  344912:	d00b      	beq.n	34492c <_ZN4Moto4stepEv+0x44>
  344914:	f7c7 fdac 	bl	30c470 <_ZNK9Character15isCurrentPlayerEv>
  344918:	2800      	cmp	r0, #0
  34491a:	d007      	beq.n	34492c <_ZN4Moto4stepEv+0x44>
  34491c:	6822      	ldr	r2, [r4, #0]
  34491e:	23b6      	movs	r3, #182
  344920:	005b      	lsls	r3, r3, #1
  344922:	58d3      	ldr	r3, [r2, r3]
  344924:	1c20      	adds	r0, r4, #0
  344926:	2101      	movs	r1, #1
  344928:	22c0      	movs	r2, #192
  34492a:	4798      	blx	r3
  34492c:	23c0      	movs	r3, #192
  34492e:	005b      	lsls	r3, r3, #1
  344930:	58e2      	ldr	r2, [r4, r3]
  344932:	210f      	movs	r1, #15
  344934:	269a      	movs	r6, #154
  344936:	438a      	bics	r2, r1
  344938:	50e2      	str	r2, [r4, r3]
  34493a:	2294      	movs	r2, #148
  34493c:	0076      	lsls	r6, r6, #1
  34493e:	0053      	lsls	r3, r2, #1
  344940:	4698      	mov	r8, r3
  344942:	59a3      	ldr	r3, [r4, r6]
  344944:	4642      	mov	r2, r8
  344946:	259c      	movs	r5, #156
  344948:	50a3      	str	r3, [r4, r2]
  34494a:	006d      	lsls	r5, r5, #1
  34494c:	2396      	movs	r3, #150
  34494e:	005a      	lsls	r2, r3, #1
  344950:	5963      	ldr	r3, [r4, r5]
  344952:	279e      	movs	r7, #158
  344954:	4692      	mov	sl, r2
  344956:	50a3      	str	r3, [r4, r2]
  344958:	2398      	movs	r3, #152
  34495a:	005a      	lsls	r2, r3, #1
  34495c:	007f      	lsls	r7, r7, #1
  34495e:	4691      	mov	r9, r2
  344960:	59e2      	ldr	r2, [r4, r7]
  344962:	464b      	mov	r3, r9
  344964:	50e2      	str	r2, [r4, r3]
  344966:	2394      	movs	r3, #148
  344968:	009b      	lsls	r3, r3, #2
  34496a:	58e3      	ldr	r3, [r4, r3]
  34496c:	6c18      	ldr	r0, [r3, #64]
  34496e:	6c59      	ldr	r1, [r3, #68]
  344970:	51a0      	str	r0, [r4, r6]
  344972:	5161      	str	r1, [r4, r5]
  344974:	6b98      	ldr	r0, [r3, #56]
  344976:	49fb      	ldr	r1, [pc, #1004]	(344d64 <_ZN4Moto4stepEv+0x47c>)
  344978:	f73a ec08 	blx	27f18c <_stack+0x1ff18c>
  34497c:	49fa      	ldr	r1, [pc, #1000]	(344d68 <_ZN4Moto4stepEv+0x480>)
  34497e:	67a0      	str	r0, [r4, #120]
  344980:	f73a ec04 	blx	27f18c <_stack+0x1ff18c>
  344984:	1c01      	adds	r1, r0, #0
  344986:	1c20      	adds	r0, r4, #0
  344988:	f003 fda4 	bl	3484d4 <_ZN7Vehicle7_setYawEf>
  34498c:	2398      	movs	r3, #152
  34498e:	58e0      	ldr	r0, [r4, r3]
  344990:	f739 ef46 	blx	27e820 <_stack+0x1fe820>
  344994:	49f5      	ldr	r1, [pc, #980]	(344d6c <_ZN4Moto4stepEv+0x484>)
  344996:	4683      	mov	fp, r0
  344998:	f73a ebf8 	blx	27f18c <_stack+0x1ff18c>
  34499c:	49f4      	ldr	r1, [pc, #976]	(344d70 <_ZN4Moto4stepEv+0x488>)
  34499e:	f73a ebf6 	blx	27f18c <_stack+0x1ff18c>
  3449a2:	4642      	mov	r2, r8
  3449a4:	58a1      	ldr	r1, [r4, r2]
  3449a6:	9001      	str	r0, [sp, #4]
  3449a8:	59a0      	ldr	r0, [r4, r6]
  3449aa:	f739 ef7c 	blx	27e8a4 <_stack+0x1fe8a4>
  3449ae:	6be1      	ldr	r1, [r4, #60]
  3449b0:	f73a ebec 	blx	27f18c <_stack+0x1ff18c>
  3449b4:	4653      	mov	r3, sl
  3449b6:	58e1      	ldr	r1, [r4, r3]
  3449b8:	1c06      	adds	r6, r0, #0
  3449ba:	5960      	ldr	r0, [r4, r5]
  3449bc:	f739 ef72 	blx	27e8a4 <_stack+0x1fe8a4>
  3449c0:	6c21      	ldr	r1, [r4, #64]
  3449c2:	f73a ebe4 	blx	27f18c <_stack+0x1ff18c>
  3449c6:	1c01      	adds	r1, r0, #0
  3449c8:	1c30      	adds	r0, r6, #0
  3449ca:	f73a eb08 	blx	27efdc <_stack+0x1fefdc>
  3449ce:	464a      	mov	r2, r9
  3449d0:	58a1      	ldr	r1, [r4, r2]
  3449d2:	1c05      	adds	r5, r0, #0
  3449d4:	59e0      	ldr	r0, [r4, r7]
  3449d6:	f739 ef66 	blx	27e8a4 <_stack+0x1fe8a4>
  3449da:	6c61      	ldr	r1, [r4, #68]
  3449dc:	f73a ebd6 	blx	27f18c <_stack+0x1ff18c>
  3449e0:	1c01      	adds	r1, r0, #0
  3449e2:	1c28      	adds	r0, r5, #0
  3449e4:	f73a eafa 	blx	27efdc <_stack+0x1fefdc>
  3449e8:	1c01      	adds	r1, r0, #0
  3449ea:	4658      	mov	r0, fp
  3449ec:	f73a ebce 	blx	27f18c <_stack+0x1ff18c>
  3449f0:	49e0      	ldr	r1, [pc, #896]	(344d74 <_ZN4Moto4stepEv+0x48c>)
  3449f2:	f73a ebcc 	blx	27f18c <_stack+0x1ff18c>
  3449f6:	23f4      	movs	r3, #244
  3449f8:	1c07      	adds	r7, r0, #0
  3449fa:	469a      	mov	sl, r3
  3449fc:	58e0      	ldr	r0, [r4, r3]
  3449fe:	23f0      	movs	r3, #240
  344a00:	58e1      	ldr	r1, [r4, r3]
  344a02:	f73a eaec 	blx	27efdc <_stack+0x1fefdc>
  344a06:	1c39      	adds	r1, r7, #0
  344a08:	4680      	mov	r8, r0
  344a0a:	9801      	ldr	r0, [sp, #4]
  344a0c:	f73a eae6 	blx	27efdc <_stack+0x1fefdc>
  344a10:	21fc      	movs	r1, #252
  344a12:	2688      	movs	r6, #136
  344a14:	0589      	lsls	r1, r1, #22
  344a16:	59a5      	ldr	r5, [r4, r6]
  344a18:	f73a ebb8 	blx	27f18c <_stack+0x1ff18c>
  344a1c:	49d6      	ldr	r1, [pc, #856]	(344d78 <_ZN4Moto4stepEv+0x490>)
  344a1e:	f73a ebb6 	blx	27f18c <_stack+0x1ff18c>
  344a22:	49d6      	ldr	r1, [pc, #856]	(344d7c <_ZN4Moto4stepEv+0x494>)
  344a24:	f73a eb46 	blx	27f0b4 <_stack+0x1ff0b4>
  344a28:	2380      	movs	r3, #128
  344a2a:	58e9      	ldr	r1, [r5, r3]
  344a2c:	f73a ead6 	blx	27efdc <_stack+0x1fefdc>
  344a30:	1c01      	adds	r1, r0, #0
  344a32:	4640      	mov	r0, r8
  344a34:	f73a ebaa 	blx	27f18c <_stack+0x1ff18c>
  344a38:	4659      	mov	r1, fp
  344a3a:	f73a eb3c 	blx	27f0b4 <_stack+0x1ff0b4>
  344a3e:	49d0      	ldr	r1, [pc, #832]	(344d80 <_ZN4Moto4stepEv+0x498>)
  344a40:	f73a eb38 	blx	27f0b4 <_stack+0x1ff0b4>
  344a44:	1c39      	adds	r1, r7, #0
  344a46:	4681      	mov	r9, r0
  344a48:	9801      	ldr	r0, [sp, #4]
  344a4a:	f739 ef2c 	blx	27e8a4 <_stack+0x1fe8a4>
  344a4e:	21fc      	movs	r1, #252
  344a50:	0589      	lsls	r1, r1, #22
  344a52:	f73a eb9c 	blx	27f18c <_stack+0x1ff18c>
  344a56:	49c8      	ldr	r1, [pc, #800]	(344d78 <_ZN4Moto4stepEv+0x490>)
  344a58:	f73a eb98 	blx	27f18c <_stack+0x1ff18c>
  344a5c:	49c7      	ldr	r1, [pc, #796]	(344d7c <_ZN4Moto4stepEv+0x494>)
  344a5e:	f73a eb2a 	blx	27f0b4 <_stack+0x1ff0b4>
  344a62:	6ba9      	ldr	r1, [r5, #56]
  344a64:	f73a eaba 	blx	27efdc <_stack+0x1fefdc>
  344a68:	4641      	mov	r1, r8
  344a6a:	f73a eb90 	blx	27f18c <_stack+0x1ff18c>
  344a6e:	4659      	mov	r1, fp
  344a70:	f73a eb20 	blx	27f0b4 <_stack+0x1ff0b4>
  344a74:	49c2      	ldr	r1, [pc, #776]	(344d80 <_ZN4Moto4stepEv+0x498>)
  344a76:	f73a eb1e 	blx	27f0b4 <_stack+0x1ff0b4>
  344a7a:	49be      	ldr	r1, [pc, #760]	(344d74 <_ZN4Moto4stepEv+0x48c>)
  344a7c:	f73a eb86 	blx	27f18c <_stack+0x1ff18c>
  344a80:	1c01      	adds	r1, r0, #0
  344a82:	6be8      	ldr	r0, [r5, #60]
  344a84:	f73a eaaa 	blx	27efdc <_stack+0x1fefdc>
  344a88:	49ba      	ldr	r1, [pc, #744]	(344d74 <_ZN4Moto4stepEv+0x48c>)
  344a8a:	63e8      	str	r0, [r5, #60]
  344a8c:	4648      	mov	r0, r9
  344a8e:	f73a eb7e 	blx	27f18c <_stack+0x1ff18c>
  344a92:	59a5      	ldr	r5, [r4, r6]
  344a94:	1c01      	adds	r1, r0, #0
  344a96:	3548      	adds	r5, #72
  344a98:	6be8      	ldr	r0, [r5, #60]
  344a9a:	f73a eaa0 	blx	27efdc <_stack+0x1fefdc>
  344a9e:	63e8      	str	r0, [r5, #60]
  344aa0:	59a6      	ldr	r6, [r4, r6]
  344aa2:	4652      	mov	r2, sl
  344aa4:	58a5      	ldr	r5, [r4, r2]
  344aa6:	2380      	movs	r3, #128
  344aa8:	6bf7      	ldr	r7, [r6, #60]
  344aaa:	061b      	lsls	r3, r3, #24
  344aac:	18ed      	adds	r5, r5, r3
  344aae:	1c28      	adds	r0, r5, #0
  344ab0:	1c39      	adds	r1, r7, #0
  344ab2:	f739 eec2 	blx	27e838 <_stack+0x1fe838>
  344ab6:	2800      	cmp	r0, #0
  344ab8:	d100      	bne.n	344abc <_ZN4Moto4stepEv+0x1d4>
  344aba:	e331      	b.n	345120 <_ZN4Moto4stepEv+0x838>
  344abc:	23f0      	movs	r3, #240
  344abe:	58e7      	ldr	r7, [r4, r3]
  344ac0:	1c28      	adds	r0, r5, #0
  344ac2:	1c39      	adds	r1, r7, #0
  344ac4:	f73a e88c 	blx	27ebe0 <_stack+0x1febe0>
  344ac8:	2800      	cmp	r0, #0
  344aca:	d100      	bne.n	344ace <_ZN4Moto4stepEv+0x1e6>
  344acc:	e326      	b.n	34511c <_ZN4Moto4stepEv+0x834>
  344ace:	63f5      	str	r5, [r6, #60]
  344ad0:	2388      	movs	r3, #136
  344ad2:	58e6      	ldr	r6, [r4, r3]
  344ad4:	23f4      	movs	r3, #244
  344ad6:	58e5      	ldr	r5, [r4, r3]
  344ad8:	3648      	adds	r6, #72
  344ada:	2280      	movs	r2, #128
  344adc:	6bf7      	ldr	r7, [r6, #60]
  344ade:	0612      	lsls	r2, r2, #24
  344ae0:	18ad      	adds	r5, r5, r2
  344ae2:	1c28      	adds	r0, r5, #0
  344ae4:	1c39      	adds	r1, r7, #0
  344ae6:	f739 eea8 	blx	27e838 <_stack+0x1fe838>
  344aea:	2800      	cmp	r0, #0
  344aec:	d100      	bne.n	344af0 <_ZN4Moto4stepEv+0x208>
  344aee:	e30a      	b.n	345106 <_ZN4Moto4stepEv+0x81e>
  344af0:	23f0      	movs	r3, #240
  344af2:	58e7      	ldr	r7, [r4, r3]
  344af4:	1c28      	adds	r0, r5, #0
  344af6:	1c39      	adds	r1, r7, #0
  344af8:	f73a e872 	blx	27ebe0 <_stack+0x1febe0>
  344afc:	2800      	cmp	r0, #0
  344afe:	d100      	bne.n	344b02 <_ZN4Moto4stepEv+0x21a>
  344b00:	e2ff      	b.n	345102 <_ZN4Moto4stepEv+0x81a>
  344b02:	63f5      	str	r5, [r6, #60]
  344b04:	6920      	ldr	r0, [r4, #16]
  344b06:	2588      	movs	r5, #136
  344b08:	5967      	ldr	r7, [r4, r5]
  344b0a:	6803      	ldr	r3, [r0, #0]
  344b0c:	6b9b      	ldr	r3, [r3, #56]
  344b0e:	4798      	blx	r3
  344b10:	5963      	ldr	r3, [r4, r5]
  344b12:	1c06      	adds	r6, r0, #0
  344b14:	6a31      	ldr	r1, [r6, #32]
  344b16:	6bda      	ldr	r2, [r3, #60]
  344b18:	469a      	mov	sl, r3
  344b1a:	1c10      	adds	r0, r2, #0
  344b1c:	4690      	mov	r8, r2
  344b1e:	f73a eb36 	blx	27f18c <_stack+0x1ff18c>
  344b22:	68f9      	ldr	r1, [r7, #12]
  344b24:	f73a ea5a 	blx	27efdc <_stack+0x1fefdc>
  344b28:	6a71      	ldr	r1, [r6, #36]
  344b2a:	4681      	mov	r9, r0
  344b2c:	4640      	mov	r0, r8
  344b2e:	f73a eb2e 	blx	27f18c <_stack+0x1ff18c>
  344b32:	6939      	ldr	r1, [r7, #16]
  344b34:	f73a ea52 	blx	27efdc <_stack+0x1fefdc>
  344b38:	9001      	str	r0, [sp, #4]
  344b3a:	6ab1      	ldr	r1, [r6, #40]
  344b3c:	4640      	mov	r0, r8
  344b3e:	f73a eb26 	blx	27f18c <_stack+0x1ff18c>
  344b42:	6979      	ldr	r1, [r7, #20]
  344b44:	f73a ea4a 	blx	27efdc <_stack+0x1fefdc>
  344b48:	4683      	mov	fp, r0
  344b4a:	6920      	ldr	r0, [r4, #16]
  344b4c:	2348      	movs	r3, #72
  344b4e:	4698      	mov	r8, r3
  344b50:	6803      	ldr	r3, [r0, #0]
  344b52:	44d0      	add	r8, sl
  344b54:	6b9b      	ldr	r3, [r3, #56]
  344b56:	4798      	blx	r3
  344b58:	5962      	ldr	r2, [r4, r5]
  344b5a:	2384      	movs	r3, #132
  344b5c:	1c07      	adds	r7, r0, #0
  344b5e:	58d6      	ldr	r6, [r2, r3]
  344b60:	6a39      	ldr	r1, [r7, #32]
  344b62:	1c30      	adds	r0, r6, #0
  344b64:	f73a eb12 	blx	27f18c <_stack+0x1ff18c>
  344b68:	4642      	mov	r2, r8
  344b6a:	68d1      	ldr	r1, [r2, #12]
  344b6c:	f73a ea36 	blx	27efdc <_stack+0x1fefdc>
  344b70:	1c01      	adds	r1, r0, #0
  344b72:	4648      	mov	r0, r9
  344b74:	f739 ee96 	blx	27e8a4 <_stack+0x1fe8a4>
  344b78:	6a79      	ldr	r1, [r7, #36]
  344b7a:	4682      	mov	sl, r0
  344b7c:	1c30      	adds	r0, r6, #0
  344b7e:	f73a eb06 	blx	27f18c <_stack+0x1ff18c>
  344b82:	4643      	mov	r3, r8
  344b84:	6919      	ldr	r1, [r3, #16]
  344b86:	f73a ea2a 	blx	27efdc <_stack+0x1fefdc>
  344b8a:	1c01      	adds	r1, r0, #0
  344b8c:	9801      	ldr	r0, [sp, #4]
  344b8e:	f739 ee8a 	blx	27e8a4 <_stack+0x1fe8a4>
  344b92:	6ab9      	ldr	r1, [r7, #40]
  344b94:	4681      	mov	r9, r0
  344b96:	1c30      	adds	r0, r6, #0
  344b98:	f73a eaf8 	blx	27f18c <_stack+0x1ff18c>
  344b9c:	4642      	mov	r2, r8
  344b9e:	6951      	ldr	r1, [r2, #20]
  344ba0:	f73a ea1c 	blx	27efdc <_stack+0x1fefdc>
  344ba4:	1c01      	adds	r1, r0, #0
  344ba6:	4658      	mov	r0, fp
  344ba8:	f739 ee7c 	blx	27e8a4 <_stack+0x1fe8a4>
  344bac:	4653      	mov	r3, sl
  344bae:	464a      	mov	r2, r9
  344bb0:	a951      	add	r1, sp, #324
  344bb2:	ae57      	add	r6, sp, #348
  344bb4:	af54      	add	r7, sp, #336
  344bb6:	9357      	str	r3, [sp, #348]
  344bb8:	9354      	str	r3, [sp, #336]
  344bba:	2300      	movs	r3, #0
  344bbc:	607a      	str	r2, [r7, #4]
  344bbe:	6072      	str	r2, [r6, #4]
  344bc0:	60b8      	str	r0, [r7, #8]
  344bc2:	604b      	str	r3, [r1, #4]
  344bc4:	60b0      	str	r0, [r6, #8]
  344bc6:	608b      	str	r3, [r1, #8]
  344bc8:	1c38      	adds	r0, r7, #0
  344bca:	4698      	mov	r8, r3
  344bcc:	9351      	str	r3, [sp, #324]
  344bce:	f7ff faeb 	bl	3441a8 <_ZN6glitch4core8vector3dIfE10rotateXYByEdRKS2_.clone.3>
  344bd2:	1c30      	adds	r0, r6, #0
  344bd4:	f74b f950 	bl	28fe78 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  344bd8:	1c38      	adds	r0, r7, #0
  344bda:	f74b f94d 	bl	28fe78 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  344bde:	5965      	ldr	r5, [r4, r5]
  344be0:	1c2f      	adds	r7, r5, #0
  344be2:	3748      	adds	r7, #72
  344be4:	68f9      	ldr	r1, [r7, #12]
  344be6:	68e8      	ldr	r0, [r5, #12]
  344be8:	f739 ee5c 	blx	27e8a4 <_stack+0x1fe8a4>
  344bec:	6939      	ldr	r1, [r7, #16]
  344bee:	4682      	mov	sl, r0
  344bf0:	6928      	ldr	r0, [r5, #16]
  344bf2:	f739 ee58 	blx	27e8a4 <_stack+0x1fe8a4>
  344bf6:	6979      	ldr	r1, [r7, #20]
  344bf8:	4681      	mov	r9, r0
  344bfa:	6968      	ldr	r0, [r5, #20]
  344bfc:	f739 ee52 	blx	27e8a4 <_stack+0x1fe8a4>
  344c00:	4652      	mov	r2, sl
  344c02:	af4e      	add	r7, sp, #312
  344c04:	464b      	mov	r3, r9
  344c06:	ad4b      	add	r5, sp, #300
  344c08:	a948      	add	r1, sp, #288
  344c0a:	924e      	str	r2, [sp, #312]
  344c0c:	924b      	str	r2, [sp, #300]
  344c0e:	4642      	mov	r2, r8
  344c10:	607b      	str	r3, [r7, #4]
  344c12:	606b      	str	r3, [r5, #4]
  344c14:	60b8      	str	r0, [r7, #8]
  344c16:	604a      	str	r2, [r1, #4]
  344c18:	60a8      	str	r0, [r5, #8]
  344c1a:	608a      	str	r2, [r1, #8]
  344c1c:	1c28      	adds	r0, r5, #0
  344c1e:	9248      	str	r2, [sp, #288]
  344c20:	f7ff fac2 	bl	3441a8 <_ZN6glitch4core8vector3dIfE10rotateXYByEdRKS2_.clone.3>
  344c24:	1c38      	adds	r0, r7, #0
  344c26:	f74b f927 	bl	28fe78 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  344c2a:	1c28      	adds	r0, r5, #0
  344c2c:	f74b f924 	bl	28fe78 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  344c30:	68ab      	ldr	r3, [r5, #8]
  344c32:	68ba      	ldr	r2, [r7, #8]
  344c34:	469b      	mov	fp, r3
  344c36:	238a      	movs	r3, #138
  344c38:	005b      	lsls	r3, r3, #1
  344c3a:	4691      	mov	r9, r2
  344c3c:	446b      	add	r3, sp
  344c3e:	687a      	ldr	r2, [r7, #4]
  344c40:	4698      	mov	r8, r3
  344c42:	2380      	movs	r3, #128
  344c44:	061b      	lsls	r3, r3, #24
  344c46:	18d0      	adds	r0, r2, r3
  344c48:	4659      	mov	r1, fp
  344c4a:	f73a eaa0 	blx	27f18c <_stack+0x1ff18c>
  344c4e:	6869      	ldr	r1, [r5, #4]
  344c50:	4682      	mov	sl, r0
  344c52:	4648      	mov	r0, r9
  344c54:	f73a ea9a 	blx	27f18c <_stack+0x1ff18c>
  344c58:	1c01      	adds	r1, r0, #0
  344c5a:	4650      	mov	r0, sl
  344c5c:	f73a e9be 	blx	27efdc <_stack+0x1fefdc>
  344c60:	2280      	movs	r2, #128
  344c62:	0612      	lsls	r2, r2, #24
  344c64:	9045      	str	r0, [sp, #276]
  344c66:	1c10      	adds	r0, r2, #0
  344c68:	994b      	ldr	r1, [sp, #300]
  344c6a:	4448      	add	r0, r9
  344c6c:	f73a ea8e 	blx	27f18c <_stack+0x1ff18c>
  344c70:	994e      	ldr	r1, [sp, #312]
  344c72:	4682      	mov	sl, r0
  344c74:	4658      	mov	r0, fp
  344c76:	f73a ea8a 	blx	27f18c <_stack+0x1ff18c>
  344c7a:	1c01      	adds	r1, r0, #0
  344c7c:	4650      	mov	r0, sl
  344c7e:	f73a e9ae 	blx	27efdc <_stack+0x1fefdc>
  344c82:	9a4e      	ldr	r2, [sp, #312]
  344c84:	4643      	mov	r3, r8
  344c86:	6058      	str	r0, [r3, #4]
  344c88:	2380      	movs	r3, #128
  344c8a:	061b      	lsls	r3, r3, #24
  344c8c:	18d1      	adds	r1, r2, r3
  344c8e:	6868      	ldr	r0, [r5, #4]
  344c90:	f73a ea7c 	blx	27f18c <_stack+0x1ff18c>
  344c94:	994b      	ldr	r1, [sp, #300]
  344c96:	4682      	mov	sl, r0
  344c98:	6878      	ldr	r0, [r7, #4]
  344c9a:	f73a ea78 	blx	27f18c <_stack+0x1ff18c>
  344c9e:	1c01      	adds	r1, r0, #0
  344ca0:	4650      	mov	r0, sl
  344ca2:	f73a e99c 	blx	27efdc <_stack+0x1fefdc>
  344ca6:	4642      	mov	r2, r8
  344ca8:	6090      	str	r0, [r2, #8]
  344caa:	4640      	mov	r0, r8
  344cac:	f74b f8e4 	bl	28fe78 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  344cb0:	994e      	ldr	r1, [sp, #312]
  344cb2:	9857      	ldr	r0, [sp, #348]
  344cb4:	f73a ea6a 	blx	27f18c <_stack+0x1ff18c>
  344cb8:	6879      	ldr	r1, [r7, #4]
  344cba:	4682      	mov	sl, r0
  344cbc:	6870      	ldr	r0, [r6, #4]
  344cbe:	f73a ea66 	blx	27f18c <_stack+0x1ff18c>
  344cc2:	1c01      	adds	r1, r0, #0
  344cc4:	4650      	mov	r0, sl
  344cc6:	f73a e98a 	blx	27efdc <_stack+0x1fefdc>
  344cca:	68b9      	ldr	r1, [r7, #8]
  344ccc:	4682      	mov	sl, r0
  344cce:	68b0      	ldr	r0, [r6, #8]
  344cd0:	f73a ea5c 	blx	27f18c <_stack+0x1ff18c>
  344cd4:	1c01      	adds	r1, r0, #0
  344cd6:	4650      	mov	r0, sl
  344cd8:	f73a e980 	blx	27efdc <_stack+0x1fefdc>
  344cdc:	4929      	ldr	r1, [pc, #164]	(344d84 <_ZN4Moto4stepEv+0x49c>)
  344cde:	4682      	mov	sl, r0
  344ce0:	f739 ef7e 	blx	27ebe0 <_stack+0x1febe0>
  344ce4:	2800      	cmp	r0, #0
  344ce6:	d100      	bne.n	344cea <_ZN4Moto4stepEv+0x402>
  344ce8:	e200      	b.n	3450ec <_ZN4Moto4stepEv+0x804>
  344cea:	4a27      	ldr	r2, [pc, #156]	(344d88 <_ZN4Moto4stepEv+0x4a0>)
  344cec:	4692      	mov	sl, r2
  344cee:	4653      	mov	r3, sl
  344cf0:	67e3      	str	r3, [r4, #124]
  344cf2:	9945      	ldr	r1, [sp, #276]
  344cf4:	9857      	ldr	r0, [sp, #348]
  344cf6:	f73a ea4a 	blx	27f18c <_stack+0x1ff18c>
  344cfa:	4642      	mov	r2, r8
  344cfc:	6851      	ldr	r1, [r2, #4]
  344cfe:	4681      	mov	r9, r0
  344d00:	6870      	ldr	r0, [r6, #4]
  344d02:	f73a ea44 	blx	27f18c <_stack+0x1ff18c>
  344d06:	1c01      	adds	r1, r0, #0
  344d08:	4648      	mov	r0, r9
  344d0a:	f73a e968 	blx	27efdc <_stack+0x1fefdc>
  344d0e:	4643      	mov	r3, r8
  344d10:	6899      	ldr	r1, [r3, #8]
  344d12:	4681      	mov	r9, r0
  344d14:	68b0      	ldr	r0, [r6, #8]
  344d16:	f73a ea3a 	blx	27f18c <_stack+0x1ff18c>
  344d1a:	1c01      	adds	r1, r0, #0
  344d1c:	4648      	mov	r0, r9
  344d1e:	f73a e95e 	blx	27efdc <_stack+0x1fefdc>
  344d22:	2100      	movs	r1, #0
  344d24:	f739 ef5c 	blx	27ebe0 <_stack+0x1febe0>
  344d28:	2800      	cmp	r0, #0
  344d2a:	d004      	beq.n	344d36 <_ZN4Moto4stepEv+0x44e>
  344d2c:	2280      	movs	r2, #128
  344d2e:	0612      	lsls	r2, r2, #24
  344d30:	1c13      	adds	r3, r2, #0
  344d32:	4453      	add	r3, sl
  344d34:	67e3      	str	r3, [r4, #124]
  344d36:	6823      	ldr	r3, [r4, #0]
  344d38:	2688      	movs	r6, #136
  344d3a:	1c20      	adds	r0, r4, #0
  344d3c:	599b      	ldr	r3, [r3, r6]
  344d3e:	4798      	blx	r3
  344d40:	2800      	cmp	r0, #0
  344d42:	d100      	bne.n	344d46 <_ZN4Moto4stepEv+0x45e>
  344d44:	e1a2      	b.n	34508c <_ZN4Moto4stepEv+0x7a4>
  344d46:	4e11      	ldr	r6, [pc, #68]	(344d8c <_ZN4Moto4stepEv+0x4a4>)
  344d48:	23a4      	movs	r3, #164
  344d4a:	a93f      	add	r1, sp, #252
  344d4c:	59a0      	ldr	r0, [r4, r6]
  344d4e:	6802      	ldr	r2, [r0, #0]
  344d50:	58d3      	ldr	r3, [r2, r3]
  344d52:	2200      	movs	r2, #0
  344d54:	604a      	str	r2, [r1, #4]
  344d56:	608a      	str	r2, [r1, #8]
  344d58:	923f      	str	r2, [sp, #252]
  344d5a:	4692      	mov	sl, r2
  344d5c:	4798      	blx	r3
  344d5e:	59a6      	ldr	r6, [r4, r6]
  344d60:	e016      	b.n	344d90 <_ZN4Moto4stepEv+0x4a8>
  344d62:	46c0      	nop			(mov r8, r8)
  344d64:	c2652ee0 	.word	0xc2652ee0
  344d68:	3c8efa35 	.word	0x3c8efa35
  344d6c:	430c0000 	.word	0x430c0000
  344d70:	411ccccd 	.word	0x411ccccd
  344d74:	42480000 	.word	0x42480000
  344d78:	3b6a0ea1 	.word	0x3b6a0ea1
  344d7c:	c11ccccd 	.word	0xc11ccccd
  344d80:	40400000 	.word	0x40400000
  344d84:	bf800000 	.word	0xbf800000
  344d88:	bf666666 	.word	0xbf666666
  344d8c:	00000424 	.word	0x00000424
  344d90:	239c      	movvc	r3, #156
  344d92:	4651      	mov	r1, sl
  344d94:	6832      	ldr	r2, [r6, #0]
  344d96:	46b1      	mov	r9, r6
  344d98:	ae22      	add	r6, sp, #136
  344d9a:	58d3      	ldr	r3, [r2, r3]
  344d9c:	1c30      	adds	r0, r6, #0
  344d9e:	4652      	mov	r2, sl
  344da0:	469b      	mov	fp, r3
  344da2:	4653      	mov	r3, sl
  344da4:	f75a fdc0 	bl	29f928 <_ZN6glitch4core10quaternion3setEfff>
  344da8:	4648      	mov	r0, r9
  344daa:	1c31      	adds	r1, r6, #0
  344dac:	47d8      	blx	fp
  344dae:	2388      	movs	r3, #136
  344db0:	58e6      	ldr	r6, [r4, r3]
  344db2:	469b      	mov	fp, r3
  344db4:	6832      	ldr	r2, [r6, #0]
  344db6:	6813      	ldr	r3, [r2, #0]
  344db8:	4692      	mov	sl, r2
  344dba:	22a4      	movs	r2, #164
  344dbc:	589b      	ldr	r3, [r3, r2]
  344dbe:	9301      	str	r3, [sp, #4]
  344dc0:	23fc      	movs	r3, #252
  344dc2:	58e0      	ldr	r0, [r4, r3]
  344dc4:	f739 ed2c 	blx	27e820 <_stack+0x1fe820>
  344dc8:	6ab1      	ldr	r1, [r6, #40]
  344dca:	f73a e908 	blx	27efdc <_stack+0x1fefdc>
  344dce:	2100      	movs	r1, #0
  344dd0:	4681      	mov	r9, r0
  344dd2:	69f0      	ldr	r0, [r6, #28]
  344dd4:	f73a e902 	blx	27efdc <_stack+0x1fefdc>
  344dd8:	9002      	str	r0, [sp, #8]
  344dda:	6a31      	ldr	r1, [r6, #32]
  344ddc:	4648      	mov	r0, r9
  344dde:	f73a e8fe 	blx	27efdc <_stack+0x1fefdc>
  344de2:	9003      	str	r0, [sp, #12]
  344de4:	69b0      	ldr	r0, [r6, #24]
  344de6:	aa3c      	add	r2, sp, #240
  344de8:	2100      	movs	r1, #0
  344dea:	4691      	mov	r9, r2
  344dec:	f73a e8f6 	blx	27efdc <_stack+0x1fefdc>
  344df0:	9a02      	ldr	r2, [sp, #8]
  344df2:	464b      	mov	r3, r9
  344df4:	4649      	mov	r1, r9
  344df6:	605a      	str	r2, [r3, #4]
  344df8:	9a03      	ldr	r2, [sp, #12]
  344dfa:	903c      	str	r0, [sp, #240]
  344dfc:	4650      	mov	r0, sl
  344dfe:	609a      	str	r2, [r3, #8]
  344e00:	9b01      	ldr	r3, [sp, #4]
  344e02:	4798      	blx	r3
  344e04:	465a      	mov	r2, fp
  344e06:	58a3      	ldr	r3, [r4, r2]
  344e08:	2248      	movs	r2, #72
  344e0a:	6c9e      	ldr	r6, [r3, #72]
  344e0c:	18d2      	adds	r2, r2, r3
  344e0e:	4692      	mov	sl, r2
  344e10:	6833      	ldr	r3, [r6, #0]
  344e12:	22a4      	movs	r2, #164
  344e14:	589b      	ldr	r3, [r3, r2]
  344e16:	9301      	str	r3, [sp, #4]
  344e18:	23fc      	movs	r3, #252
  344e1a:	58e0      	ldr	r0, [r4, r3]
  344e1c:	f739 ed00 	blx	27e820 <_stack+0x1fe820>
  344e20:	4652      	mov	r2, sl
  344e22:	6a91      	ldr	r1, [r2, #40]
  344e24:	f73a e8da 	blx	27efdc <_stack+0x1fefdc>
  344e28:	4653      	mov	r3, sl
  344e2a:	4681      	mov	r9, r0
  344e2c:	2100      	movs	r1, #0
  344e2e:	69d8      	ldr	r0, [r3, #28]
  344e30:	f73a e8d4 	blx	27efdc <_stack+0x1fefdc>
  344e34:	4652      	mov	r2, sl
  344e36:	9002      	str	r0, [sp, #8]
  344e38:	6a11      	ldr	r1, [r2, #32]
  344e3a:	4648      	mov	r0, r9
  344e3c:	f73a e8ce 	blx	27efdc <_stack+0x1fefdc>
  344e40:	4652      	mov	r2, sl
  344e42:	4683      	mov	fp, r0
  344e44:	ab39      	add	r3, sp, #228
  344e46:	6990      	ldr	r0, [r2, #24]
  344e48:	2100      	movs	r1, #0
  344e4a:	4699      	mov	r9, r3
  344e4c:	f73a e8c6 	blx	27efdc <_stack+0x1fefdc>
  344e50:	9a02      	ldr	r2, [sp, #8]
  344e52:	464b      	mov	r3, r9
  344e54:	4649      	mov	r1, r9
  344e56:	605a      	str	r2, [r3, #4]
  344e58:	465a      	mov	r2, fp
  344e5a:	609a      	str	r2, [r3, #8]
  344e5c:	9039      	str	r0, [sp, #228]
  344e5e:	9b01      	ldr	r3, [sp, #4]
  344e60:	1c30      	adds	r0, r6, #0
  344e62:	4798      	blx	r3
  344e64:	6823      	ldr	r3, [r4, #0]
  344e66:	ae36      	add	r6, sp, #216
  344e68:	1c30      	adds	r0, r6, #0
  344e6a:	6ddb      	ldr	r3, [r3, #92]
  344e6c:	1c21      	adds	r1, r4, #0
  344e6e:	4798      	blx	r3
  344e70:	239b      	movs	r3, #155
  344e72:	009b      	lsls	r3, r3, #2
  344e74:	58e0      	ldr	r0, [r4, r3]
  344e76:	49c2      	ldr	r1, [pc, #776]	(345180 <_ZN4Moto4stepEv+0x898>)
  344e78:	f73a e8b0 	blx	27efdc <_stack+0x1fefdc>
  344e7c:	239c      	movs	r3, #156
  344e7e:	60b0      	str	r0, [r6, #8]
  344e80:	009b      	lsls	r3, r3, #2
  344e82:	58e0      	ldr	r0, [r4, r3]
  344e84:	22a4      	movs	r2, #164
  344e86:	1c31      	adds	r1, r6, #0
  344e88:	6803      	ldr	r3, [r0, #0]
  344e8a:	2600      	movs	r6, #0
  344e8c:	589b      	ldr	r3, [r3, r2]
  344e8e:	4798      	blx	r3
  344e90:	69a3      	ldr	r3, [r4, #24]
  344e92:	1c31      	adds	r1, r6, #0
  344e94:	469a      	mov	sl, r3
  344e96:	6b1b      	ldr	r3, [r3, #48]
  344e98:	6ada      	ldr	r2, [r3, #44]
  344e9a:	6a98      	ldr	r0, [r3, #40]
  344e9c:	9201      	str	r2, [sp, #4]
  344e9e:	6b1b      	ldr	r3, [r3, #48]
  344ea0:	22fe      	movs	r2, #254
  344ea2:	0592      	lsls	r2, r2, #22
  344ea4:	9302      	str	r3, [sp, #8]
  344ea6:	ab1e      	add	r3, sp, #120
  344ea8:	60da      	str	r2, [r3, #12]
  344eaa:	605e      	str	r6, [r3, #4]
  344eac:	609e      	str	r6, [r3, #8]
  344eae:	469b      	mov	fp, r3
  344eb0:	ab1a      	add	r3, sp, #104
  344eb2:	605e      	str	r6, [r3, #4]
  344eb4:	609e      	str	r6, [r3, #8]
  344eb6:	60da      	str	r2, [r3, #12]
  344eb8:	4699      	mov	r9, r3
  344eba:	961e      	str	r6, [sp, #120]
  344ebc:	961a      	str	r6, [sp, #104]
  344ebe:	f73a e966 	blx	27f18c <_stack+0x1ff18c>
  344ec2:	1c31      	adds	r1, r6, #0
  344ec4:	9003      	str	r0, [sp, #12]
  344ec6:	9801      	ldr	r0, [sp, #4]
  344ec8:	f73a e960 	blx	27f18c <_stack+0x1ff18c>
  344ecc:	1c01      	adds	r1, r0, #0
  344ece:	9803      	ldr	r0, [sp, #12]
  344ed0:	f73a e884 	blx	27efdc <_stack+0x1fefdc>
  344ed4:	1c01      	adds	r1, r0, #0
  344ed6:	9802      	ldr	r0, [sp, #8]
  344ed8:	f73a e880 	blx	27efdc <_stack+0x1fefdc>
  344edc:	49a9      	ldr	r1, [pc, #676]	(345184 <_ZN4Moto4stepEv+0x89c>)
  344ede:	f739 ef76 	blx	27edcc <_stack+0x1fedcc>
  344ee2:	2800      	cmp	r0, #0
  344ee4:	d100      	bne.n	344ee8 <_ZN4Moto4stepEv+0x600>
  344ee6:	e126      	b.n	345136 <_ZN4Moto4stepEv+0x84e>
  344ee8:	23fe      	movs	r3, #254
  344eea:	aa33      	add	r2, sp, #204
  344eec:	059b      	lsls	r3, r3, #22
  344eee:	6056      	str	r6, [r2, #4]
  344ef0:	6093      	str	r3, [r2, #8]
  344ef2:	4648      	mov	r0, r9
  344ef4:	49a4      	ldr	r1, [pc, #656]	(345188 <_ZN4Moto4stepEv+0x8a0>)
  344ef6:	9633      	str	r6, [sp, #204]
  344ef8:	f760 f8c4 	bl	2a5084 <_ZN6glitch4core10quaternion13fromAngleAxisEfRKNS0_8vector3dIfEE>
  344efc:	6fa0      	ldr	r0, [r4, #120]
  344efe:	49a3      	ldr	r1, [pc, #652]	(34518c <_ZN4Moto4stepEv+0x8a4>)
  344f00:	f73a e944 	blx	27f18c <_stack+0x1ff18c>
  344f04:	aa2d      	add	r2, sp, #180
  344f06:	2300      	movs	r3, #0
  344f08:	6053      	str	r3, [r2, #4]
  344f0a:	469a      	mov	sl, r3
  344f0c:	932d      	str	r3, [sp, #180]
  344f0e:	23fe      	movs	r3, #254
  344f10:	059b      	lsls	r3, r3, #22
  344f12:	1c01      	adds	r1, r0, #0
  344f14:	6093      	str	r3, [r2, #8]
  344f16:	4658      	mov	r0, fp
  344f18:	f760 f8b4 	bl	2a5084 <_ZN6glitch4core10quaternion13fromAngleAxisEfRKNS0_8vector3dIfEE>
  344f1c:	2388      	movs	r3, #136
  344f1e:	58e6      	ldr	r6, [r4, r3]
  344f20:	2280      	movs	r2, #128
  344f22:	0612      	lsls	r2, r2, #24
  344f24:	6933      	ldr	r3, [r6, #16]
  344f26:	68f0      	ldr	r0, [r6, #12]
  344f28:	1880      	adds	r0, r0, r2
  344f2a:	18d2      	adds	r2, r2, r3
  344f2c:	6a73      	ldr	r3, [r6, #36]
  344f2e:	4693      	mov	fp, r2
  344f30:	2280      	movs	r2, #128
  344f32:	0612      	lsls	r2, r2, #24
  344f34:	189a      	adds	r2, r3, r2
  344f36:	9202      	str	r2, [sp, #8]
  344f38:	3648      	adds	r6, #72
  344f3a:	68f1      	ldr	r1, [r6, #12]
  344f3c:	f73a e84e 	blx	27efdc <_stack+0x1fefdc>
  344f40:	6931      	ldr	r1, [r6, #16]
  344f42:	4681      	mov	r9, r0
  344f44:	4658      	mov	r0, fp
  344f46:	f73a e84a 	blx	27efdc <_stack+0x1fefdc>
  344f4a:	6a71      	ldr	r1, [r6, #36]
  344f4c:	4683      	mov	fp, r0
  344f4e:	9802      	ldr	r0, [sp, #8]
  344f50:	f73a e844 	blx	27efdc <_stack+0x1fefdc>
  344f54:	464b      	mov	r3, r9
  344f56:	465a      	mov	r2, fp
  344f58:	a92a      	add	r1, sp, #168
  344f5a:	934e      	str	r3, [sp, #312]
  344f5c:	934b      	str	r3, [sp, #300]
  344f5e:	4653      	mov	r3, sl
  344f60:	607a      	str	r2, [r7, #4]
  344f62:	606a      	str	r2, [r5, #4]
  344f64:	60b8      	str	r0, [r7, #8]
  344f66:	604b      	str	r3, [r1, #4]
  344f68:	60a8      	str	r0, [r5, #8]
  344f6a:	608b      	str	r3, [r1, #8]
  344f6c:	1c28      	adds	r0, r5, #0
  344f6e:	932a      	str	r3, [sp, #168]
  344f70:	f7ff f91a 	bl	3441a8 <_ZN6glitch4core8vector3dIfE10rotateXYByEdRKS2_.clone.3>
  344f74:	1c38      	adds	r0, r7, #0
  344f76:	f74a ff7f 	bl	28fe78 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  344f7a:	1c28      	adds	r0, r5, #0
  344f7c:	f74a ff7c 	bl	28fe78 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  344f80:	68aa      	ldr	r2, [r5, #8]
  344f82:	68bb      	ldr	r3, [r7, #8]
  344f84:	4693      	mov	fp, r2
  344f86:	687a      	ldr	r2, [r7, #4]
  344f88:	4699      	mov	r9, r3
  344f8a:	2380      	movs	r3, #128
  344f8c:	061b      	lsls	r3, r3, #24
  344f8e:	18d0      	adds	r0, r2, r3
  344f90:	4659      	mov	r1, fp
  344f92:	f73a e8fc 	blx	27f18c <_stack+0x1ff18c>
  344f96:	6869      	ldr	r1, [r5, #4]
  344f98:	1c06      	adds	r6, r0, #0
  344f9a:	4648      	mov	r0, r9
  344f9c:	f73a e8f6 	blx	27f18c <_stack+0x1ff18c>
  344fa0:	1c01      	adds	r1, r0, #0
  344fa2:	1c30      	adds	r0, r6, #0
  344fa4:	f73a e81a 	blx	27efdc <_stack+0x1fefdc>
  344fa8:	2280      	movs	r2, #128
  344faa:	0612      	lsls	r2, r2, #24
  344fac:	9045      	str	r0, [sp, #276]
  344fae:	1c10      	adds	r0, r2, #0
  344fb0:	994b      	ldr	r1, [sp, #300]
  344fb2:	4448      	add	r0, r9
  344fb4:	f73a e8ea 	blx	27f18c <_stack+0x1ff18c>
  344fb8:	994e      	ldr	r1, [sp, #312]
  344fba:	1c06      	adds	r6, r0, #0
  344fbc:	4658      	mov	r0, fp
  344fbe:	f73a e8e6 	blx	27f18c <_stack+0x1ff18c>
  344fc2:	1c01      	adds	r1, r0, #0
  344fc4:	1c30      	adds	r0, r6, #0
  344fc6:	f73a e80a 	blx	27efdc <_stack+0x1fefdc>
  344fca:	9a4e      	ldr	r2, [sp, #312]
  344fcc:	4643      	mov	r3, r8
  344fce:	6058      	str	r0, [r3, #4]
  344fd0:	2380      	movs	r3, #128
  344fd2:	061b      	lsls	r3, r3, #24
  344fd4:	18d1      	adds	r1, r2, r3
  344fd6:	6868      	ldr	r0, [r5, #4]
  344fd8:	f73a e8d8 	blx	27f18c <_stack+0x1ff18c>
  344fdc:	994b      	ldr	r1, [sp, #300]
  344fde:	1c06      	adds	r6, r0, #0
  344fe0:	6878      	ldr	r0, [r7, #4]
  344fe2:	f73a e8d4 	blx	27f18c <_stack+0x1ff18c>
  344fe6:	1c01      	adds	r1, r0, #0
  344fe8:	1c30      	adds	r0, r6, #0
  344fea:	f739 eff8 	blx	27efdc <_stack+0x1fefdc>
  344fee:	4642      	mov	r2, r8
  344ff0:	ae05      	add	r6, sp, #20
  344ff2:	6090      	str	r0, [r2, #8]
  344ff4:	4640      	mov	r0, r8
  344ff6:	f74a ff3f 	bl	28fe78 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  344ffa:	2100      	movs	r1, #0
  344ffc:	2240      	movs	r2, #64
  344ffe:	1c30      	adds	r0, r6, #0
  345000:	f739 ecaa 	blx	27e958 <_stack+0x1fe958>
  345004:	23fe      	movs	r3, #254
  345006:	059b      	lsls	r3, r3, #22
  345008:	63f3      	str	r3, [r6, #60]
  34500a:	2200      	movs	r2, #0
  34500c:	2340      	movs	r3, #64
  34500e:	54f2      	strb	r2, [r6, r3]
  345010:	9b4b      	ldr	r3, [sp, #300]
  345012:	4642      	mov	r2, r8
  345014:	1c31      	adds	r1, r6, #0
  345016:	9305      	str	r3, [sp, #20]
  345018:	686b      	ldr	r3, [r5, #4]
  34501a:	6073      	str	r3, [r6, #4]
  34501c:	68ab      	ldr	r3, [r5, #8]
  34501e:	ad16      	add	r5, sp, #88
  345020:	1c28      	adds	r0, r5, #0
  345022:	60b3      	str	r3, [r6, #8]
  345024:	9b4e      	ldr	r3, [sp, #312]
  345026:	6133      	str	r3, [r6, #16]
  345028:	687b      	ldr	r3, [r7, #4]
  34502a:	6173      	str	r3, [r6, #20]
  34502c:	68bb      	ldr	r3, [r7, #8]
  34502e:	61b3      	str	r3, [r6, #24]
  345030:	9b45      	ldr	r3, [sp, #276]
  345032:	6233      	str	r3, [r6, #32]
  345034:	6853      	ldr	r3, [r2, #4]
  345036:	6273      	str	r3, [r6, #36]
  345038:	6893      	ldr	r3, [r2, #8]
  34503a:	62b3      	str	r3, [r6, #40]
  34503c:	239c      	movs	r3, #156
  34503e:	009b      	lsls	r3, r3, #2
  345040:	58e7      	ldr	r7, [r4, r3]
  345042:	239c      	movs	r3, #156
  345044:	683a      	ldr	r2, [r7, #0]
  345046:	58d3      	ldr	r3, [r2, r3]
  345048:	4698      	mov	r8, r3
  34504a:	f796 fbad 	bl	2db7a8 <_ZN6glitch4core10quaternionaSERKNS0_8CMatrix4IfEE>
  34504e:	1c38      	adds	r0, r7, #0
  345050:	1c29      	adds	r1, r5, #0
  345052:	47c0      	blx	r8
  345054:	2384      	movs	r3, #132
  345056:	58e3      	ldr	r3, [r4, r3]
  345058:	2b00      	cmp	r3, #0
  34505a:	dd0c      	ble.n	345076 <_ZN4Moto4stepEv+0x78e>
  34505c:	2200      	movs	r2, #0
  34505e:	2300      	movs	r3, #0
  345060:	2688      	movs	r6, #136
  345062:	4655      	mov	r5, sl
  345064:	2084      	movs	r0, #132
  345066:	59a1      	ldr	r1, [r4, r6]
  345068:	3301      	adds	r3, #1
  34506a:	1889      	adds	r1, r1, r2
  34506c:	624d      	str	r5, [r1, #36]
  34506e:	5821      	ldr	r1, [r4, r0]
  345070:	3248      	adds	r2, #72
  345072:	4299      	cmp	r1, r3
  345074:	dcf7      	bgt.n	345066 <_ZN4Moto4stepEv+0x77e>
  345076:	23c6      	movs	r3, #198
  345078:	005b      	lsls	r3, r3, #1
  34507a:	2200      	movs	r2, #0
  34507c:	50e2      	str	r2, [r4, r3]
  34507e:	b05b      	add	sp, #364
  345080:	bc3c      	pop	{r2, r3, r4, r5}
  345082:	4690      	mov	r8, r2
  345084:	4699      	mov	r9, r3
  345086:	46a2      	mov	sl, r4
  345088:	46ab      	mov	fp, r5
  34508a:	bdf0      	pop	{r4, r5, r6, r7, pc}
  34508c:	4b40      	ldr	r3, [pc, #256]	(345190 <_ZN4Moto4stepEv+0x8a8>)
  34508e:	58e2      	ldr	r2, [r4, r3]
  345090:	469b      	mov	fp, r3
  345092:	23a4      	movs	r3, #164
  345094:	4692      	mov	sl, r2
  345096:	6812      	ldr	r2, [r2, #0]
  345098:	58d3      	ldr	r3, [r2, r3]
  34509a:	2284      	movs	r2, #132
  34509c:	9301      	str	r3, [sp, #4]
  34509e:	59a3      	ldr	r3, [r4, r6]
  3450a0:	ae26      	add	r6, sp, #152
  3450a2:	5899      	ldr	r1, [r3, r2]
  3450a4:	6bd8      	ldr	r0, [r3, #60]
  3450a6:	f739 ef9a 	blx	27efdc <_stack+0x1fefdc>
  3450aa:	21fc      	movs	r1, #252
  3450ac:	0589      	lsls	r1, r1, #22
  3450ae:	f73a e86e 	blx	27f18c <_stack+0x1ff18c>
  3450b2:	a942      	add	r1, sp, #264
  3450b4:	2300      	movs	r3, #0
  3450b6:	604b      	str	r3, [r1, #4]
  3450b8:	6088      	str	r0, [r1, #8]
  3450ba:	9342      	str	r3, [sp, #264]
  3450bc:	4650      	mov	r0, sl
  3450be:	9a01      	ldr	r2, [sp, #4]
  3450c0:	4699      	mov	r9, r3
  3450c2:	4790      	blx	r2
  3450c4:	465b      	mov	r3, fp
  3450c6:	58e3      	ldr	r3, [r4, r3]
  3450c8:	6fe1      	ldr	r1, [r4, #124]
  3450ca:	1c30      	adds	r0, r6, #0
  3450cc:	681a      	ldr	r2, [r3, #0]
  3450ce:	469a      	mov	sl, r3
  3450d0:	239c      	movs	r3, #156
  3450d2:	58d3      	ldr	r3, [r2, r3]
  3450d4:	2280      	movs	r2, #128
  3450d6:	0612      	lsls	r2, r2, #24
  3450d8:	1889      	adds	r1, r1, r2
  3450da:	469b      	mov	fp, r3
  3450dc:	464a      	mov	r2, r9
  3450de:	464b      	mov	r3, r9
  3450e0:	f75a fc22 	bl	29f928 <_ZN6glitch4core10quaternion3setEfff>
  3450e4:	4650      	mov	r0, sl
  3450e6:	1c31      	adds	r1, r6, #0
  3450e8:	47d8      	blx	fp
  3450ea:	e660      	b.n	344dae <_ZN4Moto4stepEv+0x4c6>
  3450ec:	21fe      	movs	r1, #254
  3450ee:	4650      	mov	r0, sl
  3450f0:	0589      	lsls	r1, r1, #22
  3450f2:	f739 ed76 	blx	27ebe0 <_stack+0x1febe0>
  3450f6:	2800      	cmp	r0, #0
  3450f8:	d12a      	bne.n	345150 <_ZN4Moto4stepEv+0x868>
  3450fa:	2380      	movs	r3, #128
  3450fc:	061b      	lsls	r3, r3, #24
  3450fe:	469a      	mov	sl, r3
  345100:	e5f5      	b.n	344cee <_ZN4Moto4stepEv+0x406>
  345102:	1c3d      	adds	r5, r7, #0
  345104:	e4fd      	b.n	344b02 <_ZN4Moto4stepEv+0x21a>
  345106:	23f0      	movs	r3, #240
  345108:	1c3d      	adds	r5, r7, #0
  34510a:	58e7      	ldr	r7, [r4, r3]
  34510c:	1c28      	adds	r0, r5, #0
  34510e:	1c39      	adds	r1, r7, #0
  345110:	f739 ed66 	blx	27ebe0 <_stack+0x1febe0>
  345114:	2800      	cmp	r0, #0
  345116:	d000      	beq.n	34511a <_ZN4Moto4stepEv+0x832>
  345118:	e4f3      	b.n	344b02 <_ZN4Moto4stepEv+0x21a>
  34511a:	e7f2      	b.n	345102 <_ZN4Moto4stepEv+0x81a>
  34511c:	1c3d      	adds	r5, r7, #0
  34511e:	e4d6      	b.n	344ace <_ZN4Moto4stepEv+0x1e6>
  345120:	23f0      	movs	r3, #240
  345122:	1c3d      	adds	r5, r7, #0
  345124:	58e7      	ldr	r7, [r4, r3]
  345126:	1c28      	adds	r0, r5, #0
  345128:	1c39      	adds	r1, r7, #0
  34512a:	f739 ed5a 	blx	27ebe0 <_stack+0x1febe0>
  34512e:	2800      	cmp	r0, #0
  345130:	d000      	beq.n	345134 <_ZN4Moto4stepEv+0x84c>
  345132:	e4cc      	b.n	344ace <_ZN4Moto4stepEv+0x1e6>
  345134:	e7f2      	b.n	34511c <_ZN4Moto4stepEv+0x834>
  345136:	4652      	mov	r2, sl
  345138:	6b11      	ldr	r1, [r2, #48]
  34513a:	23fe      	movs	r3, #254
  34513c:	aa30      	add	r2, sp, #192
  34513e:	059b      	lsls	r3, r3, #22
  345140:	3128      	adds	r1, #40
  345142:	6056      	str	r6, [r2, #4]
  345144:	6093      	str	r3, [r2, #8]
  345146:	4648      	mov	r0, r9
  345148:	9630      	str	r6, [sp, #192]
  34514a:	f763 fc15 	bl	2a8978 <_ZN6glitch4core10quaternion14rotationFromToERKNS0_8vector3dIfEES5_>
  34514e:	e6d5      	b.n	344efc <_ZN4Moto4stepEv+0x614>
  345150:	4650      	mov	r0, sl
  345152:	f739 ebc0 	blx	27e8d4 <_stack+0x1fe8d4>
  345156:	2280      	movs	r2, #128
  345158:	0612      	lsls	r2, r2, #24
  34515a:	1812      	adds	r2, r2, r0
  34515c:	1c10      	adds	r0, r2, #0
  34515e:	490d      	ldr	r1, [pc, #52]	(345194 <_ZN4Moto4stepEv+0x8ac>)
  345160:	4692      	mov	sl, r2
  345162:	f739 ed3e 	blx	27ebe0 <_stack+0x1febe0>
  345166:	2800      	cmp	r0, #0
  345168:	d000      	beq.n	34516c <_ZN4Moto4stepEv+0x884>
  34516a:	e5be      	b.n	344cea <_ZN4Moto4stepEv+0x402>
  34516c:	4650      	mov	r0, sl
  34516e:	490a      	ldr	r1, [pc, #40]	(345198 <_ZN4Moto4stepEv+0x8b0>)
  345170:	f739 ed36 	blx	27ebe0 <_stack+0x1febe0>
  345174:	2800      	cmp	r0, #0
  345176:	d000      	beq.n	34517a <_ZN4Moto4stepEv+0x892>
  345178:	e5b9      	b.n	344cee <_ZN4Moto4stepEv+0x406>
  34517a:	4b07      	ldr	r3, [pc, #28]	(345198 <_ZN4Moto4stepEv+0x8b0>)
  34517c:	469a      	mov	sl, r3
  34517e:	e5b6      	b.n	344cee <_ZN4Moto4stepEv+0x406>
  345180:	40400000 	.word	0x40400000
  345184:	bf800000 	.word	0xbf800000
  345188:	40490fdb 	.word	0x40490fdb
  34518c:	3c8efa35 	.word	0x3c8efa35
  345190:	00000424 	.word	0x00000424
  345194:	bf666666 	.word	0xbf666666
  345198:	3f666666 	.word	0x3f666666
