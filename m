Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A1FA606A31F
	for <opensbi@archiver.kernel.org>; Wed, 30 Dec 2026 12:09:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oOE9AiVz;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=aFzYrdVO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ATlBLy/IZ8Yae80hUOU2vNfwTBNotYKDJt6kKQ4/F8Y=; b=oOE9AiVzBdpnBmi1HkiGGSUrAs
	SYI1YT2/fXyKfsl+rOCP5l0kGesYgRQW4b+n72tOHZxi5qsECxcXf+kWyKPx19wl7GXtg3r46ztlZ
	14bGzV+sH16aSvjkoKBf4VQD6NahVMU0vlj1+jSpnN6C4DEmrOikj1mF4zBCqrGQ4pKMunO+DxYVX
	CiXLjmxbI3NAVnyiTmt5p0YuCbtHmJfepMXgoa8V8vafOge+pmdEu9TfgksM4HyOQIazvlUsvnsZK
	n0WT5W6xIXKWGDIIC5EiCU3MwS8C2aB/VHsRNzELRp39fvQekXzaIrHbjy/22gQ6mWFFVF9yVEv5c
	JClo4R6A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xisUJ-00000005Z56-2Bck;
	Wed, 30 Dec 2026 12:09:03 +0000
Received: from mail-wr1-x432.google.com ([2a00:1450:4864:20::432])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xisUG-00000005Z4I-1zfO
	for opensbi@lists.infradead.org;
	Wed, 30 Dec 2026 12:09:01 +0000
Received: by mail-wr1-x432.google.com with SMTP id ffacd0b85a97d-4f154008758so3522548f8f.0
        for <opensbi@lists.infradead.org>; Wed, 30 Dec 2026 04:08:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798632538; cv=none;
        d=google.com; s=arc-20260327;
        b=b3Txob9X8jN0Dla3zyxpy7+IQHN+OXjqRsYdEkSPU5t9EolBoMxtEDcHt0cv6aveXP
         lJBgMNxgzV7Cvp48TEG3RyogOPc1TYAMMGBAnAFmgAIEDicuC3PxNHZ2wdZmmDdr0uiP
         dGkuJeV0wHb1Zgn6sm6kZxmP4k6vVPmEBRPWu0iSeK0NwnP8jKS7mY/MiR7O14PLDgpE
         zYSXbOWBB5/BB9GhE2J7l07pLNhum16bP3uIIdLv8W7VlkiWa1N2+qeyL5rI+UT9PAlp
         UbRJ6KhADDaafGDEuTb9GZwAgWbm+8iFXs+5S1JLsRHetLXpI1KfVRvJZDgm7PPw4ubR
         2tIA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=FYjCVsKLdbbcOIyQ8WZ49boc6jjIpbabQjrWyyh3RY0=;
        fh=MdmvXSUFENyCa9IM0o2OrD48qc7mts4Xf6MuVA5kyZ4=;
        b=AE6pgiycs8AsPcxLQu2Xzy2ZI/1OyQMiiQ6Ym2Mzdh274SMtLp/oeykrYPBuXIWkkx
         DB0wYA0Lk/JQNXKJ39zm03ZQmmNiS9vhGVWgdYoKixFhQvwyXqdlH5ZKQY+pAHvPd5yy
         Vf7otHt0W2l3Fb4zb64EhU6nC6HfCGt8yL0TGCc06YfFgClzS+7mYoYsB0gapIhcGxIv
         AdWJNYv9hPg12m/MHhwwcfBbZwFdaPS/5SSIRcB8+MCYmpdPlVRFWx7W0tqzXcXyoGgP
         QnKN+U4wVpRcKniRQzNELih9tt5me8a+DV1dmlISnGMehIRKpWBWWg6d41FUPHP4vv7i
         T7Hw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1798632538; x=1799237338; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FYjCVsKLdbbcOIyQ8WZ49boc6jjIpbabQjrWyyh3RY0=;
        b=aFzYrdVOqvFWAFsGE760JqxtkQsIoiZFnXg7kXgroVvd8HhHwCen0A04REwpLiOYLY
         EbyxktW4PkmnmPQMLMCTKfB1Q8VcYpVL1Wuoc4GHap97kKoUcpNpvm/vJusxIP5P6Qpr
         oounGa/TwvqNCKMhmJRTXnN5VVDWdqQbOBMMAimUvvLflePjguAijk4GUPmzOch36CCM
         gapH90IYOwlBJsbAkEaf/uesO6Kb7fe8WXpv30P55kJcuqQF8xjF76XBAGDqB2vtYJry
         QtqSfAE1/Rqxcqo3ZVOS1iJOdGOxZjGNNGYTueNguPbNWUNUBZa1+3dk+X6r0UhXUi9n
         CMdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798632538; x=1799237338;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FYjCVsKLdbbcOIyQ8WZ49boc6jjIpbabQjrWyyh3RY0=;
        b=mJubJYUipvpszr8xa8nrdznEzyPxSxlqd0Ql4/fWSyGRrFS6Km0UNTSGSB0c6Ona5E
         xucCCYMdbsdNgoqSoLDbEhtLj+eMOf+mOg7joI6xB2t7gFiK1+zk3sMuMxPNPpoUyxPw
         /nHiDaGvPpqGGuEk9brX20nNrj1GghjlhtstVoVmmfPB5j908PGKNHa/6pzIDQV1LVd2
         wZYe89OI2ZIrXt5VHHynpsLhtgTE+2+Dc4VxnKeR3sVnrz3yzyLt+19BKNtSqE55v3lG
         mo5gdP5e2x1sCebVx3UFG3lVkfuB59af2sJCupd4sbYnyFj43oGh+hhgrJAWQnk5QeOk
         YbIg==
X-Gm-Message-State: AB4q+uFiokL6yeKo4VI1zwFEBqDfolk/YmYrXu6ydM9SHDJedZBYLdny
	qtbTWei9eQt5ZaXjsUusWV1NDtYdpwlp2uZY3A6uB+re1Ge1OCwWWlk/wy5h0DoT+w3sorrFNvm
	1nJmKqOww7MCksWDgiaUaEjuaE1oVrbxpR4Ii0umbTfxAH9Tvra/2Kw4=
X-Gm-Gg: AZFdTZfURX6RwOcDNhluptZNnnL8eNgyE7ABhFKpDgw68KhiNh8GJpVnYs6WHAEwrHf
	dgKf7Hmadj5rKZ4lzRwn38wpdjbwryscPbE6mgG34ML74PqBJJH9bSUzDHErEvOIj8OE2DPPKF9
	Lpvqc4GGCjAq88i0pNuSWi1ntYKi2BChyTl0TUIwC8Gl40ng7tuMDdgRyOHO44t9/LnjRfxyoZk
	wRN6lcTWoOXr8YCmqr3cQUGNdG4nR03rLk0/wlW3Mc/a7pUE84ersFuNLe7DSJFd62r6zS6kynl
	WKPCKeTG9vCc6Tih7+k9fuLm5Ssk3CQuwZ+ULz0AgD1sqz030ajOFngETRgz5fG/L2UybULTAQD
	RHaWF/F/NTETsKS3acm1NjoJKZ4cmreTiIFShUio55HVDQn+XgvL1cmkyc3Ik7laIPB2D0J/Al5
	nPqK2UXVA+D4DPf0IxY4gstCpnEvnM4onGMRtJp+bpflxDTSfg72e8MYPQGi0EVmKCCWt06zH/C
	C2bYXpDmGijOhpofkFQC4coaMg=
X-Received: by 2002:a05:6000:144b:b0:4f1:53b3:7130 with SMTP id
 ffacd0b85a97d-4f153b373a8mr28970471f8f.41.1798632538507; Wed, 30 Dec 2026
 04:08:58 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261230073846.3160259-1-rahul.pathak@oss.qualcomm.com>
In-Reply-To: <20261230073846.3160259-1-rahul.pathak@oss.qualcomm.com>
From: Anup Patel <anup@brainfault.org>
Date: Wed, 30 Dec 2026 17:38:47 +0530
X-Gm-Features: Aa3M54ocArQN8etBOgLEqaFlm0gijDKVbivsrsAptGOay881KYZQX2qo-hjFIT4
Message-ID: <CAAhSdy2RHafgYkk33w1QJn64VWOKr80bO42j63DGocY01WXfyQ@mail.gmail.com>
Subject: Re: [PATCH] lib: mpxy: Fix the mpxy timeout attributes unit
To: Rahul Pathak <rahul.pathak@oss.qualcomm.com>
Cc: opensbi@lists.infradead.org, rahul@summations.net
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_040900_533738_5CE24761 
X-CRM114-Status: GOOD (  17.78  )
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
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gV2VkLCBEZWMgMzAsIDIwMjYgYXQgMTowOeKAr1BNIFJhaHVsIFBhdGhhawo8cmFodWwucGF0
aGFrQG9zcy5xdWFsY29tbS5jb20+IHdyb3RlOgo+Cj4gVGhlIG1weHkgY2hhbm5lbCBhdHRyaWJ1
dGVzIG1zZ19zZW5kX3RpbWVvdXQgYW5kCj4gbXNnX2NvbXBsZXRpb25fdGltZW91dCBhcmUgaW4g
bWljcm9zZWNvbmRzIGFzIHBlciB0aGUKPiBTQkkgc3BlYy4gQnV0IHRoZSBNUFhZIFJQTUkgZHJp
dmVyIHNldHMgdGhlc2UgdmFsdWVzIGluCj4gbWlsbGlzZWNvbmRzIHdoaWNoIGlzIGluY29ycmVj
dC4KPgo+IENvbnZlcnQgdGhlIHRpbWVvdXQgdmFsdWVzIGluIG1pbGxpc2Vjb25kcyB0byBtaWNy
b3NlY29uZHMKPiBiZWZvcmUgc2V0dGluZyB0aGVtIGFzIE1QWFkgY2hhbm5lbCBhdHRyaWJ1dGVz
Lgo+Cj4gRml4ZXM6IGM1YThiMTVlMzk4YSAoImxpYjogdXRpbHMvbXB4eTogQWRkIFJQTUkgY2xp
ZW50IGRyaXZlciBmb3IgTVBYWSIpCj4gU2lnbmVkLW9mZi1ieTogUmFodWwgUGF0aGFrIDxyYWh1
bC5wYXRoYWtAb3NzLnF1YWxjb21tLmNvbT4KCkxHVE0uCgpSZXZpZXdlZC1ieTogQW51cCBQYXRl
bCA8YW51cEBicmFpbmZhdWx0Lm9yZz4KCkFwcGxpZWQgdGhpcyBwYXRjaCB0byB0aGUgcmlzY3Yv
b3BlbnNiaSByZXBvLgoKVGhhbmtzLApBbnVwCgoKPiAtLS0KPiAgbGliL3V0aWxzL21weHkvZmR0
X21weHlfcnBtaS5jIHwgNiArKystLS0KPiAgMSBmaWxlIGNoYW5nZWQsIDMgaW5zZXJ0aW9ucygr
KSwgMyBkZWxldGlvbnMoLSkKPgo+IGRpZmYgLS1naXQgYS9saWIvdXRpbHMvbXB4eS9mZHRfbXB4
eV9ycG1pLmMgYi9saWIvdXRpbHMvbXB4eS9mZHRfbXB4eV9ycG1pLmMKPiBpbmRleCA3ZWUxMzBi
NGEzZGUuLjZhOTZlYWI4ZWRlMSAxMDA2NDQKPiAtLS0gYS9saWIvdXRpbHMvbXB4eS9mZHRfbXB4
eV9ycG1pLmMKPiArKysgYi9saWIvdXRpbHMvbXB4eS9mZHRfbXB4eV9ycG1pLmMKPiBAQCAtMzU3
LDExICszNTcsMTEgQEAgc3RhdGljIGludCBfX21weHlfcnBtaV9pbml0KGNvbnN0IHN0cnVjdCBt
cHh5X3JwbWlfZGF0YSAqZGF0YSwKPiAgICAgICAgICAqLwo+ICAgICAgICAgcm1iLT5jaGFubmVs
LmF0dHJzLm1zZ19kYXRhX21heGxlbiA9IG1heF9kYXRhX2xlbjsKPiAgICAgICAgIC8qCj4gLSAg
ICAgICAgKiBSUE1JIG1lc3NhZ2Ugc2VuZCB0aW1lb3V0KG1pbGxpc2Vjb25kcykKPiArICAgICAg
ICAqIFJQTUkgbWVzc2FnZSBzZW5kIHRpbWVvdXQoTVBYWSBhdHRyaWJ1dGUgaW4gbWljcm9zZWNv
bmRzKQo+ICAgICAgICAgICogc2FtZSBmb3IgYWxsIHNlcnZpY2UgZ3JvdXBzCj4gICAgICAgICAg
Ki8KPiAtICAgICAgIHJtYi0+Y2hhbm5lbC5hdHRycy5tc2dfc2VuZF90aW1lb3V0ID0gdHhfdG91
dDsKPiAtICAgICAgIHJtYi0+Y2hhbm5lbC5hdHRycy5tc2dfY29tcGxldGlvbl90aW1lb3V0ID0g
dHhfdG91dCArIHJ4X3RvdXQ7Cj4gKyAgICAgICBybWItPmNoYW5uZWwuYXR0cnMubXNnX3NlbmRf
dGltZW91dCA9IHR4X3RvdXQgKiAxMDAwOwo+ICsgICAgICAgcm1iLT5jaGFubmVsLmF0dHJzLm1z
Z19jb21wbGV0aW9uX3RpbWVvdXQgPSAodHhfdG91dCArIHJ4X3RvdXQpICogMTAwMDsKPgo+ICAg
ICAgICAgLyogUlBNSSBzZXJ2aWNlIGdyb3VwIGF0dHJpYnV0ZXMgKi8KPiAgICAgICAgIHJtYi0+
bXNncHJvdF9hdHRycy5zZXJ2aWNlZ3JwX2lkID0gZGF0YS0+c2VydmljZWdycF9pZDsKPiAtLQo+
IDIuNTMuMAo+Cj4KPiAtLQo+IG9wZW5zYmkgbWFpbGluZyBsaXN0Cj4gb3BlbnNiaUBsaXN0cy5p
bmZyYWRlYWQub3JnCj4gaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5m
by9vcGVuc2JpCgotLSAKb3BlbnNiaSBtYWlsaW5nIGxpc3QKb3BlbnNiaUBsaXN0cy5pbmZyYWRl
YWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vb3BlbnNi
aQo=
