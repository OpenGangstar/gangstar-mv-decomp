/* Java_com_gameloft_android_TBFV_GloftGMHP_ML_GLMediaPlayer_nativeInit
 * Java_com_gameloft_android_TBFV_GloftGMHP_ML_GLMediaPlayer_nativeInit
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56997
 * Address: 0x003738d5  Size: 0x414
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: Android/JNI platform entry point
 * Source file candidate: jni_GLMediaPlayer.c
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56997
 * Status: analysis listing
 */

003738d4 <Java_com_gameloft_android_TBFV_GloftGMHP_ML_GLMediaPlayer_nativeInit>:
  3738d4:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  3738d6:	465f      	mov	r7, fp
  3738d8:	4656      	mov	r6, sl
  3738da:	464d      	mov	r5, r9
  3738dc:	4644      	mov	r4, r8
  3738de:	b4f0      	push	{r4, r5, r6, r7}
  3738e0:	4dcf      	ldr	r5, [pc, #828]	(373c20 <Java_com_gameloft_android_TBFV_GloftGMHP_ML_GLMediaPlayer_nativeInit+0x34c>)
  3738e2:	4bd0      	ldr	r3, [pc, #832]	(373c24 <Java_com_gameloft_android_TBFV_GloftGMHP_ML_GLMediaPlayer_nativeInit+0x350>)
  3738e4:	4cd0      	ldr	r4, [pc, #832]	(373c28 <Java_com_gameloft_android_TBFV_GloftGMHP_ML_GLMediaPlayer_nativeInit+0x354>)
  3738e6:	447d      	add	r5, pc
  3738e8:	58ee      	ldr	r6, [r5, r3]
  3738ea:	192c      	adds	r4, r5, r4
  3738ec:	27e2      	movs	r7, #226
  3738ee:	6830      	ldr	r0, [r6, #0]
  3738f0:	007f      	lsls	r7, r7, #1
  3738f2:	6803      	ldr	r3, [r0, #0]
  3738f4:	6d5b      	ldr	r3, [r3, #84]
  3738f6:	4798      	blx	r3
  3738f8:	6020      	str	r0, [r4, #0]
  3738fa:	1c01      	adds	r1, r0, #0
  3738fc:	6830      	ldr	r0, [r6, #0]
  3738fe:	4acb      	ldr	r2, [pc, #812]	(373c2c <Java_com_gameloft_android_TBFV_GloftGMHP_ML_GLMediaPlayer_nativeInit+0x358>)
  373900:	6803      	ldr	r3, [r0, #0]
  373902:	18aa      	adds	r2, r5, r2
  373904:	469c      	mov	ip, r3
  373906:	4bca      	ldr	r3, [pc, #808]	(373c30 <Java_com_gameloft_android_TBFV_GloftGMHP_ML_GLMediaPlayer_nativeInit+0x35c>)
  373908:	195b      	adds	r3, r3, r5
  37390a:	4698      	mov	r8, r3
  37390c:	4663      	mov	r3, ip
  37390e:	59db      	ldr	r3, [r3, r7]
  373910:	469c      	mov	ip, r3
  373912:	4643      	mov	r3, r8
  373914:	47e0      	blx	ip
  373916:	6060      	str	r0, [r4, #4]
  373918:	6830      	ldr	r0, [r6, #0]
  37391a:	4bc6      	ldr	r3, [pc, #792]	(373c34 <Java_com_gameloft_android_TBFV_GloftGMHP_ML_GLMediaPlayer_nativeInit+0x360>)
  37391c:	4ac6      	ldr	r2, [pc, #792]	(373c38 <Java_com_gameloft_android_TBFV_GloftGMHP_ML_GLMediaPlayer_nativeInit+0x364>)
  37391e:	6801      	ldr	r1, [r0, #0]
  373920:	469b      	mov	fp, r3
  373922:	44ab      	add	fp, r5
  373924:	468c      	mov	ip, r1
  373926:	4663      	mov	r3, ip
  373928:	59db      	ldr	r3, [r3, r7]
  37392a:	6821      	ldr	r1, [r4, #0]
  37392c:	18aa      	adds	r2, r5, r2
  37392e:	469c      	mov	ip, r3
  373930:	465b      	mov	r3, fp
  373932:	47e0      	blx	ip
  373934:	60a0      	str	r0, [r4, #8]
  373936:	6830      	ldr	r0, [r6, #0]
  373938:	4bc0      	ldr	r3, [pc, #768]	(373c3c <Java_com_gameloft_android_TBFV_GloftGMHP_ML_GLMediaPlayer_nativeInit+0x368>)
  37393a:	4ac1      	ldr	r2, [pc, #772]	(373c40 <Java_com_gameloft_android_TBFV_GloftGMHP_ML_GLMediaPlayer_nativeInit+0x36c>)
  37393c:	6801      	ldr	r1, [r0, #0]
  37393e:	4698      	mov	r8, r3
  373940:	44a8      	add	r8, r5
  373942:	468c      	mov	ip, r1
  373944:	4663      	mov	r3, ip
  373946:	59db      	ldr	r3, [r3, r7]
  373948:	6821      	ldr	r1, [r4, #0]
  37394a:	18aa      	adds	r2, r5, r2
  37394c:	469c      	mov	ip, r3
  37394e:	4643      	mov	r3, r8
  373950:	47e0      	blx	ip
  373952:	60e0      	str	r0, [r4, #12]
  373954:	6830      	ldr	r0, [r6, #0]
  373956:	4bbb      	ldr	r3, [pc, #748]	(373c44 <Java_com_gameloft_android_TBFV_GloftGMHP_ML_GLMediaPlayer_nativeInit+0x370>)
  373958:	4abb      	ldr	r2, [pc, #748]	(373c48 <Java_com_gameloft_android_TBFV_GloftGMHP_ML_GLMediaPlayer_nativeInit+0x374>)
  37395a:	6801      	ldr	r1, [r0, #0]
  37395c:	469a      	mov	sl, r3
  37395e:	44aa      	add	sl, r5
  373960:	468c      	mov	ip, r1
  373962:	4663      	mov	r3, ip
  373964:	59db      	ldr	r3, [r3, r7]
  373966:	6821      	ldr	r1, [r4, #0]
  373968:	18aa      	adds	r2, r5, r2
  37396a:	469c      	mov	ip, r3
  37396c:	4653      	mov	r3, sl
  37396e:	47e0      	blx	ip
  373970:	6120      	str	r0, [r4, #16]
  373972:	6830      	ldr	r0, [r6, #0]
  373974:	4ab5      	ldr	r2, [pc, #724]	(373c4c <Java_com_gameloft_android_TBFV_GloftGMHP_ML_GLMediaPlayer_nativeInit+0x378>)
  373976:	6821      	ldr	r1, [r4, #0]
  373978:	6803      	ldr	r3, [r0, #0]
  37397a:	18aa      	adds	r2, r5, r2
  37397c:	59db      	ldr	r3, [r3, r7]
  37397e:	469c      	mov	ip, r3
  373980:	4643      	mov	r3, r8
  373982:	47e0      	blx	ip
  373984:	6160      	str	r0, [r4, #20]
  373986:	6830      	ldr	r0, [r6, #0]
  373988:	4ab1      	ldr	r2, [pc, #708]	(373c50 <Java_com_gameloft_android_TBFV_GloftGMHP_ML_GLMediaPlayer_nativeInit+0x37c>)
  37398a:	6821      	ldr	r1, [r4, #0]
  37398c:	6803      	ldr	r3, [r0, #0]
  37398e:	18aa      	adds	r2, r5, r2
  373990:	59db      	ldr	r3, [r3, r7]
  373992:	469c      	mov	ip, r3
  373994:	4653      	mov	r3, sl
  373996:	47e0      	blx	ip
  373998:	61a0      	str	r0, [r4, #24]
  37399a:	6830      	ldr	r0, [r6, #0]
  37399c:	6823      	ldr	r3, [r4, #0]
  37399e:	4aad      	ldr	r2, [pc, #692]	(373c54 <Java_com_gameloft_android_TBFV_GloftGMHP_ML_GLMediaPlayer_nativeInit+0x380>)
  3739a0:	6801      	ldr	r1, [r0, #0]
  3739a2:	4699      	mov	r9, r3
  3739a4:	4bac      	ldr	r3, [pc, #688]	(373c58 <Java_com_gameloft_android_TBFV_GloftGMHP_ML_GLMediaPlayer_nativeInit+0x384>)
  3739a6:	59c9      	ldr	r1, [r1, r7]
  3739a8:	18aa      	adds	r2, r5, r2
  3739aa:	18eb      	adds	r3, r5, r3
  3739ac:	468c      	mov	ip, r1
  3739ae:	4649      	mov	r1, r9
  3739b0:	47e0      	blx	ip
  3739b2:	61e0      	str	r0, [r4, #28]
  3739b4:	6830      	ldr	r0, [r6, #0]
  3739b6:	6821      	ldr	r1, [r4, #0]
  3739b8:	4aa8      	ldr	r2, [pc, #672]	(373c5c <Java_com_gameloft_android_TBFV_GloftGMHP_ML_GLMediaPlayer_nativeInit+0x388>)
  3739ba:	6803      	ldr	r3, [r0, #0]
  3739bc:	4689      	mov	r9, r1
  3739be:	18aa      	adds	r2, r5, r2
  3739c0:	469c      	mov	ip, r3
  3739c2:	4661      	mov	r1, ip
  3739c4:	59c9      	ldr	r1, [r1, r7]
  3739c6:	4ba6      	ldr	r3, [pc, #664]	(373c60 <Java_com_gameloft_android_TBFV_GloftGMHP_ML_GLMediaPlayer_nativeInit+0x38c>)
  3739c8:	468c      	mov	ip, r1
  3739ca:	18eb      	adds	r3, r5, r3
  3739cc:	4649      	mov	r1, r9
  3739ce:	47e0      	blx	ip
  3739d0:	6220      	str	r0, [r4, #32]
  3739d2:	6830      	ldr	r0, [r6, #0]
  3739d4:	4aa3      	ldr	r2, [pc, #652]	(373c64 <Java_com_gameloft_android_TBFV_GloftGMHP_ML_GLMediaPlayer_nativeInit+0x390>)
  3739d6:	6821      	ldr	r1, [r4, #0]
  3739d8:	6803      	ldr	r3, [r0, #0]
  3739da:	18aa      	adds	r2, r5, r2
  3739dc:	469c      	mov	ip, r3
  3739de:	4ba2      	ldr	r3, [pc, #648]	(373c68 <Java_com_gameloft_android_TBFV_GloftGMHP_ML_GLMediaPlayer_nativeInit+0x394>)
  3739e0:	4699      	mov	r9, r3
  3739e2:	4663      	mov	r3, ip
  3739e4:	59db      	ldr	r3, [r3, r7]
  3739e6:	44a9      	add	r9, r5
  3739e8:	469c      	mov	ip, r3
  3739ea:	464b      	mov	r3, r9
  3739ec:	47e0      	blx	ip
  3739ee:	6260      	str	r0, [r4, #36]
  3739f0:	6830      	ldr	r0, [r6, #0]
  3739f2:	4a9e      	ldr	r2, [pc, #632]	(373c6c <Java_com_gameloft_android_TBFV_GloftGMHP_ML_GLMediaPlayer_nativeInit+0x398>)
  3739f4:	6821      	ldr	r1, [r4, #0]
  3739f6:	6803      	ldr	r3, [r0, #0]
  3739f8:	18aa      	adds	r2, r5, r2
  3739fa:	59db      	ldr	r3, [r3, r7]
  3739fc:	469c      	mov	ip, r3
  3739fe:	4643      	mov	r3, r8
  373a00:	47e0      	blx	ip
  373a02:	62a0      	str	r0, [r4, #40]
  373a04:	6830      	ldr	r0, [r6, #0]
  373a06:	4a9a      	ldr	r2, [pc, #616]	(373c70 <Java_com_gameloft_android_TBFV_GloftGMHP_ML_GLMediaPlayer_nativeInit+0x39c>)
  373a08:	6821      	ldr	r1, [r4, #0]
  373a0a:	6803      	ldr	r3, [r0, #0]
  373a0c:	18aa      	adds	r2, r5, r2
  373a0e:	59db      	ldr	r3, [r3, r7]
  373a10:	469c      	mov	ip, r3
  373a12:	4653      	mov	r3, sl
  373a14:	47e0      	blx	ip
  373a16:	62e0      	str	r0, [r4, #44]
  373a18:	6830      	ldr	r0, [r6, #0]
  373a1a:	4a96      	ldr	r2, [pc, #600]	(373c74 <Java_com_gameloft_android_TBFV_GloftGMHP_ML_GLMediaPlayer_nativeInit+0x3a0>)
  373a1c:	6821      	ldr	r1, [r4, #0]
  373a1e:	6803      	ldr	r3, [r0, #0]
  373a20:	18aa      	adds	r2, r5, r2
  373a22:	59db      	ldr	r3, [r3, r7]
  373a24:	469c      	mov	ip, r3
  373a26:	4643      	mov	r3, r8
  373a28:	47e0      	blx	ip
  373a2a:	6320      	str	r0, [r4, #48]
  373a2c:	6830      	ldr	r0, [r6, #0]
  373a2e:	4a92      	ldr	r2, [pc, #584]	(373c78 <Java_com_gameloft_android_TBFV_GloftGMHP_ML_GLMediaPlayer_nativeInit+0x3a4>)
  373a30:	6821      	ldr	r1, [r4, #0]
  373a32:	6803      	ldr	r3, [r0, #0]
  373a34:	18aa      	adds	r2, r5, r2
  373a36:	59db      	ldr	r3, [r3, r7]
  373a38:	469c      	mov	ip, r3
  373a3a:	4653      	mov	r3, sl
  373a3c:	47e0      	blx	ip
  373a3e:	6360      	str	r0, [r4, #52]
  373a40:	6830      	ldr	r0, [r6, #0]
  373a42:	4a8e      	ldr	r2, [pc, #568]	(373c7c <Java_com_gameloft_android_TBFV_GloftGMHP_ML_GLMediaPlayer_nativeInit+0x3a8>)
  373a44:	6821      	ldr	r1, [r4, #0]
  373a46:	6803      	ldr	r3, [r0, #0]
  373a48:	18aa      	adds	r2, r5, r2
  373a4a:	59db      	ldr	r3, [r3, r7]
  373a4c:	469c      	mov	ip, r3
  373a4e:	4643      	mov	r3, r8
  373a50:	47e0      	blx	ip
  373a52:	63a0      	str	r0, [r4, #56]
  373a54:	6830      	ldr	r0, [r6, #0]
  373a56:	4a8a      	ldr	r2, [pc, #552]	(373c80 <Java_com_gameloft_android_TBFV_GloftGMHP_ML_GLMediaPlayer_nativeInit+0x3ac>)
  373a58:	6821      	ldr	r1, [r4, #0]
  373a5a:	6803      	ldr	r3, [r0, #0]
  373a5c:	18aa      	adds	r2, r5, r2
  373a5e:	59db      	ldr	r3, [r3, r7]
  373a60:	469c      	mov	ip, r3
  373a62:	4653      	mov	r3, sl
  373a64:	47e0      	blx	ip
  373a66:	63e0      	str	r0, [r4, #60]
  373a68:	6830      	ldr	r0, [r6, #0]
  373a6a:	4b86      	ldr	r3, [pc, #536]	(373c84 <Java_com_gameloft_android_TBFV_GloftGMHP_ML_GLMediaPlayer_nativeInit+0x3b0>)
  373a6c:	4a86      	ldr	r2, [pc, #536]	(373c88 <Java_com_gameloft_android_TBFV_GloftGMHP_ML_GLMediaPlayer_nativeInit+0x3b4>)
  373a6e:	6801      	ldr	r1, [r0, #0]
  373a70:	4698      	mov	r8, r3
  373a72:	44a8      	add	r8, r5
  373a74:	468c      	mov	ip, r1
  373a76:	4663      	mov	r3, ip
  373a78:	59db      	ldr	r3, [r3, r7]
  373a7a:	6821      	ldr	r1, [r4, #0]
  373a7c:	18aa      	adds	r2, r5, r2
  373a7e:	469c      	mov	ip, r3
  373a80:	4643      	mov	r3, r8
  373a82:	47e0      	blx	ip
  373a84:	6420      	str	r0, [r4, #64]
  373a86:	6830      	ldr	r0, [r6, #0]
  373a88:	4a80      	ldr	r2, [pc, #512]	(373c8c <Java_com_gameloft_android_TBFV_GloftGMHP_ML_GLMediaPlayer_nativeInit+0x3b8>)
  373a8a:	4b81      	ldr	r3, [pc, #516]	(373c90 <Java_com_gameloft_android_TBFV_GloftGMHP_ML_GLMediaPlayer_nativeInit+0x3bc>)
  373a8c:	6801      	ldr	r1, [r0, #0]
  373a8e:	18aa      	adds	r2, r5, r2
  373a90:	18eb      	adds	r3, r5, r3
  373a92:	59c9      	ldr	r1, [r1, r7]
  373a94:	468c      	mov	ip, r1
  373a96:	6821      	ldr	r1, [r4, #0]
  373a98:	47e0      	blx	ip
  373a9a:	6460      	str	r0, [r4, #68]
  373a9c:	6830      	ldr	r0, [r6, #0]
  373a9e:	4a7d      	ldr	r2, [pc, #500]	(373c94 <Java_com_gameloft_android_TBFV_GloftGMHP_ML_GLMediaPlayer_nativeInit+0x3c0>)
  373aa0:	6821      	ldr	r1, [r4, #0]
  373aa2:	6803      	ldr	r3, [r0, #0]
  373aa4:	18aa      	adds	r2, r5, r2
  373aa6:	59db      	ldr	r3, [r3, r7]
  373aa8:	469c      	mov	ip, r3
  373aaa:	4653      	mov	r3, sl
  373aac:	47e0      	blx	ip
  373aae:	64a0      	str	r0, [r4, #72]
  373ab0:	6830      	ldr	r0, [r6, #0]
  373ab2:	4a79      	ldr	r2, [pc, #484]	(373c98 <Java_com_gameloft_android_TBFV_GloftGMHP_ML_GLMediaPlayer_nativeInit+0x3c4>)
  373ab4:	6821      	ldr	r1, [r4, #0]
  373ab6:	6803      	ldr	r3, [r0, #0]
  373ab8:	18aa      	adds	r2, r5, r2
  373aba:	59db      	ldr	r3, [r3, r7]
  373abc:	469c      	mov	ip, r3
  373abe:	4643      	mov	r3, r8
  373ac0:	47e0      	blx	ip
  373ac2:	64e0      	str	r0, [r4, #76]
  373ac4:	6830      	ldr	r0, [r6, #0]
  373ac6:	4a75      	ldr	r2, [pc, #468]	(373c9c <Java_com_gameloft_android_TBFV_GloftGMHP_ML_GLMediaPlayer_nativeInit+0x3c8>)
  373ac8:	6821      	ldr	r1, [r4, #0]
  373aca:	6803      	ldr	r3, [r0, #0]
  373acc:	18aa      	adds	r2, r5, r2
  373ace:	469c      	mov	ip, r3
  373ad0:	4b73      	ldr	r3, [pc, #460]	(373ca0 <Java_com_gameloft_android_TBFV_GloftGMHP_ML_GLMediaPlayer_nativeInit+0x3cc>)
  373ad2:	4698      	mov	r8, r3
  373ad4:	4663      	mov	r3, ip
  373ad6:	59db      	ldr	r3, [r3, r7]
  373ad8:	44a8      	add	r8, r5
  373ada:	469c      	mov	ip, r3
  373adc:	4643      	mov	r3, r8
  373ade:	47e0      	blx	ip
  373ae0:	6520      	str	r0, [r4, #80]
  373ae2:	6830      	ldr	r0, [r6, #0]
  373ae4:	4a6f      	ldr	r2, [pc, #444]	(373ca4 <Java_com_gameloft_android_TBFV_GloftGMHP_ML_GLMediaPlayer_nativeInit+0x3d0>)
  373ae6:	6821      	ldr	r1, [r4, #0]
  373ae8:	6803      	ldr	r3, [r0, #0]
  373aea:	18aa      	adds	r2, r5, r2
  373aec:	59db      	ldr	r3, [r3, r7]
  373aee:	469c      	mov	ip, r3
  373af0:	4643      	mov	r3, r8
  373af2:	47e0      	blx	ip
  373af4:	6560      	str	r0, [r4, #84]
  373af6:	6830      	ldr	r0, [r6, #0]
  373af8:	4a6b      	ldr	r2, [pc, #428]	(373ca8 <Java_com_gameloft_android_TBFV_GloftGMHP_ML_GLMediaPlayer_nativeInit+0x3d4>)
  373afa:	6821      	ldr	r1, [r4, #0]
  373afc:	6803      	ldr	r3, [r0, #0]
  373afe:	18aa      	adds	r2, r5, r2
  373b00:	59db      	ldr	r3, [r3, r7]
  373b02:	469c      	mov	ip, r3
  373b04:	4643      	mov	r3, r8
  373b06:	47e0      	blx	ip
  373b08:	65a0      	str	r0, [r4, #88]
  373b0a:	6830      	ldr	r0, [r6, #0]
  373b0c:	4a67      	ldr	r2, [pc, #412]	(373cac <Java_com_gameloft_android_TBFV_GloftGMHP_ML_GLMediaPlayer_nativeInit+0x3d8>)
  373b0e:	6821      	ldr	r1, [r4, #0]
  373b10:	6803      	ldr	r3, [r0, #0]
  373b12:	18aa      	adds	r2, r5, r2
  373b14:	59db      	ldr	r3, [r3, r7]
  373b16:	469c      	mov	ip, r3
  373b18:	4653      	mov	r3, sl
  373b1a:	47e0      	blx	ip
  373b1c:	65e0      	str	r0, [r4, #92]
  373b1e:	6830      	ldr	r0, [r6, #0]
  373b20:	4a63      	ldr	r2, [pc, #396]	(373cb0 <Java_com_gameloft_android_TBFV_GloftGMHP_ML_GLMediaPlayer_nativeInit+0x3dc>)
  373b22:	6821      	ldr	r1, [r4, #0]
  373b24:	6803      	ldr	r3, [r0, #0]
  373b26:	18aa      	adds	r2, r5, r2
  373b28:	59db      	ldr	r3, [r3, r7]
  373b2a:	469c      	mov	ip, r3
  373b2c:	4653      	mov	r3, sl
  373b2e:	47e0      	blx	ip
  373b30:	6620      	str	r0, [r4, #96]
  373b32:	6830      	ldr	r0, [r6, #0]
  373b34:	4a5f      	ldr	r2, [pc, #380]	(373cb4 <Java_com_gameloft_android_TBFV_GloftGMHP_ML_GLMediaPlayer_nativeInit+0x3e0>)
  373b36:	6821      	ldr	r1, [r4, #0]
  373b38:	6803      	ldr	r3, [r0, #0]
  373b3a:	18aa      	adds	r2, r5, r2
  373b3c:	59db      	ldr	r3, [r3, r7]
  373b3e:	469c      	mov	ip, r3
  373b40:	4643      	mov	r3, r8
  373b42:	47e0      	blx	ip
  373b44:	6660      	str	r0, [r4, #100]
  373b46:	6830      	ldr	r0, [r6, #0]
  373b48:	4a5b      	ldr	r2, [pc, #364]	(373cb8 <Java_com_gameloft_android_TBFV_GloftGMHP_ML_GLMediaPlayer_nativeInit+0x3e4>)
  373b4a:	6821      	ldr	r1, [r4, #0]
  373b4c:	6803      	ldr	r3, [r0, #0]
  373b4e:	18aa      	adds	r2, r5, r2
  373b50:	59db      	ldr	r3, [r3, r7]
  373b52:	469c      	mov	ip, r3
  373b54:	4643      	mov	r3, r8
  373b56:	47e0      	blx	ip
  373b58:	66a0      	str	r0, [r4, #104]
  373b5a:	6830      	ldr	r0, [r6, #0]
  373b5c:	6823      	ldr	r3, [r4, #0]
  373b5e:	4a57      	ldr	r2, [pc, #348]	(373cbc <Java_com_gameloft_android_TBFV_GloftGMHP_ML_GLMediaPlayer_nativeInit+0x3e8>)
  373b60:	6801      	ldr	r1, [r0, #0]
  373b62:	4698      	mov	r8, r3
  373b64:	4b56      	ldr	r3, [pc, #344]	(373cc0 <Java_com_gameloft_android_TBFV_GloftGMHP_ML_GLMediaPlayer_nativeInit+0x3ec>)
  373b66:	59c9      	ldr	r1, [r1, r7]
  373b68:	18aa      	adds	r2, r5, r2
  373b6a:	18eb      	adds	r3, r5, r3
  373b6c:	468c      	mov	ip, r1
  373b6e:	4641      	mov	r1, r8
  373b70:	47e0      	blx	ip
  373b72:	66e0      	str	r0, [r4, #108]
  373b74:	6830      	ldr	r0, [r6, #0]
  373b76:	4a53      	ldr	r2, [pc, #332]	(373cc4 <Java_com_gameloft_android_TBFV_GloftGMHP_ML_GLMediaPlayer_nativeInit+0x3f0>)
  373b78:	6821      	ldr	r1, [r4, #0]
  373b7a:	6803      	ldr	r3, [r0, #0]
  373b7c:	18aa      	adds	r2, r5, r2
  373b7e:	59db      	ldr	r3, [r3, r7]
  373b80:	469c      	mov	ip, r3
  373b82:	465b      	mov	r3, fp
  373b84:	47e0      	blx	ip
  373b86:	6720      	str	r0, [r4, #112]
  373b88:	6830      	ldr	r0, [r6, #0]
  373b8a:	4a4f      	ldr	r2, [pc, #316]	(373cc8 <Java_com_gameloft_android_TBFV_GloftGMHP_ML_GLMediaPlayer_nativeInit+0x3f4>)
  373b8c:	6821      	ldr	r1, [r4, #0]
  373b8e:	6803      	ldr	r3, [r0, #0]
  373b90:	18aa      	adds	r2, r5, r2
  373b92:	59db      	ldr	r3, [r3, r7]
  373b94:	469c      	mov	ip, r3
  373b96:	464b      	mov	r3, r9
  373b98:	47e0      	blx	ip
  373b9a:	6760      	str	r0, [r4, #116]
  373b9c:	6830      	ldr	r0, [r6, #0]
  373b9e:	4a4b      	ldr	r2, [pc, #300]	(373ccc <Java_com_gameloft_android_TBFV_GloftGMHP_ML_GLMediaPlayer_nativeInit+0x3f8>)
  373ba0:	6821      	ldr	r1, [r4, #0]
  373ba2:	6803      	ldr	r3, [r0, #0]
  373ba4:	18aa      	adds	r2, r5, r2
  373ba6:	469c      	mov	ip, r3
  373ba8:	4b49      	ldr	r3, [pc, #292]	(373cd0 <Java_com_gameloft_android_TBFV_GloftGMHP_ML_GLMediaPlayer_nativeInit+0x3fc>)
  373baa:	4698      	mov	r8, r3
  373bac:	4663      	mov	r3, ip
  373bae:	59db      	ldr	r3, [r3, r7]
  373bb0:	44a8      	add	r8, r5
  373bb2:	469c      	mov	ip, r3
  373bb4:	4643      	mov	r3, r8
  373bb6:	47e0      	blx	ip
  373bb8:	67a0      	str	r0, [r4, #120]
  373bba:	6830      	ldr	r0, [r6, #0]
  373bbc:	4a45      	ldr	r2, [pc, #276]	(373cd4 <Java_com_gameloft_android_TBFV_GloftGMHP_ML_GLMediaPlayer_nativeInit+0x400>)
  373bbe:	6821      	ldr	r1, [r4, #0]
  373bc0:	6803      	ldr	r3, [r0, #0]
  373bc2:	18aa      	adds	r2, r5, r2
  373bc4:	59db      	ldr	r3, [r3, r7]
  373bc6:	469c      	mov	ip, r3
  373bc8:	4643      	mov	r3, r8
  373bca:	47e0      	blx	ip
  373bcc:	67e0      	str	r0, [r4, #124]
  373bce:	6830      	ldr	r0, [r6, #0]
  373bd0:	4a41      	ldr	r2, [pc, #260]	(373cd8 <Java_com_gameloft_android_TBFV_GloftGMHP_ML_GLMediaPlayer_nativeInit+0x404>)
  373bd2:	6821      	ldr	r1, [r4, #0]
  373bd4:	6803      	ldr	r3, [r0, #0]
  373bd6:	18aa      	adds	r2, r5, r2
  373bd8:	59db      	ldr	r3, [r3, r7]
  373bda:	469c      	mov	ip, r3
  373bdc:	4643      	mov	r3, r8
  373bde:	47e0      	blx	ip
  373be0:	4b3e      	ldr	r3, [pc, #248]	(373cdc <Java_com_gameloft_android_TBFV_GloftGMHP_ML_GLMediaPlayer_nativeInit+0x408>)
  373be2:	4a3f      	ldr	r2, [pc, #252]	(373ce0 <Java_com_gameloft_android_TBFV_GloftGMHP_ML_GLMediaPlayer_nativeInit+0x40c>)
  373be4:	6821      	ldr	r1, [r4, #0]
  373be6:	195b      	adds	r3, r3, r5
  373be8:	6018      	str	r0, [r3, #0]
  373bea:	6830      	ldr	r0, [r6, #0]
  373bec:	4698      	mov	r8, r3
  373bee:	18aa      	adds	r2, r5, r2
  373bf0:	6803      	ldr	r3, [r0, #0]
  373bf2:	59db      	ldr	r3, [r3, r7]
  373bf4:	469c      	mov	ip, r3
  373bf6:	464b      	mov	r3, r9
  373bf8:	47e0      	blx	ip
  373bfa:	4641      	mov	r1, r8
  373bfc:	6048      	str	r0, [r1, #4]
  373bfe:	6830      	ldr	r0, [r6, #0]
  373c00:	4a38      	ldr	r2, [pc, #224]	(373ce4 <Java_com_gameloft_android_TBFV_GloftGMHP_ML_GLMediaPlayer_nativeInit+0x410>)
  373c02:	6821      	ldr	r1, [r4, #0]
  373c04:	6803      	ldr	r3, [r0, #0]
  373c06:	18aa      	adds	r2, r5, r2
  373c08:	59dc      	ldr	r4, [r3, r7]
  373c0a:	464b      	mov	r3, r9
  373c0c:	47a0      	blx	r4
  373c0e:	4643      	mov	r3, r8
  373c10:	6098      	str	r0, [r3, #8]
  373c12:	bc3c      	pop	{r2, r3, r4, r5}
  373c14:	4690      	mov	r8, r2
  373c16:	4699      	mov	r9, r3
  373c18:	46a2      	mov	sl, r4
  373c1a:	46ab      	mov	fp, r5
  373c1c:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  373c1e:	46c0      	nop			(mov r8, r8)
  373c20:	0030029e 	.word	0x0030029e
  373c24:	0000357c 	.word	0x0000357c
  373c28:	00437ebc 	.word	0x00437ebc
  373c2c:	fff52234 	.word	0xfff52234
  373c30:	fff52244 	.word	0xfff52244
  373c34:	fff52260 	.word	0xfff52260
  373c38:	fff5224c 	.word	0xfff5224c
  373c3c:	fff52274 	.word	0xfff52274
  373c40:	fff52268 	.word	0xfff52268
  373c44:	fff52040 	.word	0xfff52040
  373c48:	fff5227c 	.word	0xfff5227c
  373c4c:	fff5228c 	.word	0xfff5228c
  373c50:	fff52298 	.word	0xfff52298
  373c54:	fff522a8 	.word	0xfff522a8
  373c58:	fff522b4 	.word	0xfff522b4
  373c5c:	fff522bc 	.word	0xfff522bc
  373c60:	fff522cc 	.word	0xfff522cc
  373c64:	fff522d4 	.word	0xfff522d4
  373c68:	fff5206c 	.word	0xfff5206c
  373c6c:	fff522e4 	.word	0xfff522e4
  373c70:	fff522f0 	.word	0xfff522f0
  373c74:	fff52300 	.word	0xfff52300
  373c78:	fff5230c 	.word	0xfff5230c
  373c7c:	fff5231c 	.word	0xfff5231c
  373c80:	fff52328 	.word	0xfff52328
  373c84:	fff52344 	.word	0xfff52344
  373c88:	fff52338 	.word	0xfff52338
  373c8c:	fff5234c 	.word	0xfff5234c
  373c90:	fff5235c 	.word	0xfff5235c
  373c94:	fff52364 	.word	0xfff52364
  373c98:	fff52370 	.word	0xfff52370
  373c9c:	fff5237c 	.word	0xfff5237c
  373ca0:	fff52030 	.word	0xfff52030
  373ca4:	fff5238c 	.word	0xfff5238c
  373ca8:	fff5239c 	.word	0xfff5239c
  373cac:	fff523ac 	.word	0xfff523ac
  373cb0:	fff523b8 	.word	0xfff523b8
  373cb4:	fff523c4 	.word	0xfff523c4
  373cb8:	fff523d8 	.word	0xfff523d8
  373cbc:	fff523ec 	.word	0xfff523ec
  373cc0:	fff523f8 	.word	0xfff523f8
  373cc4:	fff52410 	.word	0xfff52410
  373cc8:	fff52420 	.word	0xfff52420
  373ccc:	fff52434 	.word	0xfff52434
  373cd0:	fff52444 	.word	0xfff52444
  373cd4:	fff5244c 	.word	0xfff5244c
  373cd8:	fff52458 	.word	0xfff52458
  373cdc:	00437f3c 	.word	0x00437f3c
  373ce0:	fff52464 	.word	0xfff52464
  373ce4:	fff52474 	.word	0xfff52474
