Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72867606A32D
	for <opensbi@archiver.kernel.org>; Wed, 16 Dec 2026 21:35:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3nGuQj5Y;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=erLozhZ9;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZQkLdthp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=K6AeCX/KymXnXsemttOdafLVF8jzwvt17s9qetB5nN4=; b=3nGuQj5YiyU1yfY7nK+PvY/Dw6
	rmd9Pa3LLJWtqT1/mP5afVBrFIJI4rsjZg0wcXmJ1Bct8MqskkKRHI5sSnGNCzQD+nnn4W6e6MahL
	/8gF9yLBl4yfAGyGHiK8sHtI1lejYLZ43IQbXmxTenDks+J92ZJwPSvADu0KAnVp1OqlUxQ6vHaRz
	L5FxNBrJRMbSdeSR6b2gST+yxsZY5BlnBu6PivD5PGqII7eeEd2Pe0dUVHOKpwd0OKSspmQ+LWOEq
	Z1fz25r9rGmbMDkESVIW+sdtD7DGUjhbMaQsiXo0jYlIU6dD6H6jj7fX8oae6LIfD1hzatQ9bkjaN
	ATkQQgqw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdwek-0000000FEpX-1kYO;
	Wed, 16 Dec 2026 21:35:26 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdwei-0000000FEop-0Cj6
	for opensbi@lists.infradead.org;
	Wed, 16 Dec 2026 21:35:25 +0000
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGK70pT2040120
	for <opensbi@lists.infradead.org>; Wed, 16 Dec 2026 21:35:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ZByKTt39K0ThKe7Do/Up8CaoVkNKRNAXJBCjVNuHHOQ=; b=erLozhZ94NKGfj67
	bHFw9FWsm5okwTDSBgLDw+FIJpWqrL40UCHzzk0IZgiUyFuTf5RxYJAY+VFGyqIm
	V+W/fmbp2DqvfwnmApfTpJ3dOCKQtKTMj12MRHQ4ptzGdUtzLN9xbFuXViKgTXHr
	REzmhsnPQOvhFM473JYRfkMfYzDMx3OTkW/kQ66NKLleTM3QqweEKUfEi6H4ETXV
	fVNjnEhQMIXuNhY2/v49BcODyrg1pzkZLzP0tq04JzSf7eoKf9GDmFiQiL2nocXz
	4To20bwTYaw7Z+rlDLUa4lFmfLPdWjagM1XocHV2Xp3HjHmI3rsNn8mhKveU0U0O
	uDDerQ==
Received: from mail-oi1-f199.google.com (mail-oi1-f199.google.com [209.85.167.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm01c8qey-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <opensbi@lists.infradead.org>; Wed, 16 Dec 2026 21:35:22 +0000 (GMT)
Received: by mail-oi1-f199.google.com with SMTP id 5614622812f47-5804fb82ddeso88876b6e.2
        for <opensbi@lists.infradead.org>; Wed, 16 Dec 2026 13:35:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797456922; cv=none;
        d=google.com; s=arc-20260327;
        b=mtKhR0Z4Pv0pvUH2na8TfVZcM32vm3WWl3h45Hdt3eVOOt2cdOLfF6noGpsyDLzNAf
         lFORjZYdfzKKiL/hS/57ZDCJCAYhacjo+SG7UhgdgNt4ii+C4d1OlrkAjs6a5UaAQgRw
         l+67gBs6HCegyDKUyHdaRiniEA9d1ol6Xl9CdzmqCvwKwtVVFXanPZZtsBjWfJDoV3Kw
         HMWoVBQoW9hDLGUloIQjlnxoN0wBxLow/kL37uGHOHmDLAROLdzkVU/CtWtx7n96ObAd
         kghR70Gj2HJ9vSF4LMx/K6UGWLReXs3av8EaxX+r2t0FTl14b4P4GermurMealz4B85b
         yjJA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ZByKTt39K0ThKe7Do/Up8CaoVkNKRNAXJBCjVNuHHOQ=;
        fh=gyEFbCjK18I8aRnQSck68yUZLt2UF+TvjlvMy5t/l5A=;
        b=T+xjfwiZ65ST9t6AHGVRTkv3HRNE/R7dYRlGqPhXU3zRKKmpjxPoWpPEoXg1DRGQt1
         faR5z4l1BsiaZmcK/QbU7UUNp0mVqGymQlRz2iU3wSnENp7MHbj7Mw/wXepHozFEswWN
         +P5zuxLjQbulqQdhQ3hgEMGH9grri2rwzx8STA/xAWNaAPfILxsr3fdHCrZuUjSQ+7Dj
         dqlLmmD8uxKdetD7sjBssnBmUdBVJkams0a6uwVVm8Gl8JXLXIbuP+g3zvET9hb/DOQs
         xE+RX3tbEniejPrJqKjw0GqW5f0RnIILPzPQfyfqTCXXm0Aw1YE+oB+lruzQmeMy+Und
         e53A==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797456922; x=1798061722; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZByKTt39K0ThKe7Do/Up8CaoVkNKRNAXJBCjVNuHHOQ=;
        b=ZQkLdthp3pAN++Lx7kmpqBMUBBTBDvALboG01Te8nEklHQKpxWMQy1xFxCLiV7FVSd
         CDKg19MIjNpt97jWJGqcLo3lujDnh8KNU7iUDtnSZapkKR0pHTfQLk1OTQElDFgfKsP3
         fkZvg2EOF6xdVnkZYZ+7fS+W6HHMO25QiMZyz7DerNSMSxgXDyDueOCBpHE4f8bqGUCN
         vs6nkS2j+TfygSMztd1zQ7BG4+MVVtMDfuseicNB+n/7M9kIogS8ermYosvwS8UOkcjV
         PGyCMUXQ5aFv2vMOn2Y+8wZS/jCosynJXAPwJ9Q2v7m48QafH5LYOSg5eB35yd4UCc0U
         SYIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797456922; x=1798061722;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZByKTt39K0ThKe7Do/Up8CaoVkNKRNAXJBCjVNuHHOQ=;
        b=RhKijSMMKQ4Yjarx3MnMRIuxE5ruSd/q3J6cBTyA1e7dU6mInw8lRSe/ZVjJHcAI/2
         9/ndkV3kYDIsr34Il1gceT9j2Ah5Omof7fwWnnOEU4jhSAvnKtKOaxQbHhPUikIalr6N
         BqtxBnUbCJJXxIBkBQSOk8LVQH3cy8Mw2KIJCeklKnmLe4zsrXvEDfPvJtMYkaIDuq+U
         xG+iz2tMST4cVSDBmYdq4Zqkv+Ei/ZJxx2oWpU5MBxSaKSY/UJsPH8RHa7tcyOWIr1Oo
         Ee8z7nCOc5ZkGOnYiDngTJIHRzmspOYP0Jbo90gTRIDo6jRkJR/e9nBdpVVMTNlcoaBk
         /pvA==
X-Gm-Message-State: AB4q+uEVTVoaZcbkT0Q9bsVm1dwKEwQtDqQ/s+TCI3vvUUxtY51ZUFtT
	jQ+/3PwYm+5bV/TLjalXE5qc/PveuHmwbS2lh32g+LWiFQ1udU/XnNCoFdySgXAggh2bo8S7mFG
	5GFyilEwXXNujmYLexM61MKBVLDawiwoQsJIFi/ohmGiyjEWwhWtNS/GatJ+Nl7LSyygMK0e0Sa
	YFxCIkPyWNk/Zks6k+bTLRRPpEF2rJhScb0TlmOI1y
X-Gm-Gg: AZFdTZcZ76/uo783qNWKmGN23q05KLUrTLjdRhyExxg1CodsYwn4YGWeSegUIAWaNY1
	6CrPUiqgjB/tuiT979xhRT2Z+tijUkHheYESkfwL2r5gUwZHRXGDbDFdQlZQFasGM4n1JPvpAW2
	6PQLq0GxOS6aXgdQSeCxAOYiBnGTE4TzTWN6uuYTF8H4dc1osPyJkhXhLDkC094v8Ps+Xp
X-Received: by 2002:a05:6808:1a1a:b0:571:9502:8303 with SMTP id 5614622812f47-5824267aaf1mr2989023b6e.50.1797456921699;
        Wed, 16 Dec 2026 13:35:21 -0800 (PST)
X-Received: by 2002:a05:6808:1a1a:b0:571:9502:8303 with SMTP id
 5614622812f47-5824267aaf1mr2989009b6e.50.1797456921286; Wed, 16 Dec 2026
 13:35:21 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <1797352694.8631fc262581453bbf619ec5b2062170.1a27a91a237000ea6e@vates.tech>
In-Reply-To: <1797352694.8631fc262581453bbf619ec5b2062170.1a27a91a237000ea6e@vates.tech>
From: Pawandeep Oza <pawandeep.oza@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 13:35:10 -0800
X-Gm-Features: Aa3M54ppW95jHvFkz8NHkeDXRuhKApAUqKB5Du8cqPmxgISe35HhSER83B0HBhU
Message-ID: <CAAVgOk+fmizs2gPBJ7RrrD0wuaaz7mWEAG1adMT==Fg1gHcOaQ@mail.gmail.com>
Subject: Re: [PATCH] lib: utils/fdt: Fail APLIC parsing on an invalid IMSIC node
To: Baptiste Le Duc <baptiste.le-duc@vates.tech>
Cc: opensbi@lists.infradead.org, Anup Patel <anup@brainfault.org>,
        Inochi Amaoto <inochiama@gmail.com>, oleksii.kurochko@gmail.com
X-Proofpoint-GUID: V26xs83HNjOgl-huiC9HVDIThcNuHgFl
X-Authority-Analysis: v=2.4 cv=LKPz05W9 c=1 sm=1 tr=0 ts=6b23041a cx=c_pps
 a=yymyAM/LQ7lj/HqAiIiKTw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=3WHJM1ZQz_JShphwDgj5:22 a=JfrnYn6hAAAA:8 a=EUspDBNiAAAA:8
 a=OcLQcF1ZGBFmPhIyMDwA:9 a=QEXdDO2ut3YA:10 a=efpaJB4zofY2dbm2aIRb:22
 a=1CNFftbPRP8L7MoqJWF3:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA4NSBTYWx0ZWRfXydrdrRPzoeH2
 njLEU+l8uVv9+fwtc1MKAn390GMzLx0/R8FiyycOBgAKgdZC+K3ydXbhfO2nizbfSzPDcWlDYWi
 4ItzMq+gLwNSxhXqQpr0jow7koEiGvM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA4NSBTYWx0ZWRfX7qG79/79TgmY
 gwgg40Nr6dlHHGfAZUBth1Bk8sToQuGnyMIMdgJMdYqIFZW/xjRnkdQJV3UIgn/3vLW6aAd2rQ+
 HFrXIlL+ZfVyGOmswkcPz/cIq42NqAkSmya6NW18qfDtSUWKpwgUSuNlTsfgqRjxJ8LjeeQsyUR
 cmxR++KTp5pHH00zzL8w+eChoa5i50uD8ugZYmlKzSO9/KD9C5Y8MtdK0yjy5L2qQpl5eOz0WIO
 4NdkrtVxW3Y5tKPPrHP2Q/N1mqJWmDTFMOX4z/76/NOLt8/HiH3axtpSgU8so12O6L9kB0r87+T
 ndY1PqsqXwnUxQ8WaJP3F3NMr8O1nMevt2kSjIpG4bcM00G/L8xG+uk/JvApmXEUjiA48uqkPo6
 ZmNYELd8B/fWHGPbthVaheu8j+Cnotyiqwp6BrWFukmeCmx6gywo6szThGHI1vkb6KoYfHjj418
 YDKT8f9kX4I+iSkEFmg==
X-Proofpoint-ORIG-GUID: V26xs83HNjOgl-huiC9HVDIThcNuHgFl
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 suspectscore=0 lowpriorityscore=0 impostorscore=0 spamscore=0
 priorityscore=1501 phishscore=0 clxscore=1015 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160085
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_133524_204550_0C85C70A 
X-CRM114-Status: GOOD (  26.86  )
X-Spam-Score: -2.8 (--)
X-BeenThere: opensbi@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <opensbi.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/opensbi/>
List-Post: <mailto:opensbi@lists.infradead.org>
List-Help: <mailto:opensbi-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/opensbi>,
 <mailto:opensbi-request@lists.infradead.org?subject=subscribe>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "opensbi" <opensbi-bounces@lists.infradead.org>
X-Spam-Status: No, score=-15.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVHVlLCBEZWMgMTUsIDIwMjYgYXQgODozOOKAr0FNIEJhcHRpc3RlIExlIER1Ywo8YmFwdGlz
dGUubGUtZHVjQHZhdGVzLnRlY2g+IHdyb3RlOgo+Cj4gU2luY2UgY29tbWl0IDZmOGJjYWU0Y2Ix
MiwgZmR0X3BhcnNlX2FwbGljX25vZGUoKSB1c2VzIHRoZSBJTVNJQyBmb3VuZCBieQo+IGZkdF9h
cGxpY19maW5kX2ltc2ljX25vZGUoKSBvbmx5IHdoZW4gaXQgcmV0dXJucyAwLCBhbmQgaWdub3Jl
cyBhbnkgb3RoZXIKPiB2YWx1ZS4gQW4gSU1TSUMgbm9kZSB3aGljaCBmYWlscyBmZHRfcGFyc2Vf
aW1zaWNfbm9kZSgpIG9yCj4gaW1zaWNfZGF0YV9jaGVjaygpIHdpdGggU0JJX0VJTlZBTCBpcyB0
aHVzIHNraXBwZWQgd2l0aG91dCBhbnkgbWVzc2FnZSwgYXMKPiBpZiB0aGVyZSB3ZXJlIG5vIElN
U0lDLiBUaGUgcmlzY3YsY2hpbGRyZW4gd2FsayBpbgo+IGZkdF9hcGxpY19maW5kX2ltc2ljX25v
ZGUoKSBkb2VzIHRoZSBzYW1lOiB0aGUgbmV4dCBjaGlsZCdzIHJlc3VsdAo+IG92ZXJ3cml0ZXMg
dGhlIGVycm9yLgo+Cj4gVGhlIElNU0lDIGRyaXZlciBwcm9iZXMgTS1sZXZlbCBub2RlcyBvbmx5
LCBzbyB0aGlzIGxvb2t1cCBpcyB0aGUgb25seQo+IGNoZWNrIG9mIGFuIFMtbGV2ZWwgSU1TSUMg
bm9kZS4gV2hlbiBzdWNoIGEgbm9kZSBpcyBpbnZhbGlkLCBPcGVuU0JJIGJvb3RzCj4gd2l0aG91
dCBwcm9ncmFtbWluZyBzbXNpYWRkcmNmZyBhbmQgc21zaWFkZHJjZmdoLCBhbmQgaGFuZHMgdGhl
IGRldmljZSB0cmVlCj4gb3ZlciB1bmNoYW5nZWQgdG8gdGhlIG5leHQgc3RhZ2UsIGluc3RlYWQg
b2YgZmFpbGluZyB0aGUgYm9vdCBhcyBpdCBkaWQKPiBiZWZvcmUgY29tbWl0IDZmOGJjYWU0Y2Ix
Mi4KPgo+IFJldHVybiBTQklfRUlOVkFMIGZyb20gZmR0X3BhcnNlX2FwbGljX25vZGUoKSB3aGVu
IHRoZSBJTVNJQyBub2RlIGlzCj4gaW52YWxpZCwgYW5kIHN0b3AgdGhlIHJpc2N2LGNoaWxkcmVu
IHdhbGsgb24gaXQuCj4KPiBGaXhlczogNmY4YmNhZTRjYjEyICgibGliOiB1dGlscy9pcnFjaGlw
OiBhbHdheXMgcGFyc2UgbXNpIGluZm9ybWF0aW9uIGZvciBlYWNoIGFwbGljIGRldmljZSIpCj4g
U2lnbmVkLW9mZi1ieTogQmFwdGlzdGUgTGUgRHVjIDxiYXB0aXN0ZS5sZS1kdWNAdmF0ZXMudGVj
aD4KPiAtLS0KPiBSZXByb2R1Y2VyIG9uIFFFTVUgdmlydCxhaWE9YXBsaWMtaW1zaWMsYWlhLWd1
ZXN0cz0zOiBkdW1wIHRoZSBEVCwgc2V0Cj4gcmlzY3YsZ3Vlc3QtaW5kZXgtYml0cyBvZiB0aGUg
Uy1sZXZlbCBJTVNJQyBub2RlIHRvIDYwIGFuZCBib290IHdpdGgKPiAtZHRiLiBXaXRob3V0IHRo
aXMgcGF0Y2gsIE9wZW5TQkkgYm9vdHMgdG8gUy1tb2RlIGFuZCBsZWF2ZXMgc21zaWFkZHJjZmcK
PiBhbmQgc21zaWFkZHJjZmdoIGF0IDAuIFdpdGggaXQsIGluaXRfY29sZGJvb3QgZmFpbHMgd2l0
aCBlcnJvciAtMywgYXMgaXQKPiBkaWQgYmVmb3JlIGNvbW1pdCA2ZjhiY2FlNGNiMTIuCj4KPiBC
b290aW5nIHdpdGggYWlhPWFwbGljIChkaXJlY3QgZGVsaXZlcnkgbW9kZSksIGFuZCB3aXRoIGEg
RFQgd2hvc2UKPiBTLWxldmVsIEFQTElDIGhhcyBubyBtc2ktcGFyZW50LCBiZWhhdmVzIGFzIGJl
Zm9yZS4KPiAtLS0KPiAgbGliL3V0aWxzL2ZkdC9mZHRfaGVscGVyLmMgfCA2ICsrKysrLQo+ICAx
IGZpbGUgY2hhbmdlZCwgNSBpbnNlcnRpb25zKCspLCAxIGRlbGV0aW9uKC0pCj4KPiBkaWZmIC0t
Z2l0IGEvbGliL3V0aWxzL2ZkdC9mZHRfaGVscGVyLmMgYi9saWIvdXRpbHMvZmR0L2ZkdF9oZWxw
ZXIuYwo+IGluZGV4IGVlYWU3MDBmLi5jNTA2YWY0NiAxMDA2NDQKPiAtLS0gYS9saWIvdXRpbHMv
ZmR0L2ZkdF9oZWxwZXIuYwo+ICsrKyBiL2xpYi91dGlscy9mZHQvZmR0X2hlbHBlci5jCj4gQEAg
LTYyOSw3ICs2MjksNyBAQCBzdGF0aWMgaW50IGZkdF9hcGxpY19maW5kX2ltc2ljX25vZGUoY29u
c3Qgdm9pZCAqZmR0LCBpbnQgbm9kZW9mZiwKPiAgICAgICAgICAgICAgICAgICAgICAgICByZXR1
cm4gbm9mZjsKPgo+ICAgICAgICAgICAgICAgICByYyA9IGZkdF9hcGxpY19maW5kX2ltc2ljX25v
ZGUoZmR0LCBub2ZmLCBpbXNpYywgbW1vZGUpOwo+IC0gICAgICAgICAgICAgICBpZiAoIXJjKQo+
ICsgICAgICAgICAgICAgICBpZiAoIXJjIHx8IHJjID09IFNCSV9FSU5WQUwpCj4gICAgICAgICAg
ICAgICAgICAgICAgICAgYnJlYWs7Cj4gICAgICAgICB9Cj4KPiBAQCAtNjg1LDYgKzY4NSw4IEBA
IGludCBmZHRfcGFyc2VfYXBsaWNfbm9kZShjb25zdCB2b2lkICpmZHQsIGludCBub2Rlb2ZmLCBz
dHJ1Y3QgYXBsaWNfZGF0YSAqYXBsaWMpCj4gICAgICAgICAgICAgICAgICAgICAgICAgcmV0dXJu
IFNCSV9FSU5WQUw7Cj4gICAgICAgICAgICAgICAgIGFwbGljLT5tc2ljZmdfbW1vZGUuaGh4cyAt
PSAyNDsKPiAgICAgICAgICAgICAgICAgYXBsaWMtPm1zaWNmZ19tbW9kZS5iYXNlX2FkZHIgPSBp
bXNpYy5yZWdzWzBdLmFkZHI7Cj4gKyAgICAgICB9IGVsc2UgaWYgKHJjID09IFNCSV9FSU5WQUwp
IHsKPiArICAgICAgICAgICAgICAgcmV0dXJuIHJjOwo+ICAgICAgICAgfQo+Cj4gICAgICAgICBy
YyA9IGZkdF9hcGxpY19maW5kX2ltc2ljX25vZGUoZmR0LCBub2Rlb2ZmLCAmaW1zaWMsIGZhbHNl
KTsKPiBAQCAtNjk4LDYgKzcwMCw4IEBAIGludCBmZHRfcGFyc2VfYXBsaWNfbm9kZShjb25zdCB2
b2lkICpmZHQsIGludCBub2Rlb2ZmLCBzdHJ1Y3QgYXBsaWNfZGF0YSAqYXBsaWMpCj4gICAgICAg
ICAgICAgICAgICAgICAgICAgcmV0dXJuIFNCSV9FSU5WQUw7Cj4gICAgICAgICAgICAgICAgIGFw
bGljLT5tc2ljZmdfc21vZGUuaGh4cyAtPSAyNDsKPiAgICAgICAgICAgICAgICAgYXBsaWMtPm1z
aWNmZ19zbW9kZS5iYXNlX2FkZHIgPSBpbXNpYy5yZWdzWzBdLmFkZHI7Cj4gKyAgICAgICB9IGVs
c2UgaWYgKHJjID09IFNCSV9FSU5WQUwpIHsKPiArICAgICAgICAgICAgICAgcmV0dXJuIHJjOwo+
ICAgICAgICAgfQo+Cj4gICAgICAgICBmb3IgKGQgPSAwOyBkIDwgQVBMSUNfTUFYX0RFTEVHQVRF
OyBkKyspIHsKPgo+IC0tLQo+IGJhc2UtY29tbWl0OiA4NmY0MDVhNzAyOTU0NTMwOGQ0MDZjMTk5
MjcyMjQwN2FjYTgzMWYwCj4gY2hhbmdlLWlkOiAyMDI2MTIxNS1iNC1hcGxpYy1pbnZhbGlkLWlt
c2ljLTU5MjVmZDEwMzc2NQo+Cj4gQmVzdCByZWdhcmRzLAo+IC0tCj4gQmFwdGlzdGUgTGUgRHVj
IDxiYXB0aXN0ZS5sZS1kdWNAdmF0ZXMudGVjaD4KPgo+Cj4gLS0KPiBvcGVuc2JpIG1haWxpbmcg
bGlzdAo+IG9wZW5zYmlAbGlzdHMuaW5mcmFkZWFkLm9yZwo+IGh0dHA6Ly9saXN0cy5pbmZyYWRl
YWQub3JnL21haWxtYW4vbGlzdGluZm8vb3BlbnNiaQoKUmV2aWV3ZWQtYnk6IFBhd2FuZGVlcCBP
emEgPHBhd2FuZGVlcC5vemFAb3NzLnF1YWxjb21tLmNvbT4KCi0tIApvcGVuc2JpIG1haWxpbmcg
bGlzdApvcGVuc2JpQGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5v
cmcvbWFpbG1hbi9saXN0aW5mby9vcGVuc2JpCg==
