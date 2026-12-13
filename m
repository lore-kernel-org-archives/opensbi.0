Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FA96606A334
	for <opensbi@archiver.kernel.org>; Sun, 13 Dec 2026 16:26:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cjId/SVm;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=hZ8wIkyz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=zqqi1nF0gHPJBF4HhvluA0XQt16I3zdxqwPvB4c+YvQ=; b=cjId/SVmtDBu9wcQdqNTg1UhhE
	WwZDEKcHpD8nuRyAQekCU58rv3M/2c/xzuBEXEla/9lbvWVaC4KET0fHatc2L+2amXHIZ/jqSvjnl
	yvabKwzpd7FF1bTWOsMXH/+NOFn0bydWYuSbNS7gzKw79/clhZ93yXm8NjW5Dj8AHqtJlHKe7ejq8
	ZE5Iz2PrUffMRR2CzydLAQZbN+rIdjq5NXb6RnQjqH3DF0SM90MNnEjDj0m8zoSmi489QFWsDhZt3
	WepJJWwVVBJVaQPFkDpbjrNI53dRK20SniT/SeJw5DdtwzqsHC5RuQlrNeTL+5s5iqT8aJ4LDwLHM
	gwqYQlbA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcmOc-00000005Isy-1nQz;
	Sun, 13 Dec 2026 16:25:58 +0000
Received: from mail-wr1-x433.google.com ([2a00:1450:4864:20::433])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcmOZ-00000005Irq-0yP2
	for opensbi@lists.infradead.org;
	Sun, 13 Dec 2026 16:25:56 +0000
Received: by mail-wr1-x433.google.com with SMTP id ffacd0b85a97d-4a9be758734so1271564f8f.1
        for <opensbi@lists.infradead.org>; Sun, 13 Dec 2026 08:25:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797179153; cv=none;
        d=google.com; s=arc-20260327;
        b=LFdRmTFFuIwkgsYROMC6YKfhrzxBEYJLIDgybtC7y0uM1OlyhbKPbTXkzRJ0ZpgPus
         guMeC52v4VLJ+KxHEKS1rujbLOj6b5BvU7sbRnIQuu++U2cuL2bqaJEHnXfjLcvDIK/E
         6Bs/ySXzl3+NqMdvlJQrAGqnqpSEFKKszYTNl8g3RA9L3o2HKZJYH6k+iMUZXPelO/G2
         g1CxXRTpqZyUYa+yXjFr47B81HQUg5RdcFoRxN8TO/EgcjDJTTw8wQubXFHJAZbIyQNj
         266lKaoc2fu7Cm3tW54v8R6Xu/kbZ25yeA+anApLJMKPUS/UKwcoJURmvPnspmoz2Rbi
         yEzw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=iKO0xDpA8hTxrWGnwPSgDsM5NBi77rwFuWD9uNL7N5Y=;
        fh=YCgNt5Q4vqbQA7vOVkG0pcXS3KGp4uT3NgrBSOPOqnM=;
        b=KTXf5LQBc6op2AIyEsj3smpxwGyC+qLy16sZsDZLXcP3qpkioEf3csbzaoSM6wr+cM
         onHizXuUfh5eSd/RFsE2xbLgYBO/AeeXRNIkzyaUfwPeiOK7A11meq+q1mENOQVLdbmP
         qV2eMecHXm9NB8HQl9RWbWdAUVwLXSaVFWpezTCNRgJ7j+XHEQV88jdXuH2guGqLEeQY
         Dmpgas+n6CF9WIJHVo+oRagQ/F7OrVdm4SSFz9MH4Mnz7wu9v+qhXBkrzD9mrgQWAkr0
         INPHrD7KFgsWTder3kWhm+wyJEEGOd8p4rhkE+/xRkHlKoVQqo6rAjYFXFU04NmbTpnr
         eMag==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1797179153; x=1797783953; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=iKO0xDpA8hTxrWGnwPSgDsM5NBi77rwFuWD9uNL7N5Y=;
        b=hZ8wIkyz4wCOdWOpyq881X7oUx1rYmxmeQVBDK20dyurb2pZc9sJ2mtMl1w1lHbHLW
         S+NN5emyRgxle9/d4UIG3K6VCrB8FDeTHCPFwCofGoLAhNtKVKYhP1j0xcYl9/HZXsYZ
         Bs0etbHYr4b5++BTEO2ml4hSOf/rD4spgN+OqPWSH2s1MNwUDBqgrOJyPAdTgbHmysLU
         0B0D/XI1heviyJWbhZrZHLyckIOf/etJsXLgCsCG05rtmTx0C06W3hsTOgWyTfAUXcW5
         Lm6KCfy2CMCOpYbT9FYYtE6BboPxABOAvhBl1Zrh1GlMY+LAKHsLl85+J+55VMpUg2b/
         jhfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797179153; x=1797783953;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iKO0xDpA8hTxrWGnwPSgDsM5NBi77rwFuWD9uNL7N5Y=;
        b=mwfoS7Ur818VMkKxpuEnYobJ18r+w5vhGKqZyYRzeuXuWVKnri+NxsZc8CSugjnzSg
         ZWd4WaigmT2ZOKBqMKCWvosWVvlDSb0noMVE4HEs79T5P2WaSeWpwqSk8H006JyUKPfK
         xRNNGB9JQk1gtoeIvCJCT32g42cu+fJKkNUzEffW3aGh4vkc6fkSkwpxVIpZ8QDYvFle
         hZqXBcHbW0EfrnZFo5pxOTvRa5HdfxMsxfWAMKCsgoEyksU9VHdqFflNtAAJFRF9p6QW
         q8Kbcur+kNzxDkPeEEv/u8lVHIdwTGDb6dMrsWtchcmJoEMPWEhGvj8NXglw1Socve98
         m7Eg==
X-Forwarded-Encrypted: i=1; AL+hErGCfcrLZ+bKCPYWmkekQfTsqOvTMubQXv+sWRx3P/UNnUdxaXNBDL69nuXhwsft/H8JBrF+hv7/@lists.infradead.org
X-Gm-Message-State: AB4q+uEMHbotKabtcciY2JZ4lrq83Ro3BLDwmlV6OqMMUilLsRCUp+To
	eh0zxiJubXuM8sjVOA1jH0rEE8rC4ZxS7ZzSr+uPiffdECvfySxImEQiHUnsAS3Qz/uuSGj/bRe
	5YS4SPqwu8+17VlUkmoeSIbfUpeZer6OR4PSLfRyuRQ==
X-Gm-Gg: AZFdTZdMNP88Zlfwndbb6PMrtRA6AFehyDB36YHh0LT6563OUwq0E4qtNl+hvgD3j5e
	o8HKwS7PiIKTxTL/L471VkCcbbI6ZtA66FqxCk2skZJdaKKjNw4JNu4rWgiu1FUBogWbKK+OHeP
	aF/j3oKTpIC1ifsHrhLtC2ebcZkaaEVQ3O6dgDs1yX2BjpNfg/V9LwrahVPj6o+z4RDigAlU0+1
	aNvKxTtF38A3LnE2YpR19FMcAQdVEo/9zwCkQkP7+PJvswDUR2HQOthLW/yDozLWNoxhQTj/PbI
	VSKHJosTmeKUtLINfoGFNd/6ihbIKsIHsMldlmOKKUU3ixrhY4sc1GpiKH7Cxlk9BSjTvWaU16W
	jb0VBaFI/90UwXP4HTE6qQ4UDX1twOXLSdSK5erU/07dJhx447FU6P8Tf6dk76vPVsHWlGTqk2E
	+lFKV5RpRKNtm52DPJ+VfofqqPHikBSnmJvgLxL+qkoiFYqQ/cvM5eHLEPI0bs/XSeUCuwQmIPD
	dHMAg==
X-Received: by 2002:a05:6000:4b10:b0:4d0:ceb6:cbc1 with SMTP id
 ffacd0b85a97d-4e4e6c7ff66mr7789480f8f.14.1797179152283; Sun, 13 Dec 2026
 08:25:52 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261103094415.3007814-1-liutong@iscas.ac.cn> <ed4015c1beede6efeb899735ce1006cd51ab7269.camel@126.com>
 <20261112091316.4067761-1-liutong@iscas.ac.cn> <DMTB82JMZZAU.33S91ICSKQJA@linux.spacemit.com>
In-Reply-To: <DMTB82JMZZAU.33S91ICSKQJA@linux.spacemit.com>
From: Anup Patel <anup@brainfault.org>
Date: Sun, 13 Dec 2026 21:55:41 +0530
X-Gm-Features: Aa3M54po6p6uRx16q-6WHVcT2_u8SjuuSkA5tF3zwaEN4MLd-HxjU0qLq3ILPEw
Message-ID: <CAAhSdy0Rf3fEs1Ha4Ldnhavn_KYFQbL1FLR=9XZf_E_jan1fWw@mail.gmail.com>
Subject: Re: [PATCH] platform: generic: spacemit: k3: deny S-mode access to
 the reset vectors
To: Troy Mitchell <troy.mitchell@linux.spacemit.com>
Cc: liutong <liutong@iscas.ac.cn>, opensbi@lists.infradead.org, 
	Xiang W <wxjstz@126.com>, gaohan@iscas.ac.cn, xianbin.zhu@linux.spacemit.com
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_082555_299237_CDC7921D 
X-CRM114-Status: GOOD (  34.45  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-4.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVGh1LCBOb3YgMTIsIDIwMjYgYXQgODoxMuKAr1BNIFRyb3kgTWl0Y2hlbGwKPHRyb3kubWl0
Y2hlbGxAbGludXguc3BhY2VtaXQuY29tPiB3cm90ZToKPgo+IE9uIFRodSBOb3YgMTIsIDIwMjYg
YXQgOToxMyBBTSBHTVQsIGxpdXRvbmcgd3JvdGU6Cj4gPiBPbiBUaHUsIDEyIE5vdiAyMDI2IDA3
OjU5OjMyICswMDAwLCBYaWFuZyBXIHdyb3RlOgo+ID4+IFRoZSBQTVAgZ3JhbnVsYXJpdHkgb24g
SzMgaXMgNCBLaUIsIHNvIGEgbWFwcGluZyBzaXplIHNtYWxsZXIgdGhhbgo+ID4+IHRoYXQgd2ls
bCBiZSBpZ25vcmVkLgo+ID4+Cj4gPj4gQ291bGQgeW91IGNsYXJpZnkgaG93IHRoaXMgY2FzZSBz
aG91bGQgYmUgaGFuZGxlZD8KPiA+Cj4gPiBUaGFua3MsIGFuZCB0aGFua3MgdG8gSGFuIEdhbyBm
b3IgcHV0dGluZyBpdCBvbiBoYXJkd2FyZS4gWW91IGFyZQo+ID4gcmlnaHQuCj4gPgo+ID4gVGhl
IHJlZ2lvbiBvcmRlciBjb21lcyBvdXQgb2Ygc2JpX2RvbWFpbl9tZW1yZWdpb25faW5pdCgpIHdp
dGhvdXQKPiA+IHJlZmVyZW5jZSB0byB0aGUgUE1QIGdyYW51bGFyaXR5LCBhbmQgYm90aCBwcm90
ZWN0aW9uIGJhY2tlbmRzIHRoZW4KPiA+IGRyb3AgYSByZWdpb24gd2hvc2Ugb3JkZXIgaXMgYmVs
b3cgaXQ6Cj4gPgo+ID4gICAgICAgaWYgKHBtcF9sb2cyZ3JhbiA8PSByZWctPm9yZGVyICYmIHBt
cF9hZGRyIDwgcG1wX2FkZHJfbWF4KQo+ID4gICAgICAgICAgICAgICAuLi5wcm9ncmFtIHRoZSBl
bnRyeS4uLgo+ID4gICAgICAgZWxzZQo+ID4gICAgICAgICAgICAgICBzYmlfcHJpbnRmKCJDYW4g
bm90IGNvbmZpZ3VyZSBwbXAgZm9yIGRvbWFpbiAlcyAuLi4KPiA+Cj4gPiAobGliL3NiaS9zYmlf
aGFydF9wbXAuYzoyMDkgYW5kIDozOTApLiBTbyB3aXRoIGEgNCBLaUIgZ3JhbnVsYXJpdHkgdGhl
Cj4gPiAxIEtpQiByZWdpb24gaW4gbXkgcGF0Y2ggaXMgbmV2ZXIgcHJvZ3JhbW1lZCBhbmQgdGhl
IGZpcm13YXJlIGJvb3RzIG9uCj4gPiB3aXRoIG9uZSBsaW5lIHByaW50ZWQuIFRoZSBwYXRjaCB3
YXMgYSBuby1vcCBvbiB5b3VyIGJvYXJkLiBJIGhhZCBvbmx5Cj4gPiB0ZXN0ZWQgb24gcWVtdSB2
aXJ0LCB3aGVyZSB0aGUgZ3JhbnVsYXJpdHkgaXMgNCBieXRlcyBhbmQgYW55IHNpemUKPiA+IHBh
c3Nlcy4KPiA+Cj4gPiBSb3VuZGluZyB1cCB0byB0aGUgcGFnZSBpcyBub3QgYSBmaXggZWl0aGVy
LCBhbmQgdGhpcyBpcyB0aGUgcGFydCBJIGhhZAo+ID4gd3JvbmcuIFRoZSBwYWdlIGF0IDB4ZDQy
ODIwMDAgYWxzbyBob2xkcyB0aGUgQVBNVSBibG9jaywgd2hpY2ggdXBzdHJlYW0KPiA+IExpbnV4
IGRyaXZlcyBkaXJlY3RseSBmcm9tIFMtbW9kZToKPiA+Cj4gPiAgICAgICBzeXNjb25fYXBtdTog
c3lzdGVtLWNvbnRyb2xsZXJAZDQyODI4MDAgewo+ID4gICAgICAgICAgICAgICBjb21wYXRpYmxl
ID0gInNwYWNlbWl0LGszLXN5c2Nvbi1hcG11IjsKPiA+ICAgICAgICAgICAgICAgcmVnID0gPDB4
MCAweGQ0MjgyODAwIDB4MCAweDQwMD47Cj4gPiAgICAgICAgICAgICAgICNjbG9jay1jZWxscyA9
IDwxPjsKPiA+ICAgICAgICAgICAgICAgI3Bvd2VyLWRvbWFpbi1jZWxscyA9IDwxPjsKPiA+ICAg
ICAgIH07Cj4gPgo+ID4gKGFyY2gvcmlzY3YvYm9vdC9kdHMvc3BhY2VtaXQvazMuZHRzaSwgd2l0
aCBkcml2ZXJzL2Nsay9zcGFjZW1pdC9jY3UtazMuYwo+ID4gYmVoaW5kIGl0KS4gRGVueWluZyBT
LW1vZGUgdGhlIHBhZ2Ugb24gaXRzIG93biB3b3VsZCB0YWtlIG91dCB0aGUgY2xvY2ssCj4gPiBy
ZXNldCBhbmQgcG93ZXIgZG9tYWluIHByb3ZpZGVyIGZvciB0aGUgd2hvbGUgYm9hcmQuCj4gPgo+
ID4gU3BhY2VNaXQncyBrMy1ici12MS4wLnkgZG9lcyBub3Qgb25seSByZWdpc3RlciB0aGUgcmVn
aW9uLiBJdCBhbHNvCj4gPiBpbnN0YWxscyBlbXVsYXRlX2xvYWQgYW5kIGVtdWxhdGVfc3RvcmUs
IHdoaWNoIHRyYW5zbGF0ZSB0aGUgZmF1bHRpbmcKPiA+IFMtbW9kZSBhZGRyZXNzIGFuZCBwZXJm
b3JtIHRoZSBhY2Nlc3MgaW4gTS1tb2RlLCBleGNlcHQgZm9yIGFuCj4gPiBtX29ubHlfcmFuZ2Vz
IGxpc3QgdGhhdCBpdCByZWZ1c2VzIHRvIGVtdWxhdGUgLSBhbmQgdGhhdCBsaXN0IGlzIGV4YWN0
bHkKPiA+IHRoZSBmb3VyIFJWQkFERFIgcGFpcnMgcGx1cyB0aGUgUE1VIENBUCBhbmQgQ1ggaWRs
ZSBhbmQgd2FrZXVwCj4gPiByZWdpc3RlcnMuIFRoZSBjb21tZW50IG9uIHRoZSBiYXJyaWVycyBp
biB0aGF0IGVtdWxhdG9yIG5hbWVzIHRoZSBrZXJuZWwKPiA+IENDVSBkcml2ZXIncyByZWNhbGNf
cmF0ZSBsb29wLCBzbyB0aGUgUy1tb2RlIHRyYWZmaWMgaXMgZXhwZWN0ZWQgdGhlcmUgYnkKPiA+
IGRlc2lnbi4gVXBzdHJlYW0gYWxyZWFkeSBoYXMgdGhlIGhvb2tzIGZvciB0aGF0Cj4gPiAoc2Jp
X3BsYXRmb3JtX29wZXJhdGlvbnMuZW11bGF0ZV9sb2FkIGFuZCBlbXVsYXRlX3N0b3JlKSwgYWx0
aG91Z2ggbm8KPiA+IGluLXRyZWUgcGxhdGZvcm0gdXNlcyB0aGVtIHlldC4KPiA+Cj4gPiBUaGF0
IHR3byBwYXJ0IHNoYXBlIGlzIHdoYXQgbWFrZXMgdGhlIHByb3RlY3Rpb24gc2FmZSBvbiB0aGF0
IGJyYW5jaCwKPiA+IGFuZCBteSBwYXRjaCBjYXJyaWVkIG92ZXIgb25seSB0aGUgZmlyc3QgcGFy
dC4gSSBhbSBkcm9wcGluZyBpdCByYXRoZXIKPiA+IHRoYW4gc2VuZGluZyBhIHYyIHRoYXQgd291
bGQgYnJlYWsgY2xvY2tzLgo+ID4KPiA+IFRyb3ksIFhpYW5iaW46IHdvdWxkIHlvdSBiZSBpbnRl
cmVzdGVkIGluIHVwc3RyZWFtaW5nIHRoYXQgcHJvdGVjdGlvbgo+ID4gZnJvbSBrMy1ici12MS4w
Lnk/Cj4KPiBZZXMsIEknZCBiZSBoYXBweSB0byB0YWtlIHRoaXMgb3Zlci4KPgo+IEFudXAgYW5k
IFhpYW5nLCB3b3VsZCB5b3UgYmUgb3BlbiB0byB0aGlzIGFwcHJvYWNoICh1c2luZyBlbXVsYXRl
X2xvYWQgb3IKPiBlbXVsYXRlX3N0b3JlIGZvciB0aGUgc2hhcmVkIHBhZ2UpPyBJZiBzbywgSSBj
YW4gc2VuZCBvdXQgYW4gUkZDIGZpcnN0Cj4gdG8gZ2V0IHlvdXIgZmVlZGJhY2suCgpEb2luZyBl
bXVsYXRlX2xvYWQoKSAvIGVtdWxhdGVfc3RvcmUoKSB1cG9uIGFjY2VzcyBmYXVsdHMgd2lsbCBy
ZXF1aXJlCmEgcGFnZSB0YWJsZSB3YWtlciBpbiBPcGVuU0JJIHRvIHRyYW5zbGF0ZSBhY2Nlc3Mg
ZmF1bHQgVkFzIHRvIFBBcy4gVGhlCnBhZ2UgdGFibGUgd2FrZXIgY2FuIGdldCBjb21wbGljYXRl
ZCBjb25zaWRlcmluZyBwYWdlIHRhYmxlcyBhcmUgdXNlZApieSBtdWx0aXBsZSBDUFVzIGluLXBh
cmFsbGVsLiBBbHNvLCBrZWVwIGluIG1pbmQgdGhhdCwgbnVtYmVyIG9mIFBNUApyZWdpb25zIGFy
ZSBnZW5lcmFsbHkgbGltaXRlZCBvbiBhbnkgcGxhdGZvcm0gc28gaWYgd2Ugc3RhcnQgdXNpbmcg
UE1QCnJlZ2lvbnMgZm9yIGFjY2VzcyBmYXVsdCBiYXNlZCB0cmFwLW4tZW11bGF0aW9uIHRoZW4g
aXQgd2lsbCBwdXQgZnVydGhlcgpwcmVzdXJlIG9uIGF2YWlsYWJsZSBQTVAgcmVnaW9ucy4KCkFu
IGFsdGVybmF0ZSBhcHByb2FjaCBpcyB0byB1c2UgU0JJIGNhbGxzIGZyb20gTGludXggdG8gYWNj
ZXNzIGRldmljZXMKd2hpY2ggYXJlIG5vdCBkaXJlY3RseSBhY2Nlc3NpYmxlIHRvIFMtbW9kZS4g
VGhpcyByZXF1aXJlcyBhIFJQTUkgc2VydmljZQpncm91cCB3aGljaCBjYW4gYmUgYWNjZXNzZWQg
dmlhIFNCSSBNUFhZIGV4dGVuc2lvbi4gVGhlIFJQTUkgc2VydmljZQpncm91cCBhbHNvIGFsbG93
cyBwbGF0Zm9ybSBtaWNyb2NvbnRyb2xsZXJzIHRvIGV4cG9zZSBmaXJtd2FyZS1iYWNrZWQKZGV2
aWNlcyBvdmVyIFJQTUkgdHJhbnNwb3J0IHRvIE0tbW9kZSBvciBTLW1vZGUuIFdlIChRdWFsY29t
bSkgd2lsbApiZSBzb29uIHByb3Bvc2luZyBzb21ldGhpbmcgYWxvbmcgdGhlc2UgbGluZXMgaW4g
dGhlIFJQTUkgVEcgc28gc3RheQp0dW5lZC4KClJlZ2FyZHMsCkFudXAKCi0tIApvcGVuc2JpIG1h
aWxpbmcgbGlzdApvcGVuc2JpQGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJh
ZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9vcGVuc2JpCg==
