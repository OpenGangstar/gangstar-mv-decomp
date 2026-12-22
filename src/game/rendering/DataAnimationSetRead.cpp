// Reconstructed from Miami retail assembly.
//
// Data::AnimationSet::read loads the 172 word members at +4..+688 in
// declaration order. Each is read with StreamReader::readAs<int> and then
// byte-swapped on big-endian hosts (the same runtime endian test as
// ASpriteData::Swap). Member names are placeholders.

class IStreamBase;

class StreamReader {
public:
    template<class T> static void readAs(IStreamBase* stream, T* value);
};

template<class T> inline void swapOnBigEndian(T& value)
{
    int endian = 1;
    if (*reinterpret_cast<char*>(&endian) == 0) {
        char* first = reinterpret_cast<char*>(&value);
        char* last = first + sizeof(T) - 1;
        while (first < last) {
            *first ^= *last;
            *last ^= *first;
            *first ^= *last;
            ++first;
            --last;
        }
    }
}

template<class T> inline void readField(IStreamBase* stream, T& value)
{
    StreamReader::readAs<T>(stream, &value);
    swapOnBigEndian(value);
}

namespace Data {

class AnimationSet {
public:
    virtual ~AnimationSet();
    void read(IStreamBase* stream);

private:
    int m_field4;   // +4
    int m_field8;   // +8
    int m_field12;   // +12
    int m_field16;   // +16
    int m_field20;   // +20
    int m_field24;   // +24
    int m_field28;   // +28
    int m_field32;   // +32
    int m_field36;   // +36
    int m_field40;   // +40
    int m_field44;   // +44
    int m_field48;   // +48
    int m_field52;   // +52
    int m_field56;   // +56
    int m_field60;   // +60
    int m_field64;   // +64
    int m_field68;   // +68
    int m_field72;   // +72
    int m_field76;   // +76
    int m_field80;   // +80
    int m_field84;   // +84
    int m_field88;   // +88
    int m_field92;   // +92
    int m_field96;   // +96
    int m_field100;   // +100
    int m_field104;   // +104
    int m_field108;   // +108
    int m_field112;   // +112
    int m_field116;   // +116
    int m_field120;   // +120
    int m_field124;   // +124
    int m_field128;   // +128
    int m_field132;   // +132
    int m_field136;   // +136
    int m_field140;   // +140
    int m_field144;   // +144
    int m_field148;   // +148
    int m_field152;   // +152
    int m_field156;   // +156
    int m_field160;   // +160
    int m_field164;   // +164
    int m_field168;   // +168
    int m_field172;   // +172
    int m_field176;   // +176
    int m_field180;   // +180
    int m_field184;   // +184
    int m_field188;   // +188
    int m_field192;   // +192
    int m_field196;   // +196
    int m_field200;   // +200
    int m_field204;   // +204
    int m_field208;   // +208
    int m_field212;   // +212
    int m_field216;   // +216
    int m_field220;   // +220
    int m_field224;   // +224
    int m_field228;   // +228
    int m_field232;   // +232
    int m_field236;   // +236
    int m_field240;   // +240
    int m_field244;   // +244
    int m_field248;   // +248
    int m_field252;   // +252
    int m_field256;   // +256
    int m_field260;   // +260
    int m_field264;   // +264
    int m_field268;   // +268
    int m_field272;   // +272
    int m_field276;   // +276
    int m_field280;   // +280
    int m_field284;   // +284
    int m_field288;   // +288
    int m_field292;   // +292
    int m_field296;   // +296
    int m_field300;   // +300
    int m_field304;   // +304
    int m_field308;   // +308
    int m_field312;   // +312
    int m_field316;   // +316
    int m_field320;   // +320
    int m_field324;   // +324
    int m_field328;   // +328
    int m_field332;   // +332
    int m_field336;   // +336
    int m_field340;   // +340
    int m_field344;   // +344
    int m_field348;   // +348
    int m_field352;   // +352
    int m_field356;   // +356
    int m_field360;   // +360
    int m_field364;   // +364
    int m_field368;   // +368
    int m_field372;   // +372
    int m_field376;   // +376
    int m_field380;   // +380
    int m_field384;   // +384
    int m_field388;   // +388
    int m_field392;   // +392
    int m_field396;   // +396
    int m_field400;   // +400
    int m_field404;   // +404
    int m_field408;   // +408
    int m_field412;   // +412
    int m_field416;   // +416
    int m_field420;   // +420
    int m_field424;   // +424
    int m_field428;   // +428
    int m_field432;   // +432
    int m_field436;   // +436
    int m_field440;   // +440
    int m_field444;   // +444
    int m_field448;   // +448
    int m_field452;   // +452
    int m_field456;   // +456
    int m_field460;   // +460
    int m_field464;   // +464
    int m_field468;   // +468
    int m_field472;   // +472
    int m_field476;   // +476
    int m_field480;   // +480
    int m_field484;   // +484
    int m_field488;   // +488
    int m_field492;   // +492
    int m_field496;   // +496
    int m_field500;   // +500
    int m_field504;   // +504
    int m_field508;   // +508
    int m_field512;   // +512
    int m_field516;   // +516
    int m_field520;   // +520
    int m_field524;   // +524
    int m_field528;   // +528
    int m_field532;   // +532
    int m_field536;   // +536
    int m_field540;   // +540
    int m_field544;   // +544
    int m_field548;   // +548
    int m_field552;   // +552
    int m_field556;   // +556
    int m_field560;   // +560
    int m_field564;   // +564
    int m_field568;   // +568
    int m_field572;   // +572
    int m_field576;   // +576
    int m_field580;   // +580
    int m_field584;   // +584
    int m_field588;   // +588
    int m_field592;   // +592
    int m_field596;   // +596
    int m_field600;   // +600
    int m_field604;   // +604
    int m_field608;   // +608
    int m_field612;   // +612
    int m_field616;   // +616
    int m_field620;   // +620
    int m_field624;   // +624
    int m_field628;   // +628
    int m_field632;   // +632
    int m_field636;   // +636
    int m_field640;   // +640
    int m_field644;   // +644
    int m_field648;   // +648
    int m_field652;   // +652
    int m_field656;   // +656
    int m_field660;   // +660
    int m_field664;   // +664
    int m_field668;   // +668
    int m_field672;   // +672
    int m_field676;   // +676
    int m_field680;   // +680
    int m_field684;   // +684
    int m_field688;   // +688
};

void AnimationSet::read(IStreamBase* stream)
{
    readField(stream, m_field4);
    readField(stream, m_field8);
    readField(stream, m_field12);
    readField(stream, m_field16);
    readField(stream, m_field20);
    readField(stream, m_field24);
    readField(stream, m_field28);
    readField(stream, m_field32);
    readField(stream, m_field36);
    readField(stream, m_field40);
    readField(stream, m_field44);
    readField(stream, m_field48);
    readField(stream, m_field52);
    readField(stream, m_field56);
    readField(stream, m_field60);
    readField(stream, m_field64);
    readField(stream, m_field68);
    readField(stream, m_field72);
    readField(stream, m_field76);
    readField(stream, m_field80);
    readField(stream, m_field84);
    readField(stream, m_field88);
    readField(stream, m_field92);
    readField(stream, m_field96);
    readField(stream, m_field100);
    readField(stream, m_field104);
    readField(stream, m_field108);
    readField(stream, m_field112);
    readField(stream, m_field116);
    readField(stream, m_field120);
    readField(stream, m_field124);
    readField(stream, m_field128);
    readField(stream, m_field132);
    readField(stream, m_field136);
    readField(stream, m_field140);
    readField(stream, m_field144);
    readField(stream, m_field148);
    readField(stream, m_field152);
    readField(stream, m_field156);
    readField(stream, m_field160);
    readField(stream, m_field164);
    readField(stream, m_field168);
    readField(stream, m_field172);
    readField(stream, m_field176);
    readField(stream, m_field180);
    readField(stream, m_field184);
    readField(stream, m_field188);
    readField(stream, m_field192);
    readField(stream, m_field196);
    readField(stream, m_field200);
    readField(stream, m_field204);
    readField(stream, m_field208);
    readField(stream, m_field212);
    readField(stream, m_field216);
    readField(stream, m_field220);
    readField(stream, m_field224);
    readField(stream, m_field228);
    readField(stream, m_field232);
    readField(stream, m_field236);
    readField(stream, m_field240);
    readField(stream, m_field244);
    readField(stream, m_field248);
    readField(stream, m_field252);
    readField(stream, m_field256);
    readField(stream, m_field260);
    readField(stream, m_field264);
    readField(stream, m_field268);
    readField(stream, m_field272);
    readField(stream, m_field276);
    readField(stream, m_field280);
    readField(stream, m_field284);
    readField(stream, m_field288);
    readField(stream, m_field292);
    readField(stream, m_field296);
    readField(stream, m_field300);
    readField(stream, m_field304);
    readField(stream, m_field308);
    readField(stream, m_field312);
    readField(stream, m_field316);
    readField(stream, m_field320);
    readField(stream, m_field324);
    readField(stream, m_field328);
    readField(stream, m_field332);
    readField(stream, m_field336);
    readField(stream, m_field340);
    readField(stream, m_field344);
    readField(stream, m_field348);
    readField(stream, m_field352);
    readField(stream, m_field356);
    readField(stream, m_field360);
    readField(stream, m_field364);
    readField(stream, m_field368);
    readField(stream, m_field372);
    readField(stream, m_field376);
    readField(stream, m_field380);
    readField(stream, m_field384);
    readField(stream, m_field388);
    readField(stream, m_field392);
    readField(stream, m_field396);
    readField(stream, m_field400);
    readField(stream, m_field404);
    readField(stream, m_field408);
    readField(stream, m_field412);
    readField(stream, m_field416);
    readField(stream, m_field420);
    readField(stream, m_field424);
    readField(stream, m_field428);
    readField(stream, m_field432);
    readField(stream, m_field436);
    readField(stream, m_field440);
    readField(stream, m_field444);
    readField(stream, m_field448);
    readField(stream, m_field452);
    readField(stream, m_field456);
    readField(stream, m_field460);
    readField(stream, m_field464);
    readField(stream, m_field468);
    readField(stream, m_field472);
    readField(stream, m_field476);
    readField(stream, m_field480);
    readField(stream, m_field484);
    readField(stream, m_field488);
    readField(stream, m_field492);
    readField(stream, m_field496);
    readField(stream, m_field500);
    readField(stream, m_field504);
    readField(stream, m_field508);
    readField(stream, m_field512);
    readField(stream, m_field516);
    readField(stream, m_field520);
    readField(stream, m_field524);
    readField(stream, m_field528);
    readField(stream, m_field532);
    readField(stream, m_field536);
    readField(stream, m_field540);
    readField(stream, m_field544);
    readField(stream, m_field548);
    readField(stream, m_field552);
    readField(stream, m_field556);
    readField(stream, m_field560);
    readField(stream, m_field564);
    readField(stream, m_field568);
    readField(stream, m_field572);
    readField(stream, m_field576);
    readField(stream, m_field580);
    readField(stream, m_field584);
    readField(stream, m_field588);
    readField(stream, m_field592);
    readField(stream, m_field596);
    readField(stream, m_field600);
    readField(stream, m_field604);
    readField(stream, m_field608);
    readField(stream, m_field612);
    readField(stream, m_field616);
    readField(stream, m_field620);
    readField(stream, m_field624);
    readField(stream, m_field628);
    readField(stream, m_field632);
    readField(stream, m_field636);
    readField(stream, m_field640);
    readField(stream, m_field644);
    readField(stream, m_field648);
    readField(stream, m_field652);
    readField(stream, m_field656);
    readField(stream, m_field660);
    readField(stream, m_field664);
    readField(stream, m_field668);
    readField(stream, m_field672);
    readField(stream, m_field676);
    readField(stream, m_field680);
    readField(stream, m_field684);
    readField(stream, m_field688);
}

}
