Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3276C606A31F
	for <opensbi@archiver.kernel.org>; Tue, 29 Dec 2026 03:05:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DvSyT35G;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=vKzBj8Qv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=m37Cr3D9MeEpVphXLQuEXR/pbO6vRu64vchbPJ6zVE8=; b=DvSyT35G18GkHsAxJ7w8hsp0Da
	YW1RTVyqCAVbyx9MPv8NLl1vHwGCIjVyzUc12C/hVikiTUyPo01pWAI/feuxkKkkEZvvvg42Qkpb3
	obNW2EvqUPm7/Id6+c0UioN3i067ZWxwKUgxTEOcix34DcQnUFzWd8ZlBMWcapehKTcQklt7HeGkf
	1yNvlrcG4oBZS79WWbFq+kG9BD9d6ULxdO/DIQpZioAP6XpCq5Ji3uUt4tsGVwYQfD+NMrWrJ1n32
	IZ4Dh1q8fUthQuNvUGIPnANCB3c+nIwZnu4FQWGTnV+AjyQauBBb84WSIoHbLj9tVLrLJix6kBh7u
	Qtjffj4w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiNWP-00000003Ksz-19Kx;
	Tue, 29 Dec 2026 03:05:09 +0000
Received: from mail-wm1-x334.google.com ([2a00:1450:4864:20::334])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiNWM-00000003KpX-0XjO
	for opensbi@lists.infradead.org;
	Tue, 29 Dec 2026 03:05:07 +0000
Received: by mail-wm1-x334.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so54070675e9.1
        for <opensbi@lists.infradead.org>; Mon, 28 Dec 2026 19:05:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798513504; cv=none;
        d=google.com; s=arc-20260327;
        b=errutc9Iw+GWnIZ2IZ2s2tN+o+qOIqU8pOemX3HRxbJXLHiOXF53Bep/RzVE+Nmt9D
         NeOXZ6fH1nBQebMCDekykTYIaMBjU0qlA1DaYAoY1gmDgcrIZdxPZ47VdCvRSYRHIgUQ
         Ca02hmoZsHa9iAPwXbtt23p6AwfN+CT7D/jIcG6mwaw8wUyW7YDxK+VXmEhmSprO0djH
         UZSbs70V4nULtIV1DYuNMW9voVuH43PnU+jQqevHCdrGBG9e1RLwW/UrgA3UyVY0KC/w
         A0lsE5+bXjoc4mSAEDEs0oiAoaiL38BaMC2+0B1MTxe0Zn3DXjGzD2C+I96mnvUrkE7U
         UxTA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=KJDNSGv/bl0b8eSYrV7q0mZGcDwDNYi5J66+OywholE=;
        fh=0uGD4AAnXF+1GVLdqyx9wBAXusMu/2HnLAFS7SNBEN0=;
        b=h/cnxwXQ4XQXVyMakrzgNj1P6NSUOymRmjlh5gNvqH6qb7HM15yyTXkzVd7fm8pqQ6
         ntk47q9v0fFnT7fiXrgKs+gq6Q7KJ6B+jB/tyh1DgCqdzmqqr4E8gYgY4rhVqiku9yk0
         YzyHLNeUmdiMhVPKSIuwRIYgvZeyZODVzJZDsKFH+SG9JouBuYJZ8juMos/I8lJFM8jo
         7BuJg04DLr8YqvxxL+EkjE30UJWwEXykQ6z3WqZMJ6rl2F7Zn1YdLLPR+WwIGJp4jpEA
         IaoeQXzJbhwQUct++eQHnq0UL054zpsEXdilzM6DOScnlp9Lc3f/GET7jcv4Pi9zCq/V
         eNQA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1798513504; x=1799118304; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KJDNSGv/bl0b8eSYrV7q0mZGcDwDNYi5J66+OywholE=;
        b=vKzBj8QvETJw4CSNfx9kJyGEKfqi9PgHD/fA1kF9mY6yRjnLTd/AJEaYqoqEc5bK8v
         wDO3RdlRLVkfV2kDqLCL5bfAlcgtGu9IXlDfE991osIcN4H8mp1wpBdF5nJ3X4wKQCX9
         q4b6x64ZeByfJWkAlApzsdosqe6XV1d1/3E5jn8Vx27ATdwEZqekPXG4+3xqNMfAodt1
         tAo9MlgcBYF6Eo76aYUC8am38yyUZ29Utzf6xJ51/Dw0eKOvgI/745d/jOe79A5mYOPJ
         TJiaf9XWHpBqoY487aEMF5ux7R58xjI2/waiGt4miH+TCJp8Z0Ru0Ndetp8iqfF5X9F5
         lUVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798513504; x=1799118304;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KJDNSGv/bl0b8eSYrV7q0mZGcDwDNYi5J66+OywholE=;
        b=2hXlTapsVkPTORN9qD3zka+2fFIXqSk02AfrqELUE+790M7otRtF18ukAb2LBSk67t
         dqReHJE3Ct7M9F+BnVgqw3LDiYATxUsbgMWrChaW2M8dJKohkdj9KAxD+Me0YeD8J2aA
         PjZkzgZitKaxBtyx00KlxcDt5ZFxpyGdjDcLMDNFABWAECuDgmKJZ4oMR/XyQhsrUED6
         7zNCeWB1TV0g2BVFFT/sFFpmR6UYqwp2ToVwpCuX/jsEdq99+gqONljEIVNJfT/6P4RC
         TezJCZfixeYOzmeVZsVms1RCb/0Btob8uiwTXgxSYatieGU5TFO9gx0IqpmrmINmIPCP
         bo4g==
X-Gm-Message-State: AB4q+uGJYKvt4NIYHsiH/6cHZE7GmHQrSurUQlRNdB1rjFXtzdcb5/ka
	gdSxd48d4rDVERK6SF/nDIpL5quewFt5h8A+s9x9HFwVCi5pI9kGwtjcevtaS6f+ujN+XlZlbz/
	QpLXOmRzG+jErOTSaRa7ktSjX3sXD+rbLC+87wPviv3Z67U5gJVs0
X-Gm-Gg: AZFdTZcMq/sNL/ONF/dUp7FwQZcsogZgQhQOmIn0PTDIGzmHc0jTTVZx2y7tuS3vmfm
	D1TK/9GWsdBM+btyHqBTUh3AkkgU9Ye8SyeQHtKiOv2vevORXqBb0IPXnWaqENXfPUjPXQ/VV3f
	RT6eiXGZwrBlXqCiLToXqDYxpFRuxG2Zr4Hv/t6fDIqXgkPRLHHWGbV1Ydf+uqNZ4pDXmBjOETP
	Wf7Y6AdwxtZjJGlEQCOPvNSWAlljJwH6oTXDIlyUBevw887yYP9Nt+TQO+mYtOw5Ii6/TyDaiE4
	vPm3R+iXX6iDEVDxqL0SP3nL2yV97EhvOB5822i7dR8FbH4fUpsfWzZAppLt7n3wCQNumas157d
	qn6BDmcP3RRKayI8gJ0YXPdgZXbBBupFErU2qJlzFa/4C4RG0tUUaEJz3R2dFlmBlDEkW6qB+1C
	95UUr2YS/hNlZICdvHZG8doJ9ebLmKV+4dyRJqsSJdr7dta/Lw2198pxT0cZps4gkXXf/oks1zC
	NB45A==
X-Received: by 2002:a05:600c:c049:b0:4bd:d38b:41dd with SMTP id
 5b1f17b1804b1-4bdd38b454fmr260211095e9.21.1798513504213; Mon, 28 Dec 2026
 19:05:04 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261228003808.528889-1-samuel.holland@sifive.com>
In-Reply-To: <20261228003808.528889-1-samuel.holland@sifive.com>
From: Anup Patel <anup@brainfault.org>
Date: Tue, 29 Dec 2026 08:34:48 +0530
X-Gm-Features: Aa3M54qZw_WrdXy6jAJC-r0roSb55e0UZtz-dYuau80bcKBKwGtBF7BwDcbY4K0
Message-ID: <CAAhSdy22KFEhZwP_RZDQGs8A7hdQD_P34NCS=E2Nb9EQQFVScA@mail.gmail.com>
Subject: Re: [PATCH] platform: generic: Drop duplicate final_init implementations
To: Samuel Holland <samuel.holland@sifive.com>
Cc: opensbi@lists.infradead.org, 
	=?UTF-8?Q?Manuel_Hern=C3=A1ndez_M=C3=A9ndez?= <manuel.hernandez@openchip.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_190506_198061_74236FFC 
X-CRM114-Status: GOOD (  17.04  )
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
X-Spam-Status: No, score=-15.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gTW9uLCBEZWMgMjgsIDIwMjYgYXQgNjowOOKAr0FNIFNhbXVlbCBIb2xsYW5kCjxzYW11ZWwu
aG9sbGFuZEBzaWZpdmUuY29tPiB3cm90ZToKPgo+IGFyaWFuZV9maW5hbF9pbml0KCkgYW5kIG9w
ZW5waXRvbl9maW5hbF9pbml0KCkgYXJlIHN0cmljdCBzdWJzZXRzIG9mCj4gZ2VuZXJpY19maW5h
bF9pbml0KCksIGFuZCB0aGUgYWRkaXRpb25hbCBhY3Rpb25zIHBlcmZvcm1lZCBieSB0aGUKPiBn
ZW5lcmljIGZ1bmN0aW9uIHNob3VsZCBiZSBmaW5lIHRvIHBlcmZvcm0gb24gdGhlc2UgcGxhdGZv
cm1zLCBzbyB0aGVyZQo+IGlzIG5vIG5lZWQgdG8gb3ZlcnJpZGUgaXQuCj4KPiBTaWduZWQtb2Zm
LWJ5OiBTYW11ZWwgSG9sbGFuZCA8c2FtdWVsLmhvbGxhbmRAc2lmaXZlLmNvbT4KCkxHVE0uCgpS
ZXZpZXdlZC1ieTogQW51cCBQYXRlbCA8YW51cEBicmFpbmZhdWx0Lm9yZz4KCkFwcGxpZWQgdGhp
cyBwYXRjaCB0byB0aGUgcmlzY3Yvb3BlbnNiaSByZXBvLgoKVGhhbmtzLApBbnVwCgoKPiAtLS0K
Pgo+ICBwbGF0Zm9ybS9nZW5lcmljL29wZW5od2dyb3VwL2FyaWFuZS5jICAgIHwgMTcgLS0tLS0t
LS0tLS0tLS0tLS0KPiAgcGxhdGZvcm0vZ2VuZXJpYy9vcGVuaHdncm91cC9vcGVucGl0b24uYyB8
IDE3IC0tLS0tLS0tLS0tLS0tLS0tCj4gIDIgZmlsZXMgY2hhbmdlZCwgMzQgZGVsZXRpb25zKC0p
Cj4KPiBkaWZmIC0tZ2l0IGEvcGxhdGZvcm0vZ2VuZXJpYy9vcGVuaHdncm91cC9hcmlhbmUuYyBi
L3BsYXRmb3JtL2dlbmVyaWMvb3Blbmh3Z3JvdXAvYXJpYW5lLmMKPiBpbmRleCBkMGVmMmFjOS4u
N2FjYTk1YjYgMTAwNjQ0Cj4gLS0tIGEvcGxhdGZvcm0vZ2VuZXJpYy9vcGVuaHdncm91cC9hcmlh
bmUuYwo+ICsrKyBiL3BsYXRmb3JtL2dlbmVyaWMvb3Blbmh3Z3JvdXAvYXJpYW5lLmMKPiBAQCAt
OTcsMjIgKzk3LDYgQEAgc3RhdGljIGludCBhcmlhbmVfZWFybHlfaW5pdChib29sIGNvbGRfYm9v
dCkKPiAgICAgICAgIHJldHVybiBhY2xpbnRfbXN3aV9jb2xkX2luaXQoJm1zd2kpOwo+ICB9Cj4K
PiAtLyoKPiAtICogQXJpYW5lIHBsYXRmb3JtIGZpbmFsIGluaXRpYWxpemF0aW9uLgo+IC0gKi8K
PiAtc3RhdGljIGludCBhcmlhbmVfZmluYWxfaW5pdChib29sIGNvbGRfYm9vdCkKPiAtewo+IC0g
ICAgICAgdm9pZCAqZmR0Owo+IC0KPiAtICAgICAgIGlmICghY29sZF9ib290KQo+IC0gICAgICAg
ICAgICAgICByZXR1cm4gMDsKPiAtCj4gLSAgICAgICBmZHQgPSBmZHRfZ2V0X2FkZHJlc3Nfcnco
KTsKPiAtICAgICAgIGZkdF9maXh1cHMoZmR0KTsKPiAtCj4gLSAgICAgICByZXR1cm4gMDsKPiAt
fQo+IC0KPiAgLyoKPiAgICogSW5pdGlhbGl6ZSB0aGUgYXJpYW5lIGludGVycnVwdCBjb250cm9s
bGVyIGR1cmluZyBjb2xkIGJvb3QuCj4gICAqLwo+IEBAIC0xMzQsNyArMTE4LDYgQEAgc3RhdGlj
IGludCBvcGVuaHdncm91cF9hcmlhbmVfcGxhdGZvcm1faW5pdChjb25zdCB2b2lkICpmZHQsIGlu
dCBub2Rlb2ZmLCBjb25zdAo+ICAgICAgICAgZ2VuZXJpY19wbGF0Zm9ybV9vcHMuZWFybHlfaW5p
dCA9IGFyaWFuZV9lYXJseV9pbml0Owo+ICAgICAgICAgZ2VuZXJpY19wbGF0Zm9ybV9vcHMudGlt
ZXJfaW5pdCA9IGFyaWFuZV90aW1lcl9pbml0Owo+ICAgICAgICAgZ2VuZXJpY19wbGF0Zm9ybV9v
cHMuaXJxY2hpcF9pbml0ID0gYXJpYW5lX2lycWNoaXBfaW5pdDsKPiAtICAgICAgIGdlbmVyaWNf
cGxhdGZvcm1fb3BzLmZpbmFsX2luaXQgPSBhcmlhbmVfZmluYWxfaW5pdDsKPgo+ICAgICAgICAg
cmV0dXJuIDA7Cj4gIH0KPiBkaWZmIC0tZ2l0IGEvcGxhdGZvcm0vZ2VuZXJpYy9vcGVuaHdncm91
cC9vcGVucGl0b24uYyBiL3BsYXRmb3JtL2dlbmVyaWMvb3Blbmh3Z3JvdXAvb3BlbnBpdG9uLmMK
PiBpbmRleCAyMWJkYjA3Ni4uMmM2NjVkY2QgMTAwNjQ0Cj4gLS0tIGEvcGxhdGZvcm0vZ2VuZXJp
Yy9vcGVuaHdncm91cC9vcGVucGl0b24uYwo+ICsrKyBiL3BsYXRmb3JtL2dlbmVyaWMvb3Blbmh3
Z3JvdXAvb3BlbnBpdG9uLmMKPiBAQCAtOTgsMjIgKzk4LDYgQEAgc3RhdGljIGludCBvcGVucGl0
b25fZWFybHlfaW5pdChib29sIGNvbGRfYm9vdCkKPiAgICAgICAgIHJldHVybiBhY2xpbnRfbXN3
aV9jb2xkX2luaXQoJm1zd2kpOwo+ICB9Cj4KPiAtLyoKPiAtICogT3BlblBpdG9uIHBsYXRmb3Jt
IGZpbmFsIGluaXRpYWxpemF0aW9uLgo+IC0gKi8KPiAtc3RhdGljIGludCBvcGVucGl0b25fZmlu
YWxfaW5pdChib29sIGNvbGRfYm9vdCkKPiAtewo+IC0gICAgICAgdm9pZCAqZmR0Owo+IC0KPiAt
ICAgICAgIGlmICghY29sZF9ib290KQo+IC0gICAgICAgICAgICAgICByZXR1cm4gMDsKPiAtCj4g
LSAgICAgICBmZHQgPSBmZHRfZ2V0X2FkZHJlc3NfcncoKTsKPiAtICAgICAgIGZkdF9maXh1cHMo
ZmR0KTsKPiAtCj4gLSAgICAgICByZXR1cm4gMDsKPiAtfQo+IC0KPiAgLyoKPiAgICogSW5pdGlh
bGl6ZSB0aGUgb3BlbnBpdG9uIGludGVycnVwdCBjb250cm9sbGVyIGR1cmluZyBjb2xkIGJvb3Qu
Cj4gICAqLwo+IEBAIC0xMzUsNyArMTE5LDYgQEAgc3RhdGljIGludCBvcGVuaHdncm91cF9vcGVu
cGl0b25fcGxhdGZvcm1faW5pdChjb25zdCB2b2lkICpmZHQsIGludCBub2Rlb2ZmLCBjb24KPiAg
ICAgICAgIGdlbmVyaWNfcGxhdGZvcm1fb3BzLmVhcmx5X2luaXQgPSBvcGVucGl0b25fZWFybHlf
aW5pdDsKPiAgICAgICAgIGdlbmVyaWNfcGxhdGZvcm1fb3BzLnRpbWVyX2luaXQgPSBvcGVucGl0
b25fdGltZXJfaW5pdDsKPiAgICAgICAgIGdlbmVyaWNfcGxhdGZvcm1fb3BzLmlycWNoaXBfaW5p
dCA9IG9wZW5waXRvbl9pcnFjaGlwX2luaXQ7Cj4gLSAgICAgICBnZW5lcmljX3BsYXRmb3JtX29w
cy5maW5hbF9pbml0ID0gb3BlbnBpdG9uX2ZpbmFsX2luaXQ7Cj4KPiAgICAgICAgIHJldHVybiAw
Owo+ICB9Cj4gLS0KPiAyLjU2LjEKPgo+IGJhc2UtY29tbWl0OiBhNWI2NTFmYTRhMTAwYTNjNDUw
NDY2OGQ2OWE2NzFkNDQ3YjQxZTgwCj4gYnJhbmNoOiB1cC9nZW5lcmljLWZpbmFsLWluaXQKPgo+
IC0tCj4gb3BlbnNiaSBtYWlsaW5nIGxpc3QKPiBvcGVuc2JpQGxpc3RzLmluZnJhZGVhZC5vcmcK
PiBodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL29wZW5zYmkKCi0t
IApvcGVuc2JpIG1haWxpbmcgbGlzdApvcGVuc2JpQGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDov
L2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9vcGVuc2JpCg==
