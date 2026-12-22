Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02A7E606A31A
	for <opensbi@archiver.kernel.org>; Tue, 22 Dec 2026 04:49:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZXwBRbwE;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=QTvAGI8B
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=tLnhmEIE/sKYp/qk3qzOVR0iYvSsczQdCBOacg8vBuU=; b=ZXwBRbwE+Wc72LKQYJLeQ5BuFg
	i4jk1kLG/5Uww4HYKSgRRkYG6bD36eQ5wIrwzXEmUFOokeIQe9+Kf8k6DPiKGo+iHgayv1gAbO13N
	VYE24NUslp1EkXFx7BtDrgotumdXTOwCdYEjzhpXfiMSRfXPAGqbkTUyjtm+NoGpIOf0F7+FV87A4
	QSnifuHr4RmtJGHqlpOdx+Hi0QZhGNdWkb3p8rnxQjmG7+FO/ybHypAmUQjU4C7NSqf51QDVi9o87
	tLEMNtE4UaVotRBi0trPWP/+MDFWpXKE97R7Imx0xVV13fGcxlUaSTpuD9LfSNbb8OySJnfpXeg7x
	X0zqAn8w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfron-00000009hEN-2P5N;
	Tue, 22 Dec 2026 04:49:45 +0000
Received: from mail-wr1-x431.google.com ([2a00:1450:4864:20::431])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfrok-00000009hDM-45dA
	for opensbi@lists.infradead.org;
	Tue, 22 Dec 2026 04:49:44 +0000
Received: by mail-wr1-x431.google.com with SMTP id ffacd0b85a97d-4ef97ca265dso141752f8f.3
        for <opensbi@lists.infradead.org>; Mon, 21 Dec 2026 20:49:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797914981; cv=none;
        d=google.com; s=arc-20260327;
        b=U8PQawgX9pY5Bzd1xriHBBiHO8ROFAvlpxSZ6CXL9l65qrGkOT6ilJV33uPgi3HgjR
         U2ftb2Uu1MCab5hMgpA+8Z2QDqZNgW1b8kbh4wHWMo8g/aReUxly56u7Q99i//I8AHNj
         somgf2235VKP+OSnVgZwgZ1qNBiEXcNvccWlcpC+H/hKDs5TN3tZMrGTFIs5t33wl+Gd
         bdgMo9w3ZbvGjd8BMlYw/VD+ohoAy1Y/LQSPqwG33rFUqMjrHMRmvmKr+RyFQ46weuQx
         ZjmiS7ijBngJcyKpX7cEjmladhi0QJ0PCs9/9ttxHBdUQGjHgVJG3txXKvqjNa6lymdi
         uA+A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Q5dbBhFaGVFfcQboRdeni9fWwf8rUi+PVnk3MZy2V+Y=;
        fh=MdmvXSUFENyCa9IM0o2OrD48qc7mts4Xf6MuVA5kyZ4=;
        b=T8eoa5mYqSkfV6Ia1hl6+fgLUbAxztlV+WSd7KRgIsVpIf3Xz3LVcLBR0W82bkhUHF
         BFlbE+8l/r7/QgzyNqfhsGIRswmsniwkjRcisOox1MbTya7txA/3RZ6wzq9HJGNv5rSq
         oB15ViU5jPoiqaouCEy1lmsb3KdpoaQS0ihUlUUEXfdVDnoqLRrHEc7/jB6Tzgj63TNg
         XyyEPfOcoPSJZRaqHkReGFFuL7rCdTV0/VN30Fg4+ypETd1X0fw9D0PW9FGvNZ93BFPX
         JEw4hpQUo1zzj9oBsHJwOvBhyX1GJVKB8APFrfP0QEffRTAI5t3ZXcZ4BEN2b5fkcr3p
         /EQg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1797914981; x=1798519781; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Q5dbBhFaGVFfcQboRdeni9fWwf8rUi+PVnk3MZy2V+Y=;
        b=QTvAGI8BnmCOO7bwt2VWL0HU4+wgjC9HYlCB3b076MC/3hjUE3xAO0AbFE1QCqdoK8
         FTU2H2PmeMjTyJfwaqbHRx0GcH0NdtBIjzJiI8sRl4V//WLz1bRjOIlccHwUuG/xMpfT
         y7vrgge8t97U4RCnbdJRcFSCGjH5qSg12kYx8OkIPsdmPMx24hWzmJcnlXu3mRF+Z9sv
         kKwu0nGsi7puBavUzYtUc0Tk3FE1teHyN2wep3t9GvEhknBWFSeCNOVgz+cx70vDYL4q
         Dq83DHwjoRSG4jkuXbXBsCN3tGU8g9guGbAph4UGu5XYFYhiVzeqxflZEdZYe+iBEA0I
         AQEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797914981; x=1798519781;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Q5dbBhFaGVFfcQboRdeni9fWwf8rUi+PVnk3MZy2V+Y=;
        b=20b1BIGjz7JVXB5eVHWP07XTMq2KOgD99Z5mGjD0w7bCNiQddAGOZxjn7EXqPM50AC
         fjRk6jDiVRZ6SK2l/dDde+2fEWTa40au+XKW/3lmtx/7iBJvhtUEX2KlkOkmZTCpQPP4
         Q544Yxou+lRCwNIG7297zYM66EhnUAOf0YK0NJHOtbH1ySftNOcdvOgEJJmU9B8lb+u4
         p+m3PNrk3snd6PoY5fg946k/i/RNGsP+/Fp3KM3rDmUcd4xcyPEKLrIBiyMAVRAFANfp
         doYxrL8zY5EVPqym0+m650nkC4EnhY0CK2dDH7x2qE4SwzF7yHc4cRHYNa5t7SUIL7ad
         3QTQ==
X-Gm-Message-State: AB4q+uEhm6qrZB5IYogrEOqK3aF337PJULaCztUJZSaJVrzig9M063YT
	yP4+Bc7rEfrCOKCZnLp45AcH1dwIiZKB1p5fDKPvIVEn58fh1SZjJmJwEwQGgjLYYB9wkUeQ1m1
	CTcH8Ge4oyVYA3rCVvKVeP417XekC1BLKpBc2NbOTDg==
X-Gm-Gg: AZFdTZfqUtTBturZm1uKgnANFiHj+mhy7S9aGDDwz7SbSECOs5L1qPnPzJU3TwV9Xye
	9ZeGDIEZ2NiJv62x0lBFv29Wz9w8UsPwtOQfDh62ULUEGI+UySfRFIDRLX0U89Iu6ROtov55Zzp
	Z66vUEbL7NAonc1NQusCAUB0CTV8dCvtJ8UNDIs3Bcim1sV7tbd22wnl6yr5KGVo8NZ3Re3MegD
	Jv/zOtkqZDfDq0j/UCFskHzHSWXe362Z/V6vdOmQH/qCe9JaJunt6DkoEe303qIOmbwW+zjpeoh
	fOkYlSiVqmkaD5B3pgfOfQjZHvTdWyeI4W0ld1Rf2cLg1WRXCEXYoWp/zkmzd0BGOrTp6GlHxHa
	7TWnUCl/1meuynr4BRccfrqMGyZhOS9IGqhiOT2Zp+Gc5DWxC3F3SvBFEiXTF43l2Mr6sF9pPv4
	arr/O4nrbsTET+WGoTIZI2aUYaSthEjweH/eGI2vdhCdA6KhLc7UQNXTRybcUXvBypQRVy4itdG
	vOSDQ==
X-Received: by 2002:a5d:5345:0:b0:4ef:8e1d:4cda with SMTP id
 ffacd0b85a97d-4f00e1e65efmr743249f8f.51.1797914981121; Mon, 21 Dec 2026
 20:49:41 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261217162749.1391158-1-rahul.pathak@oss.qualcomm.com> <20261217162749.1391158-2-rahul.pathak@oss.qualcomm.com>
In-Reply-To: <20261217162749.1391158-2-rahul.pathak@oss.qualcomm.com>
From: Anup Patel <anup@brainfault.org>
Date: Tue, 22 Dec 2026 10:19:29 +0530
X-Gm-Features: Aa3M54qTo1v5wOGM0U116zkZ9OC55wLCpkqMr65bm3DRrcZT9WARcsVk3ZB4l_M
Message-ID: <CAAhSdy0FMs4HwO5RuPkO2irXQgNNf475P3d1wYQX8_5=a_Y=Hg@mail.gmail.com>
Subject: Re: [PATCH v2 2/3] lib: sbi: evaluate fault_only_first once in vector
 load emulator
To: Rahul Pathak <rahul.pathak@oss.qualcomm.com>
Cc: opensbi@lists.infradead.org, rahul@summations.net
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_204943_032054_E119FF35 
X-CRM114-Status: GOOD (  18.67  )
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

T24gVGh1LCBEZWMgMTcsIDIwMjYgYXQgOTo1OOKAr1BNIFJhaHVsIFBhdGhhawo8cmFodWwucGF0
aGFrQG9zcy5xdWFsY29tbS5jb20+IHdyb3RlOgo+Cj4gVGhlIHNiaV9taXNhbGlnbmVkX3ZfbGRf
ZW11bGF0b3IgY2FsbHMKPiBJU19GQVVMVF9PTkxZX0ZJUlNUX0xPQUQoaW5zbikgZm9yIHRoZSBm
YXVsdCBpbnN0cnVjdGlvbgo+IHdoaWNoIGlzIGFsd2F5cyB0aGUgcnZhbHVlIGFuZCBuZXZlciBt
b2ZpZmllZCBieSB0aGUgZnVuY3Rpb24uCj4gVGhpcyBmdW5jdGlvbiB3aGVuIGJ1aWx0IHdpdGgg
TExWTT0xIGFuZCAtT2cgY2F1c2VzIHN0YWNrIGZyYW1lCj4gdG8gZXhjZWVkIHRoZSBsaW1pdCBv
ZiAxMDI0Lgo+Cj4gZXJyb3I6IHN0YWNrIGZyYW1lIHNpemUgKDExMzYpIGV4Y2VlZHMgbGltaXQg
KDEwMjQpIGluCj4gICAgICAgJ3NiaV9taXNhbGlnbmVkX3ZfbGRfZW11bGF0b3InIFstV2Vycm9y
LC1XZnJhbWUtbGFyZ2VyLXRoYW5dCj4gaW50IHNiaV9taXNhbGlnbmVkX3ZfbGRfZW11bGF0b3Io
dWxvbmcgaW5zbiwgc3RydWN0IHNiaV90cmFwX2NvbnRleHQgKnRjbnR4KQo+Cj4gRXZhbHVhdGUg
dGhpcyBtYWNybyBvbmNlIHRvIHJlZHVjZSB0aGUgc3RhY2sgZnJhbWUgc2l6ZS4KPgo+IEZpeGVz
OiBkYTM1NGZlZjk2ZDggKCJNYWtlZmlsZTogRW5hYmxlIHdhcm5pbmdzIGZvciBleGNlc3NpdmUg
c3RhY2sgdXNhZ2UiKQo+IFNpZ25lZC1vZmYtYnk6IFJhaHVsIFBhdGhhayA8cmFodWwucGF0aGFr
QG9zcy5xdWFsY29tbS5jb20+CgpMR1RNLgoKUmV2aWV3ZWQtYnk6IEFudXAgUGF0ZWwgPGFudXBA
YnJhaW5mYXVsdC5vcmc+CgpBcHBsaWVkIHRoaXMgcGF0Y2ggdG8gdGhlIHJpc2N2L29wZW5zYmkg
cmVwby4KClRoYW5rcywKQW51cAoKCj4gLS0tCj4gIGxpYi9zYmkvc2JpX3RyYXBfdl9sZHN0LmMg
fCA1ICsrKy0tCj4gIDEgZmlsZSBjaGFuZ2VkLCAzIGluc2VydGlvbnMoKyksIDIgZGVsZXRpb25z
KC0pCj4KPiBkaWZmIC0tZ2l0IGEvbGliL3NiaS9zYmlfdHJhcF92X2xkc3QuYyBiL2xpYi9zYmkv
c2JpX3RyYXBfdl9sZHN0LmMKPiBpbmRleCA5ZjFjMzEyYS4uYzBlNzI4MDMgMTAwNjQ0Cj4gLS0t
IGEvbGliL3NiaS9zYmlfdHJhcF92X2xkc3QuYwo+ICsrKyBiL2xpYi9zYmkvc2JpX3RyYXBfdl9s
ZHN0LmMKPiBAQCAtMTg1LDggKzE4NSw5IEBAIGludCBzYmlfbWlzYWxpZ25lZF92X2xkX2VtdWxh
dG9yKHVsb25nIGluc24sIHN0cnVjdCBzYmlfdHJhcF9jb250ZXh0ICp0Y250eCkKPiAgICAgICAg
IHVsb25nIG5mID0gR0VUX05GKGluc24pOwo+ICAgICAgICAgdWxvbmcgdmVtdWwgPSBHRVRfVkVN
VUwodmxtdWwsIHZpZXcsIHZzZXcpOwo+ICAgICAgICAgdWxvbmcgZW11bCA9IEdFVF9FTVVMKHZl
bXVsKTsKPiArICAgICAgIGJvb2wgaXNfZmF1bHRfZmlyc3Rsb2FkID0gSVNfRkFVTFRfT05MWV9G
SVJTVF9MT0FEKGluc24pOwo+Cj4gLSAgICAgICBpZiAoSVNfVU5JVF9TVFJJREVfTE9BRChpbnNu
KSB8fCBJU19GQVVMVF9PTkxZX0ZJUlNUX0xPQUQoaW5zbikpIHsKPiArICAgICAgIGlmIChJU19V
TklUX1NUUklERV9MT0FEKGluc24pIHx8IGlzX2ZhdWx0X2ZpcnN0bG9hZCkgewo+ICAgICAgICAg
ICAgICAgICBzdHJpZGUgPSBuZiAqIGxlbjsKPiAgICAgICAgIH0gZWxzZSBpZiAoSVNfV0hPTEVf
UkVHX0xPQUQoaW5zbikpIHsKPiAgICAgICAgICAgICAgICAgdmwgPSAobmYgKiB2bGVuYikgPj4g
dmlldzsKPiBAQCAtMjQxLDcgKzI0Miw3IEBAIGludCBzYmlfbWlzYWxpZ25lZF92X2xkX2VtdWxh
dG9yKHVsb25nIGluc24sIHN0cnVjdCBzYmlfdHJhcF9jb250ZXh0ICp0Y250eCkKPiAgICAgICAg
ICAgICAgICAgICAgICAgICBpZiAoIXVwdHJhcC5jYXVzZSkKPiAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgIGNvbnRpbnVlOwo+Cj4gLSAgICAgICAgICAgICAgICAgICAgICAgaWYgKElT
X0ZBVUxUX09OTFlfRklSU1RfTE9BRChpbnNuKSAmJiB2c3RhcnQgIT0gMCkgewo+ICsgICAgICAg
ICAgICAgICAgICAgICAgIGlmIChpc19mYXVsdF9maXJzdGxvYWQgJiYgdnN0YXJ0ICE9IDApIHsK
PiAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIHZsID0gdnN0YXJ0Owo+ICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgZ290byBkb25lOwo+ICAgICAgICAgICAgICAgICAgICAg
ICAgIH0KPiAtLQo+IDIuNDMuMAo+Cj4KPiAtLQo+IG9wZW5zYmkgbWFpbGluZyBsaXN0Cj4gb3Bl
bnNiaUBsaXN0cy5pbmZyYWRlYWQub3JnCj4gaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFp
bG1hbi9saXN0aW5mby9vcGVuc2JpCgotLSAKb3BlbnNiaSBtYWlsaW5nIGxpc3QKb3BlbnNiaUBs
aXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlz
dGluZm8vb3BlbnNiaQo=
