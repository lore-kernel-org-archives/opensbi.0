Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81D89606A680
	for <opensbi@archiver.kernel.org>; Mon, 21 Dec 2026 08:35:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Wkqxdvfs;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=rFU9eYK6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=fCZ0FpVmLmIjmacX0ibtvif6qQeTVdcBsCXcGmQhtTs=; b=WkqxdvfsBny/QHmkabJM7k/8Rm
	RCSlRTNeaC0v8wk6JE0u0nMKFuDl5mnGjq+s8lBuzrDIIewRMfafDPLJ0TaMGeXq9QZHpXEwc1S28
	jl+WTcefVMVkgqJJaSaEYdK8dtCkMGHX0I7AFdeaSj32R0OEfaFko6Laqoob/q9GnBm+c5hDQnt1s
	i3onfQQfj6c5MxvvrsfL//rIOlUehu2I2S41fVy6EtDhR9lFGb2p7+2sLv0IZgC43vySDXTHeE44J
	BbRoXw4ybzVrrsMOW3ozgzXJ954csaPUePvLoClbuGq4esyufeThMFNf9Z5XHvZpdwCy87XTharhn
	duWibLgw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfYrJ-00000007Tum-2PkR;
	Mon, 21 Dec 2026 08:35:05 +0000
Received: from mail-wm1-x32e.google.com ([2a00:1450:4864:20::32e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfYrG-00000007TtF-30Qt
	for opensbi@lists.infradead.org;
	Mon, 21 Dec 2026 08:35:04 +0000
Received: by mail-wm1-x32e.google.com with SMTP id 5b1f17b1804b1-4bd85564de9so31168355e9.2
        for <opensbi@lists.infradead.org>; Mon, 21 Dec 2026 00:35:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797842101; cv=none;
        d=google.com; s=arc-20260327;
        b=QF3NCimnxrm//JxSFrJENaDVMjsHPzMgOP9jnrjXVQmuHJ6KWgNFbR9WsSK/1KAXSp
         QgPW0DVfBA8ffFqai6MRSeHcVsd2KiuFjXY51dXHVuqXHAiSbWjevQWbXJUbziw2+Kab
         UsiXkIV+BUoPEglcaY/oIsL0uIsNfeh2kjuUau1UrN0qrqKFSBE8rkNVvQkbBlGW1wsm
         dHTxAH5TolfRzIJ4Ap2YkZ5tPdgo1dPrMhpLGNaYPYjMTGNs5Q29z19vGUhRF8U9tEek
         3msu9jWpcWRieK5+nqYNmvqoLBuLLM+1u62OL3vYknD5vY/avczvumF1/Wk7zx28g5+J
         NIfg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=kydU23/dnNPUb8cZi+4MZF4X5mi+wwQGttTdPbgF56M=;
        fh=UqvT9iKI6NSpH9Aa7R+pKtWATX3Glg41yW/DV7rYw1E=;
        b=cCelexBf6hrAI2gPgRLV3go5K8csImJzszARyDSAp2X5yFY98s5N5lIpaBUF6N1MUb
         lkGPJ+NYUwrsSOpsBIatfBmcuJ7VHwANPSb7Y7L4bIIAMFswo8IXRDKt/x4xLS3ltjUV
         60RjMwJaTVE3bVXaLd3oRcRFqbjb58jlfgR54/LCy1PZMR/bdR/hqCRPL2q28+AGGR92
         FwjyVwzLlzAdg4mYkgqBzBjNNC0xZWjZ/+rPGR4n3/Z3JBQrlgsa8xuXT9UBJNUsp8YL
         CfWrr07WApbQH9obhCUL+KD7WwlOLOkSdRU6XoClmdujNy1T/UlKX/aTFZ2bMvkypExY
         PV6g==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1797842101; x=1798446901; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kydU23/dnNPUb8cZi+4MZF4X5mi+wwQGttTdPbgF56M=;
        b=rFU9eYK63hNLID1p0F11I7DpYAPcVD41kmrgW4nVld7OGg8rwlOk5RMgr6vPwV3ngF
         Oxqmoc2sEzeCpJlywdUgM4rTU65xSbYJgfU+vRavN/onNFwO3l+JyzJhLfxeZ5h1/rrN
         mac4ISiuNeJJu5S6bK6ahF+4BgkXgwJaN7TOf3hp9bRk89KQj8xOngOeIexNi8CxbRpN
         2rGzSWKmDCiF9j9fyxv9r4F3/0MmCOQ1TONyJZ3qHPrrVFXA53OA1+iHZmitfHfUhppO
         UJJIO0Naap7Ioa6nxakdpbC9CasKQtF92n3iuMMXSiffwb6Nq1WODZkmQ/X1I4/iMCqA
         3Q3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797842101; x=1798446901;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kydU23/dnNPUb8cZi+4MZF4X5mi+wwQGttTdPbgF56M=;
        b=kAfKWzdCTJhPfG3sJImqIBILUHUWuRvSh5xSMmKQD7CIrFZTTryOxCIgVoK5rvMJBY
         qQMS59t5bx1NDGhipTFqawYV+LyRMlnyGtm4psMvCX2E/6VbELFaBAqieZmIf3XpPA8N
         duCUQp4auWOuvWvkWt1tJ+ybdLipzxjmeOs3xBTxcX3eeMUHdraX6MuD6L6WQRUkLVjL
         zXW3IIYfLxoVdSicx3Rstj3IV3t1F/ucwGcFvnAnm6k4LIKs+vfZi42bToJkmDjl9Ya0
         mDVsKbmGuZf7yOgisJHTg3t38wE3yRsoZax6tspcOFH9ZfNry0NdmYTJW7Cw4//xoBZl
         qAnQ==
X-Gm-Message-State: AB4q+uGuHejykipBpetpOEprzpfVdlWcrBWkdrQuJ1EcqFUOGj9p31wF
	rWoQOk252LLJj/cdrYgh4Cs2X2pxFXd+GaqwXB+HKVBqjneNigsks/MaNSnwAbPQILhh4C9fVdL
	PVgSsH2aYMbguNcu3RGdvpbK/l0vDZgsrCJ6hOipvyw==
X-Gm-Gg: AZFdTZeZclKZ0t/gj1rBIyD/uxVAlQqaFgspa8WyaDBpDfGBt5TFRmRAPKoInjWKW+L
	CfU/MRrE6Q21c+GGXloUKhPT94VxwDNeUsSgf965XnXmyFhwdYH5d92ybJyVZ4hrWCGtVuWlNxo
	GYT89qQxluMyJVwGOTBqEl/PVijnz5jVixP8oSagESHkKOnugNM0Em9zCvosYjyaJyf4Z9Xr9Pf
	tyqvOe3/lsJyg3IJ1LhvD0dylMkQBt2JtdLh3Hb60J37lTYi6gHbk8nPFWjqLZBzOUfMwPrJ4Iq
	8IAMebkOGq+XABPQi5MesR0ngyTXVlVl7tErDf1ExR6IuNwox1RmMF75u3sB474O6nmaNmXYl7u
	HjuWbCOHdqWyfMQ2CLmBjQ6J+at1FmhF9PoNmp1iLZxsE68P+kahYf88M949wQnkpVbdYKTUgIZ
	sNewiL7d1IAS8tesLa0R0/x7rXU3DgMU3k7jZNDELCpXsmBqUY8Z7FTfSXwT65F7muLK2d1Qcf3
	1UUUA==
X-Received: by 2002:a05:600c:3e1b:b0:4bd:b9c9:550 with SMTP id
 5b1f17b1804b1-4bdb9c9092dmr63216765e9.33.1797842100665; Mon, 21 Dec 2026
 00:35:00 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261203221103.2845738-1-samuel.holland@sifive.com>
In-Reply-To: <20261203221103.2845738-1-samuel.holland@sifive.com>
From: Anup Patel <anup@brainfault.org>
Date: Mon, 21 Dec 2026 14:04:49 +0530
X-Gm-Features: Aa3M54r6mwRH5HvmsRrEeRWInhwpbSRdxtYBpSraN_DBLwNy_jg8fFzIheNAT8k
Message-ID: <CAAhSdy2C=9EndX=Vx9cUGfXhU-PJOYwmEBaqPwBM6UZEsFrpig@mail.gmail.com>
Subject: Re: [PATCH] firmware: Naturally align a1/a2 override values on RV128
To: Samuel Holland <samuel.holland@sifive.com>
Cc: opensbi@lists.infradead.org, Zong Li <zong.li@sifive.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_003502_780233_A7938325 
X-CRM114-Status: GOOD (  16.79  )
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
X-Spam-Status: No, score=-15.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gRnJpLCBEZWMgNCwgMjAyNiBhdCAzOjQy4oCvQU0gU2FtdWVsIEhvbGxhbmQgPHNhbXVlbC5o
b2xsYW5kQHNpZml2ZS5jb20+IHdyb3RlOgo+Cj4gU2luY2UgdGhlIGhlYWRlciBpbnRlbmRzIHRv
IHN1cHBvcnQgUlYxMjgsIGl0IHNob3VsZCBrZWVwIHRoZSByZWdpc3Rlcgo+IHZhbHVlcyBuYXR1
cmFsbHkgYWxpZ25lZC4gRml4IHRoaXMgYmVmb3JlIHRoZSBleGlzdGluZyBmb3JtYXQgaXMKPiBp
bmNsdWRlZCBpbiBhIHN0YWJsZSByZWxlYXNlLgo+Cj4gRml4ZXM6IGY4M2Q2YTczMGIwOCAoImZp
cm13YXJlOiBmd19iYXNlLlM6IG92ZXJyaWRlIGEwLCBhMSBhbmQgYTIgZnJvbSB0aGUgZmlybXdh
cmUgaGVhZGVyIikKPiBTaWduZWQtb2ZmLWJ5OiBTYW11ZWwgSG9sbGFuZCA8c2FtdWVsLmhvbGxh
bmRAc2lmaXZlLmNvbT4KCkxHVE0uCgpSZXZpZXdlZC1ieTogQW51cCBQYXRlbCA8YW51cEBicmFp
bmZhdWx0Lm9yZz4KCkFwcGxpZWQgdGhpcyBwYXRjaCB0byB0aGUgcmlzY3Yvb3BlbnNiaSByZXBv
LgoKVGhhbmtzLApBbnVwCgoKPiAtLS0KPgo+ICBmaXJtd2FyZS9md19iYXNlLlMgfCAxNSArKysr
KysrKy0tLS0tLS0KPiAgMSBmaWxlIGNoYW5nZWQsIDggaW5zZXJ0aW9ucygrKSwgNyBkZWxldGlv
bnMoLSkKPgo+IGRpZmYgLS1naXQgYS9maXJtd2FyZS9md19iYXNlLlMgYi9maXJtd2FyZS9md19i
YXNlLlMKPiBpbmRleCBkMmMwOGE1YS4uZWYwMDY1NGMgMTAwNjQ0Cj4gLS0tIGEvZmlybXdhcmUv
ZndfYmFzZS5TCj4gKysrIGIvZmlybXdhcmUvZndfYmFzZS5TCj4gQEAgLTIxLDcgKzIxLDYgQEAK
PiAgI2RlZmluZSBGV19IRUFERVJfTUFHSUNfVkFMVUUgICAgICAgICAgMHg0OTQyNTM0ZiAvKiBB
U0NJSSBzdHJpbmcgIk9TQkkiICovCj4gICNkZWZpbmUgRldfSEVBREVSX1ZFUlNJT04gICAgICAg
ICAgICAgIDB4MQo+ICAjZGVmaW5lIEZXX0hFQURFUl9TSVpFICAgICAgICAgICAgICAgICAxMjgK
PiAtI2RlZmluZSBGV19IRUFERVJfUkVTRVJWRURfT0ZGU0VUICAgICAgMHgzOAo+ICAjZGVmaW5l
IEZXX0hFQURFUl9GTEFHU19PVkVSUklERV9BMCAgICAoMSA8PCAwKSAvKiBvdmVycmlkZSBhMCB3
aXRoIG1oYXJ0aWQgKi8KPiAgI2RlZmluZSBGV19IRUFERVJfRkxBR1NfT1ZFUlJJREVfQTEgICAg
KDEgPDwgMSkKPiAgI2RlZmluZSBGV19IRUFERVJfRkxBR1NfT1ZFUlJJREVfQTIgICAgKDEgPDwg
MikKPiBAQCAtNzIsMTEgKzcxLDEyIEBAIF9zdGFydDoKPiAgICAgICAgICAqICAgMHgwYyAgICAg
NCAgZmlybXdhcmUgWExFTgo+ICAgICAgICAgICogICAweDEwICAgICA0ICBmaXJtd2FyZSBzaXpl
IChfZndfZW5kIC0gX2Z3X3N0YXJ0KQo+ICAgICAgICAgICogICAweDE0ICAgICA0ICBmbGFncyAo
RldfSEVBREVSX0ZMQUdTXyopCj4gLSAgICAgICAgKiAgIDB4MTggICAgIDggIG92ZXJyaWRlIHZh
bHVlIGZvciBhMQo+IC0gICAgICAgICogICAweDIwICAgICA4ICByZXNlcnZlZCAodXBwZXIgaGFs
ZiBvZiB0aGUgYTEgdmFsdWUgb24gUlYxMjgpCj4gLSAgICAgICAgKiAgIDB4MjggICAgIDggIG92
ZXJyaWRlIHZhbHVlIGZvciBhMgo+IC0gICAgICAgICogICAweDMwICAgICA4ICByZXNlcnZlZCAo
dXBwZXIgaGFsZiBvZiB0aGUgYTIgdmFsdWUgb24gUlYxMjgpCj4gLSAgICAgICAgKiAgIDB4Mzgg
ICAgNzIgIHJlc2VydmVkCj4gKyAgICAgICAgKiAgIDB4MTggICAgIDggIHJlc2VydmVkCj4gKyAg
ICAgICAgKiAgIDB4MjAgICAgIDggIG92ZXJyaWRlIHZhbHVlIGZvciBhMQo+ICsgICAgICAgICog
ICAweDI4ICAgICA4ICByZXNlcnZlZCAodXBwZXIgaGFsZiBvZiB0aGUgYTEgdmFsdWUgb24gUlYx
MjgpCj4gKyAgICAgICAgKiAgIDB4MzAgICAgIDggIG92ZXJyaWRlIHZhbHVlIGZvciBhMgo+ICsg
ICAgICAgICogICAweDM4ICAgICA4ICByZXNlcnZlZCAodXBwZXIgaGFsZiBvZiB0aGUgYTIgdmFs
dWUgb24gUlYxMjgpCj4gKyAgICAgICAgKiAgIDB4NDAgICAgNjQgIHJlc2VydmVkCj4gICAgICAg
ICAgKi8KPiAgX2Z3X2hlYWRlcl9qdW1wOgo+ICAgICAgICAgLyoKPiBAQCAtMTAwLDYgKzEwMCw3
IEBAIF9md19oZWFkZXJfc2l6ZToKPiAgICAgICAgIC53b3JkICAgKF9md19lbmQgLSBfZndfc3Rh
cnQpCj4gIF9md19oZWFkZXJfZmxhZ3M6Cj4gICAgICAgICAud29yZCAgIDAKPiArICAgICAgIC5k
d29yZCAgMAo+ICBfZndfaGVhZGVyX292ZXJyaWRlX2ExOgo+ICAgICAgICAgLmR3b3JkICAwCj4g
ICAgICAgICAuZHdvcmQgIDAgICAgICAgICAgICAgICAgICAgICAgIC8qIHJlc2VydmVkICovCj4g
QEAgLTEwNyw3ICsxMDgsNyBAQCBfZndfaGVhZGVyX292ZXJyaWRlX2EyOgo+ICAgICAgICAgLmR3
b3JkICAwCj4gICAgICAgICAuZHdvcmQgIDAgICAgICAgICAgICAgICAgICAgICAgIC8qIHJlc2Vy
dmVkICovCj4gICAgICAgICAvKiBSZXNlcnZlZCwgcGFkcyB0aGUgaGVhZGVyIHVwIHRvIEZXX0hF
QURFUl9TSVpFIGJ5dGVzICovCj4gLSAgICAgICAuZmlsbCAgIChGV19IRUFERVJfU0laRSAtIEZX
X0hFQURFUl9SRVNFUlZFRF9PRkZTRVQpLCAxLCAwCj4gKyAgICAgICAuZmlsbCAgIChGV19IRUFE
RVJfU0laRSAtICguIC0gX3N0YXJ0KSksIDEsIDAKPiAgX3N0YXJ0X3JlYWw6Cj4gICAgICAgICAv
Kgo+ICAgICAgICAgICogT3ZlcnJpZGUgYTAsIGExIGFuZCBhMiB3aXRoIHRoZSB2YWx1ZXMgZnJv
bSB0aGUgZmlybXdhcmUgaGVhZGVyLgo+IC0tCj4gMi41Ni4xCj4KPiBiYXNlLWNvbW1pdDogZDAx
MzllZGYzMTY4YmI2M2RmOWIyYTQ5OWU5MDMxYTFhOGVkZDY1ZQo+IGJyYW5jaDogdXAvaGVhZGVy
LWFsaWdubWVudAo+Cj4gLS0KPiBvcGVuc2JpIG1haWxpbmcgbGlzdAo+IG9wZW5zYmlAbGlzdHMu
aW5mcmFkZWFkLm9yZwo+IGh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGlu
Zm8vb3BlbnNiaQoKLS0gCm9wZW5zYmkgbWFpbGluZyBsaXN0Cm9wZW5zYmlAbGlzdHMuaW5mcmFk
ZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL29wZW5z
YmkK
