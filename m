Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCDEB606A31D
	for <opensbi@archiver.kernel.org>; Mon, 14 Dec 2026 08:14:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FRnJEs1K;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=kbJEhyyI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=3vRpn1gRUx7X/HmrlyIXeM/vTqfyRZTz48zO6fl0Ers=; b=FRnJEs1K+TiGWW5VNusQdsZupW
	zFuRVntZKoDKi5nMI9VEE9dEqaxZFJwpJKZlgRIVyn7Xw2XLLQnAaz7y+XMSx+uFuNu8jQ3TU/yfm
	XglpsZIe/cKKZ080EYw++SZfIgu1mzcbkPxyBXwmm2WiFC4WBWo/IIZPPdBTAp/37UxcKjxnt2865
	S7mxc1aRPKk5hfsb0NgXtVOJ8tgH/9xDQZ1bUyxc2WMzwwrAkxiyXrtzORJMADPjS4KTO8iVZDwud
	RtqF1DktlBYU18Q3WnQRfJScWHf8usgd1c89rA8ojD6hCLwR3KOxhn5xPvXv6cte/9d84hfrY5jCa
	NVRqPG2A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd1C4-00000006doz-45Jd;
	Mon, 14 Dec 2026 08:14:00 +0000
Received: from mail-wm1-x32d.google.com ([2a00:1450:4864:20::32d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd1C2-00000006dme-2ev3
	for opensbi@lists.infradead.org;
	Mon, 14 Dec 2026 08:13:59 +0000
Received: by mail-wm1-x32d.google.com with SMTP id 5b1f17b1804b1-4bc1bb3e785so13209165e9.1
        for <opensbi@lists.infradead.org>; Mon, 14 Dec 2026 00:13:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797236037; cv=none;
        d=google.com; s=arc-20260327;
        b=RsXSL2Ty88PVaFkAZs22rmP9gvt8cntnb77CpjmbqNWUZlPqc+37lbJ2lHbqvZPfdW
         jlwJ0voC/KwQFI21nalBEyeIfEJE/f2D3UwDQ/b9z8jiQAb0nVJFnjemHKr6CN1jdHfk
         9vMm3prbeSOV/Wf5ei0LwechNBFCQhBmDr96mkeQbKiZW7tE5NjKlgx9ns1YS30UYMBc
         EVnE9X0An1ZecStjWHrvT8CcuqtP7+vdv4PT0A7F/qiW7d6XMxafghESILKsqqajhmCR
         ivdASn/AQ+cVr9QxiGZ+O/VDXiSjEm32GiOCXmeGGIQRwCQykKVSb2/RmZ7Y8Hw4kpkS
         oZHw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=QxYZcVz7t58pB+mJjoDnNbr3+hMMFjzLmwJMswlwwCU=;
        fh=tPpVsBU6IMlKNRykecTXiyGrUV9xzThVCQNHerOY01M=;
        b=ekg7Jl/sR4GiypndDmNZDWf61pn5H2YC1G85m+m9tVB3T8i/KnYjvEQYy8fHRItjMX
         IJuodE37JcRG3whRjkZUHR3cyS1XLT5HNcsNHMkyWk/TpC+SvFkoiqbZnJRnWcF1hpZ9
         5rs8VYAzm2WwLPsi+xehafMURCbqCqa1wyw7F3p/SIYfrJh7am9HBnwnP7gWsXuLuS/o
         To1AZIefdsNrAM9kP8MKYDH9+ONuHYHpvVB/0YytkWcyvLpJLIW6ahtOBVaVf1bjFDLi
         vlJrNQGHiXjNC9UYWriaeiSoJm95o+IcZsGvX+7dqIaCUt3af3SvXljE4YHZwQx38eaa
         +U+A==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1797236037; x=1797840837; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QxYZcVz7t58pB+mJjoDnNbr3+hMMFjzLmwJMswlwwCU=;
        b=kbJEhyyIpBoNdYqh7zPvsxt9OkwjathDoZsSUwFxMUdOJQWkyZhdYkDwh7ZiAGLeQy
         9ssGap1MVEQi0rJuZYaAzYVM1H9yxOod/PKSpeUBClw4Q15OyiK0Agnm2uDqI4dDbx1K
         qZ0vSLzRqUjjgvFD9yIYrJ2lc4DMoFK9tYH+l+wQhnLLVd2gIi1DysQfqUdzQ7fWbVoK
         GGU6eigzHCgeTbJcuUmxKaqHbnNukp08YfJkcZaY/b/EIb+MfqYb7NUzx+S8w8StK0eu
         yNet3ShVyXl7wI8S/x+cybYFfEf1uDY5p49+N2I6Xh2bUIRQQnkKR3+xzt5ANlxtL/tn
         eZSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797236037; x=1797840837;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QxYZcVz7t58pB+mJjoDnNbr3+hMMFjzLmwJMswlwwCU=;
        b=jvE7TSqGK/CrPLCou3uWHQyH5RZd9cb8czdbU2iB/M545n34vlD+GA5TwTHG9YkW86
         hOgIvAQvhn0RMGHPK/RvK8nq/DcmPByFN4/L1f3mzQ63frJ/06FuWet/f/NadcQi1bGs
         mSk6cdBCyKUb5Vr8gr40YBJ/RA7uzjsHCGtt9q1BOQTB8IIkSDrJSQzVkT0dh9UyL2Yg
         RvIsjpaXtmBSTo2FYTF4eT7uzNxTyJcBy3nggyNa22Lzf5q0wjsg0EGARrm/ete4SlNj
         FzefC9GEOzNzCqdcYyCC/2fSz+lXUS6cJLXFBRP9vEjoV8YY45CMIAh40BRlhXUOoFER
         Bm9w==
X-Gm-Message-State: APuU4Z9F+iCPbF7d8QSq5lNfc0bzj/Oh1Xkxc+pK7K1LnCKfQ1FR5MWk
	N5+FH6saLIFduDis0mz3R3AAQBZ6RTuo2xBqUGUNWzoSi6M5FTdO0jb0fLkLF0eZmte6cSB8tjx
	s+39FCoKBYI2y1mimzzEpE5V8pQBFuofx8W43PN7FXKf1tAYuOtbM69o=
X-Gm-Gg: AZFdTZekzvA4p9UCFhcD1+xc865buuuU/rJWiVYfRPoWo7AmzY+troWumJ6Dpk8D5as
	9bL5J35NYulMQzPlU97/EA0y7rHfAgdU/qTffIvhk71r5SdjVoRXtOW4+QXbuyEDOb6bCm6nC2y
	re6L80xLGyQN98nIx2zgm4whT4JwdvTS1Ar4Q3+jOHEdp8evCDHnbkFYW2qG45OFS/hMT+vOOmA
	iZC8LXo2kvMKjQWeA1S8UkBeDGPVqSPiDfKD4npEubUdMR42Sh73oja+WsAsmlVjF1A2xndGPKI
	i0F3l05UoQvkGU9kW6sr+KJL23Cm42ZlqBZ+luRC9Mj170v9IcXkgQU340UbeJSq2C3QYlT1iMk
	j1yJrsxowHXE0EByD9oPQpsJ9wHOdod/RlxS93kdIpOpTaNEaZmlxroTd3RX4jI3Ro6i06gDDjf
	d0NjRXntpjeKM9YjZILi5IDKqDQbDtT03G93RJEmXuOZ98lj8thHCk4Xuw
X-Received: by 2002:a05:600c:3f08:b0:4bc:3b44:deab with SMTP id
 5b1f17b1804b1-4bc3b44e488mr67543165e9.29.1797236036595; Mon, 14 Dec 2026
 00:13:56 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261110115134.2891541-1-randolph@andestech.com>
In-Reply-To: <20261110115134.2891541-1-randolph@andestech.com>
From: Anup Patel <anup@brainfault.org>
Date: Mon, 14 Dec 2026 13:43:43 +0530
X-Gm-Features: Aa3M54p_voRAHHiAfldvlBfZ_HDKIOt9c6tkFnLEoPeZnlL6xMRA5-QBm9Okqj8
Message-ID: <CAAhSdy0oiwt-_PS0y6mPjhuN8GNT93vMVctgDpfvqrh-1A2QSg@mail.gmail.com>
Subject: Re: [PATCH v3] platform: generic/andes: flush caches before setting
 PMA regions
To: Randolph <randolph@andestech.com>
Cc: opensbi@lists.infradead.org, 
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>, 
	=?UTF-8?Q?Beno=C3=AEt_Monin?= <benoit.monin@bootlin.com>, 
	Randolph Lin <randolph.sklin@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_001358_698981_2F6ED215 
X-CRM114-Status: GOOD (  25.56  )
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
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVHVlLCBOb3YgMTAsIDIwMjYgYXQgNToyMuKAr1BNIFJhbmRvbHBoIDxyYW5kb2xwaEBhbmRl
c3RlY2guY29tPiB3cm90ZToKPgo+IEZyb206IFJhbmRvbHBoIExpbiA8cmFuZG9scGhAYW5kZXN0
ZWNoLmNvbT4KPgo+IE5vbi1jYWNoZWFibGUgYWNjZXNzZXMgZG8gbm90IHJlbW92ZSB0aGUgbGlu
ZXMgYSByZWdpb24gbGVmdCBpbiB0aGUKPiBjYWNoZXMgd2hpbGUgaXQgd2FzIGNhY2hlYWJsZS4g
V2hlbiBhbmRlc19zYmlfc2V0X3BtYSgpIG9yCj4gYW5kZXNfcG1hX3NldHVwX3JlZ2lvbnMoKSBt
YWtlcyBzdWNoIGEgcmVnaW9uIG5vbi1jYWNoZWFibGUsIG1lbW9yeQo+IGFuZCB0aGUgY2FjaGVz
IGNhbiBkaXNhZ3JlZTogZGF0YSBzdG9yZWQgYnkgdGhlIENQVSBjYW4gc3RheSBpbiBhCj4gY2Fj
aGUgbGluZSB0aGF0IGEgbm9uLWNvaGVyZW50IERNQSBtYXN0ZXIgbmV2ZXIgc2VlcywgYW5kIGEg
ZGlydHkKPiBsaW5lIGNhbiBiZSB3cml0dGVuIGJhY2sgbGF0ZXIgb3ZlciBkYXRhIHN0b3JlZCBi
eSB0aGUgRE1BIG1hc3Rlci4KPgo+IFdyaXRlIGJhY2sgYW5kIGludmFsaWRhdGUgdGhlIEwxIGRh
dGEgY2FjaGUgb2YgdGhlIGNhbGxpbmcgaGFydCBhbmQKPiB0aGUgbGFzdCBsZXZlbCBjYWNoZSBi
ZWZvcmUgcHJvZ3JhbW1pbmcgdGhlIFBNQSBlbnRyaWVzLiBUaGUgUE1BIENTUnMKPiBhcmUgcGVy
IGhhcnQsIHNvIGEgY2FsbGVyIHRoYXQgc2V0cyBhIHJlZ2lvbiBvbiBldmVyeSBoYXJ0IGFsc28K
PiBmbHVzaGVzIGV2ZXJ5IEwxIGRhdGEgY2FjaGUuCj4KPiBBbHNvIGV4ZWN1dGUgZmVuY2UuaSBv
biBldmVyeSBwbGF0Zm9ybS4gUE1BIGNoYW5nZXMgYXJlIHJhcmUsIHNvIHRoZQo+IGNvc3Qgb2Yg
aW52YWxpZGF0aW5nIHRoZSBpbnN0cnVjdGlvbiBjYWNoZSBkb2VzIG5vdCBtYXR0ZXIuCj4KPiBB
c3Npc3RlZC1ieTogQ2xhdWRlOmNsYXVkZS1vcHVzLTUtNQo+IFNpZ25lZC1vZmYtYnk6IFJhbmRv
bHBoIExpbiA8cmFuZG9scGhAYW5kZXN0ZWNoLmNvbT4KCkxHVE0uCgpSZXZpZXdlZC1ieTogQW51
cCBQYXRlbCA8YW51cEBicmFpbmZhdWx0Lm9yZz4KCkFwcGxpZWQgdGhpcyBwYXRjaCB0byB0aGUg
cmlzY3Yvb3BlbnNiaSByZXBvLgoKVGhhbmtzLApBbnVwCgoKPiAtLS0KPiBDaGFuZ2VzIGluIHYz
Ogo+IC0gRXhlY3V0ZSBmZW5jZS5pIG9uIGV2ZXJ5IHBsYXRmb3JtLiBQTUEgY2hhbmdlcyBhcmUg
cmFyZSwgc28gdGhlIGNvc3QKPiAgIG9mIGludmFsaWRhdGluZyB0aGUgaW5zdHJ1Y3Rpb24gY2Fj
aGUgZG9lcyBub3QgbWF0dGVyLgo+IC0gUmVuYW1lIGFuZGVzX3BtYV9mbHVzaF9kY2FjaGUoKSB0
byBhbmRlc19wbWFfZmx1c2hfY2FjaGVzKCkgYW5kIGNoYW5nZQo+ICAgdGhlIHN1YmplY3QgZnJv
bSAiZmx1c2ggZGF0YSBjYWNoZXMiIHRvICJmbHVzaCBjYWNoZXMiLCBiZWNhdXNlIGl0IG5vdwo+
ICAgYWxzbyBpbnZhbGlkYXRlcyB0aGUgaW5zdHJ1Y3Rpb24gY2FjaGUuCj4KPiB2MjogPGxpbmsg
dG8gdjIgb24gdGhlIGxpc3Q+Cj4KPiAgcGxhdGZvcm0vZ2VuZXJpYy9hbmRlcy9hbmRlc19wbWEu
YyB8IDIzICsrKysrKysrKysrKysrKysrKysrKysrCj4gIDEgZmlsZSBjaGFuZ2VkLCAyMyBpbnNl
cnRpb25zKCspCj4KPiBkaWZmIC0tZ2l0IGEvcGxhdGZvcm0vZ2VuZXJpYy9hbmRlcy9hbmRlc19w
bWEuYyBiL3BsYXRmb3JtL2dlbmVyaWMvYW5kZXMvYW5kZXNfcG1hLmMKPiBpbmRleCAyOGQzM2Ey
Zi4uYmU2NGUyZDMgMTAwNjQ0Cj4gLS0tIGEvcGxhdGZvcm0vZ2VuZXJpYy9hbmRlcy9hbmRlc19w
bWEuYwo+ICsrKyBiL3BsYXRmb3JtL2dlbmVyaWMvYW5kZXMvYW5kZXNfcG1hLmMKPiBAQCAtMTUs
NiArMTUsNyBAQAo+ICAjaW5jbHVkZSA8c2JpL3Jpc2N2X2lvLmg+Cj4gICNpbmNsdWRlIDxzYmkv
c2JpX2NvbnNvbGUuaD4KPiAgI2luY2x1ZGUgPHNiaS9zYmlfZXJyb3IuaD4KPiArI2luY2x1ZGUg
PHNiaV91dGlscy9jYWNoZS9mZHRfY21vX2hlbHBlci5oPgo+ICAjaW5jbHVkZSA8c2JpX3V0aWxz
L2ZkdC9mZHRfaGVscGVyLmg+Cj4KPiAgc3RhdGljIGlubGluZSBib29sIG5vdF9uYXBvdCh1bnNp
Z25lZCBsb25nIGFkZHIsIHVuc2lnbmVkIGxvbmcgc2l6ZSkKPiBAQCAtMTExLDYgKzExMiwyNCBA
QCBzdGF0aWMgYm9vbCBoYXNfcG1hX3JlZ2lvbl9vdmVybGFwKHVuc2lnbmVkIGxvbmcgc3RhcnQs
IHVuc2lnbmVkIGxvbmcgc2l6ZSkKPiAgICAgICAgIHJldHVybiBmYWxzZTsKPiAgfQo+Cj4gKy8q
Cj4gKyAqIE5vbi1jYWNoZWFibGUgYWNjZXNzZXMgZG8gbm90IHJlbW92ZSB0aGUgbGluZXMgYSBy
ZWdpb24gbGVmdCBpbiB0aGUKPiArICogY2FjaGVzIHdoaWxlIGl0IHdhcyBjYWNoZWFibGUsIHNv
IGZsdXNoIHRoZSBjYWNoZXMgYmVmb3JlIGEgcmVnaW9uCj4gKyAqIGNoYW5nZXMgaXRzIFBNQS4K
PiArICovCj4gK3N0YXRpYyB2b2lkIGFuZGVzX3BtYV9mbHVzaF9jYWNoZXModm9pZCkKPiArewo+
ICsgICAgICAgaWYgKChjc3JfcmVhZChDU1JfTU1TQ19DRkcpICYgTU1TQ19DRkdfQ0NUTENTUl9N
QVNLKSAmJgo+ICsgICAgICAgICAgIChjc3JfcmVhZChDU1JfTURDTV9DRkcpICYgTURDTV9DRkdf
RFNaX01BU0spKQo+ICsgICAgICAgICAgICAgICBjc3Jfd3JpdGUoQ1NSX01DQ1RMQ09NTUFORCwg
TUNDVExDT01NQU5EX0wxRF9XQklOVkFMX0FMTCk7Cj4gKwo+ICsgICAgICAgUklTQ1ZfRkVOQ0Vf
STsKPiArCj4gKyNpZmRlZiBDT05GSUdfRkRUX0NBQ0hFCj4gKyAgICAgICBmZHRfY21vX2xsY19m
bHVzaF9hbGwoKTsKPiArI2VuZGlmCj4gK30KPiArCj4gIHN0YXRpYyB1bnNpZ25lZCBsb25nIGFu
ZGVzX3BtYV9zZXR1cChjb25zdCBzdHJ1Y3QgYW5kZXNfcG1hX3JlZ2lvbiAqcG1hX3JlZ2lvbiwK
PiAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgdW5zaWduZWQgaW50IGVudHJ5
X2lkKQo+ICB7Cj4gQEAgLTI1Nyw2ICsyNzYsOCBAQCBpbnQgYW5kZXNfcG1hX3NldHVwX3JlZ2lv
bnModm9pZCAqZmR0LAo+ICAgICAgICAgaWYgKCFhbmRlc19zYmlfcHJvYmVfcG1hKCkpCj4gICAg
ICAgICAgICAgICAgIHJldHVybiBTQklfRU5PVFNVUFA7Cj4KPiArICAgICAgIGFuZGVzX3BtYV9m
bHVzaF9jYWNoZXMoKTsKPiArCj4gICAgICAgICAvKiBDb25maWd1cmUgdGhlIFBNQSByZWdpb25z
ICovCj4gICAgICAgICBkdF9wb3B1bGF0ZV9jbnQgPSAwOwo+ICAgICAgICAgZm9yIChpID0gMDsg
aSA8IHBtYV9yZWdpb25zX2NvdW50OyBpKyspIHsKPiBAQCAtMzI2LDYgKzM0Nyw4IEBAIGludCBh
bmRlc19zYmlfc2V0X3BtYSh1bnNpZ25lZCBsb25nIHBhLCB1bnNpZ25lZCBsb25nIHNpemUsIHU4
IGZsYWdzKQo+ICAgICAgICAgICAgICAgICByZXR1cm4gU0JJX0VSUl9GQUlMRUQ7Cj4gICAgICAg
ICB9Cj4KPiArICAgICAgIGFuZGVzX3BtYV9mbHVzaF9jYWNoZXMoKTsKPiArCj4gICAgICAgICBy
YyA9IGFuZGVzX3BtYV9zZXR1cCgmcmVnaW9uLCBlbnRyeV9pZCk7Cj4gICAgICAgICBpZiAocmMg
PT0gU0JJX0VJTlZBTCkgewo+ICAgICAgICAgICAgICAgICBzYmlfcHJpbnRmKCJFUlJPUiAlcygp
OiBGYWlsZWQgdG8gc2V0IFBNQUFERFIlZFxuIiwKPgo+IGJhc2UtY29tbWl0OiAzMzI3OTgyMTFl
NzIzMmRhNjAxNThiMDU0NWIyM2M2MWI1MzM4NTE2Cj4gLS0KPiAyLjM0LjEKPgoKLS0gCm9wZW5z
YmkgbWFpbGluZyBsaXN0Cm9wZW5zYmlAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMu
aW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL29wZW5zYmkK
