Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0713F606A31A
	for <opensbi@archiver.kernel.org>; Tue, 22 Dec 2026 05:09:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2n0GmgV4;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=gAq+DaDv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=JoccGB1KKT6crYEebfaRZUuZG7rIq5yvh/jJhXuqDzA=; b=2n0GmgV4LQT374P0/Ow9XU9D9q
	cg1QveeADHybPGS9SVmx41pk5esByvwob41+ro7MVvCmFzt7YcnOI6wAxzozMJExIILxjDj9Nhas3
	HyLmeK+/MTyZtvw3VFlufo0I7PeT1dIxbgzLY72qpURHGX+ItrcBAadayG06GGof4orpwipw4Juds
	Rt86SytZTKEZ7T7NzK7pGJLTvXKwa2awACX8rep4QX44/5UcUDbTc+d29d189VhswdoIpr9uwi42J
	s3i+q0CjLIM62UKDhLvAurq+Z36GDaH1i4xtxGjEcHIm/sbK/Yu2og25wk5heTmGZ/xkGC5eH65ES
	qqW0Mm/Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfs7P-00000009jHR-265h;
	Tue, 22 Dec 2026 05:08:59 +0000
Received: from mail-wm1-x32f.google.com ([2a00:1450:4864:20::32f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfs7M-00000009jGx-0anq
	for opensbi@lists.infradead.org;
	Tue, 22 Dec 2026 05:08:57 +0000
Received: by mail-wm1-x32f.google.com with SMTP id 5b1f17b1804b1-4bdd1aca7c7so757955e9.2
        for <opensbi@lists.infradead.org>; Mon, 21 Dec 2026 21:08:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797916134; cv=none;
        d=google.com; s=arc-20260327;
        b=m2/tTTu64CKq9H6D+HRV6m8uJgXFkf4kAwSAEK50mtiosycY9wL9FpvMVKGPbWyA6o
         XyNqqrdl18PVRTWCSOXEUaKCqOGvYolJdiOOVG13Z/k0KdF+YvbNloSUEC+tv3NkvZnZ
         1UIPf1EBehEeqgJQit9m0pJFgupM3qMB6S7oERdSPG/jPknJnpRCg9PPzsGUPu919JKX
         YuM4bLKfIKP8GNpyOuXRUticUPhZ2FmDwgHGr5pwEIxanXg0QZyCUi4COn3rfeAn9MlU
         kUibUIGbxYEhFOPbNV3RIT9wGwrLY44eRRpyX5PmejVqjRtldVCeS3IKE6BV2SZ4etgY
         p0PQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=QeatkRwyb35EgJaknWxt4UiXcQkg9hgJNbjGfo/fqPM=;
        fh=IoI8GXOeiS22EmgRMwzEvGMGAOkM678H6/04x72+lFw=;
        b=BtWe+6vMNuCGwOfzser/tzli5N/6RXqzviBepMSgq143g6HyvmtnZjpdBUydTO4q5M
         EcKrfQNShk09xOU5yH40nOcN/FUAXjiYzPul04nIqx+pzSfqYwVtthjufO0tfgbfUmfo
         WRNX8EuOxt+XDBj3fn7Jy88VfeKaVQim4V8prmYyEw3nSCfXMXlwO04g9FsRy4djDsDr
         XtEmAqrufCdvMDPiAh+ee52kvFvM0VEjUTYpNErLDgBlohfK124gXP9VzdeE40Gyawm7
         Jz8PHHA7DvVcYav7+tqe+QKR5ichU1En8VAfXiD2fcIWzOWnSc4AZ6dsScP5aaeAL9DC
         puuA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1797916134; x=1798520934; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QeatkRwyb35EgJaknWxt4UiXcQkg9hgJNbjGfo/fqPM=;
        b=gAq+DaDv8t06ZzgUKGkZw38EMHRo1yvIToDdZDGFyBATCl+jkvW1ltL8gU8MABUTtx
         qlaj9LtcK4bPnDC0aBOWcGGo9nHenlkRSvTMYPhrtLRrPfmNHqXSRODJAS8iCMlS3l6k
         bhgsug9yj42hhguIy/GwmaCRuIx237UPfphJUjEuBjnpA9FcRQFBUN6BmWvRUe6m6mdR
         c8XIbjNvULk/l5eMH0fKGtxtBbuf6zcmxqPdDTmaUnq+mJ1kKyj6BATuwznbrZfBs3sH
         OiXeGDjZMPTWCgpuKZjSiF0HiLHKH/71JBkUnAogNlUHf9FnPM3lpEKdR3AZY3+L3MKh
         tVHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797916134; x=1798520934;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QeatkRwyb35EgJaknWxt4UiXcQkg9hgJNbjGfo/fqPM=;
        b=V9LvFeRZN2so7/jn+QE5ublw5S5ubGpdpCR/qOexDpB99O88JdJ63M5uIJPNcyQdud
         bMOyNT+WgRmD32A6V2SQne46uk3elcrYz+SsoyZ9O/hI/3570qy/2I1oQz4RSmP3Up0i
         PHPXvaBy9ruSIvMVhYDI4WHGOxZNX8eRDaP6oImdmWH7kAh89+sh/uRC73HF+JNpXM+7
         rnbwk8BdXLQ6JLg1mNUQXqXTswYT4zd+9u3cWkRUHZij4rdLoDpmGsX2vkwIA2nIYIz1
         ewY+Rw8dAyvbOlB0j+dI5RFy1QiL8XZ/nD6aADuCh/cXu5ju7RXkrUG7pGJLUrGOG3gA
         9+Qw==
X-Gm-Message-State: AB4q+uFn5kNaD2BIz9ubjwauU/6M6xds7FJUmso7UQCAJueeQEZm4hym
	gtHjsIA+g9PRMLrDoDQEanis51gZvi4pefOUEKUgw8AWMi/Nza5wwtJ486mDcHE/Go54f0krmSD
	beguBtiIkL0kiveLnSe46KvjO+0O5HrVRrCPM3xjdrDcFN4Niv5v1YlU=
X-Gm-Gg: AZFdTZdeHV+M/9Gn34jz5MS3J37OloIiqW/KP9BHT1NhBhU77PF5+3L2UaYlLVZkr7T
	YBNxgNsDL3IsK2Sif9YIEUcr9sZNxe1/khTz3IQJ0SZwnJxxDy/ii4iyXd6kMiBl7q54BTzw4DI
	BHGQNAd3cQqUdLTItZTXrMOelqZDQwbd6bfQ86gGaOhhdKETk5Fg0G1qwhuhuiwInHAhlEGb4jQ
	qwbRAxF1nDWnX4auF98JYftkYbgPJiWn4JAdA9JxqNSQKoWUpiFC9yho+VVtG79HxTnWygUX4EV
	ZZIn+8aCnOw1hEjl+ojDYsaLIfNM5InX4S2pIfa/F6fWd2S4epr/hsSyYtFv0xHALwvdIRiEwOl
	QvIp9TaN+VLYtDtzHU1l7BEeNc8EM6Rp3x0W4LjR+ATGbVrm3AaQPRWl8Jnp5uxtca7MlmXxgFx
	dNmyA4p6UpzfglTGYfnicTJ/bkU2bH2/xrUFxoygMcrY0DY9G7xzVj82LFou62Oqv68RkiryOst
	OGgXA==
X-Received: by 2002:a05:600c:310e:b0:4bc:3ac7:ad24 with SMTP id
 5b1f17b1804b1-4bdcf8cc5f5mr15288595e9.19.1797916134101; Mon, 21 Dec 2026
 21:08:54 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <1797352694.8631fc262581453bbf619ec5b2062170.1a27a91a237000ea6e@vates.tech>
In-Reply-To: <1797352694.8631fc262581453bbf619ec5b2062170.1a27a91a237000ea6e@vates.tech>
From: Anup Patel <anup@brainfault.org>
Date: Tue, 22 Dec 2026 10:38:42 +0530
X-Gm-Features: Aa3M54pdyJBjO2AV1D2ijOn8OPYvD6drOPHrnUvN1eC42TUWokTOhYk2BCfIauk
Message-ID: <CAAhSdy188o+N798b2YvrVfs_yQxvaHb9qmtTa2ANiav6t02Snw@mail.gmail.com>
Subject: Re: [PATCH] lib: utils/fdt: Fail APLIC parsing on an invalid IMSIC node
To: Baptiste Le Duc <baptiste.le-duc@vates.tech>
Cc: opensbi@lists.infradead.org, Inochi Amaoto <inochiama@gmail.com>, 
	oleksii.kurochko@gmail.com
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_210856_208501_E7D09547 
X-CRM114-Status: GOOD (  23.62  )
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

T24gVHVlLCBEZWMgMTUsIDIwMjYgYXQgMTA6MDjigK9QTSBCYXB0aXN0ZSBMZSBEdWMKPGJhcHRp
c3RlLmxlLWR1Y0B2YXRlcy50ZWNoPiB3cm90ZToKPgo+IFNpbmNlIGNvbW1pdCA2ZjhiY2FlNGNi
MTIsIGZkdF9wYXJzZV9hcGxpY19ub2RlKCkgdXNlcyB0aGUgSU1TSUMgZm91bmQgYnkKPiBmZHRf
YXBsaWNfZmluZF9pbXNpY19ub2RlKCkgb25seSB3aGVuIGl0IHJldHVybnMgMCwgYW5kIGlnbm9y
ZXMgYW55IG90aGVyCj4gdmFsdWUuIEFuIElNU0lDIG5vZGUgd2hpY2ggZmFpbHMgZmR0X3BhcnNl
X2ltc2ljX25vZGUoKSBvcgo+IGltc2ljX2RhdGFfY2hlY2soKSB3aXRoIFNCSV9FSU5WQUwgaXMg
dGh1cyBza2lwcGVkIHdpdGhvdXQgYW55IG1lc3NhZ2UsIGFzCj4gaWYgdGhlcmUgd2VyZSBubyBJ
TVNJQy4gVGhlIHJpc2N2LGNoaWxkcmVuIHdhbGsgaW4KPiBmZHRfYXBsaWNfZmluZF9pbXNpY19u
b2RlKCkgZG9lcyB0aGUgc2FtZTogdGhlIG5leHQgY2hpbGQncyByZXN1bHQKPiBvdmVyd3JpdGVz
IHRoZSBlcnJvci4KPgo+IFRoZSBJTVNJQyBkcml2ZXIgcHJvYmVzIE0tbGV2ZWwgbm9kZXMgb25s
eSwgc28gdGhpcyBsb29rdXAgaXMgdGhlIG9ubHkKPiBjaGVjayBvZiBhbiBTLWxldmVsIElNU0lD
IG5vZGUuIFdoZW4gc3VjaCBhIG5vZGUgaXMgaW52YWxpZCwgT3BlblNCSSBib290cwo+IHdpdGhv
dXQgcHJvZ3JhbW1pbmcgc21zaWFkZHJjZmcgYW5kIHNtc2lhZGRyY2ZnaCwgYW5kIGhhbmRzIHRo
ZSBkZXZpY2UgdHJlZQo+IG92ZXIgdW5jaGFuZ2VkIHRvIHRoZSBuZXh0IHN0YWdlLCBpbnN0ZWFk
IG9mIGZhaWxpbmcgdGhlIGJvb3QgYXMgaXQgZGlkCj4gYmVmb3JlIGNvbW1pdCA2ZjhiY2FlNGNi
MTIuCj4KPiBSZXR1cm4gU0JJX0VJTlZBTCBmcm9tIGZkdF9wYXJzZV9hcGxpY19ub2RlKCkgd2hl
biB0aGUgSU1TSUMgbm9kZSBpcwo+IGludmFsaWQsIGFuZCBzdG9wIHRoZSByaXNjdixjaGlsZHJl
biB3YWxrIG9uIGl0Lgo+Cj4gRml4ZXM6IDZmOGJjYWU0Y2IxMiAoImxpYjogdXRpbHMvaXJxY2hp
cDogYWx3YXlzIHBhcnNlIG1zaSBpbmZvcm1hdGlvbiBmb3IgZWFjaCBhcGxpYyBkZXZpY2UiKQo+
IFNpZ25lZC1vZmYtYnk6IEJhcHRpc3RlIExlIER1YyA8YmFwdGlzdGUubGUtZHVjQHZhdGVzLnRl
Y2g+Cj4gLS0tCj4gUmVwcm9kdWNlciBvbiBRRU1VIHZpcnQsYWlhPWFwbGljLWltc2ljLGFpYS1n
dWVzdHM9MzogZHVtcCB0aGUgRFQsIHNldAo+IHJpc2N2LGd1ZXN0LWluZGV4LWJpdHMgb2YgdGhl
IFMtbGV2ZWwgSU1TSUMgbm9kZSB0byA2MCBhbmQgYm9vdCB3aXRoCj4gLWR0Yi4gV2l0aG91dCB0
aGlzIHBhdGNoLCBPcGVuU0JJIGJvb3RzIHRvIFMtbW9kZSBhbmQgbGVhdmVzIHNtc2lhZGRyY2Zn
Cj4gYW5kIHNtc2lhZGRyY2ZnaCBhdCAwLiBXaXRoIGl0LCBpbml0X2NvbGRib290IGZhaWxzIHdp
dGggZXJyb3IgLTMsIGFzIGl0Cj4gZGlkIGJlZm9yZSBjb21taXQgNmY4YmNhZTRjYjEyLgo+Cj4g
Qm9vdGluZyB3aXRoIGFpYT1hcGxpYyAoZGlyZWN0IGRlbGl2ZXJ5IG1vZGUpLCBhbmQgd2l0aCBh
IERUIHdob3NlCj4gUy1sZXZlbCBBUExJQyBoYXMgbm8gbXNpLXBhcmVudCwgYmVoYXZlcyBhcyBi
ZWZvcmUuCgpBcHBsaWVkIHRoaXMgcGF0Y2ggdG8gdGhlIHJpc2N2L29wZW5zYmkgcmVwby4KClRo
YW5rcywKQW51cAoKCj4gLS0tCj4gIGxpYi91dGlscy9mZHQvZmR0X2hlbHBlci5jIHwgNiArKysr
Ky0KPiAgMSBmaWxlIGNoYW5nZWQsIDUgaW5zZXJ0aW9ucygrKSwgMSBkZWxldGlvbigtKQo+Cj4g
ZGlmZiAtLWdpdCBhL2xpYi91dGlscy9mZHQvZmR0X2hlbHBlci5jIGIvbGliL3V0aWxzL2ZkdC9m
ZHRfaGVscGVyLmMKPiBpbmRleCBlZWFlNzAwZi4uYzUwNmFmNDYgMTAwNjQ0Cj4gLS0tIGEvbGli
L3V0aWxzL2ZkdC9mZHRfaGVscGVyLmMKPiArKysgYi9saWIvdXRpbHMvZmR0L2ZkdF9oZWxwZXIu
Ywo+IEBAIC02MjksNyArNjI5LDcgQEAgc3RhdGljIGludCBmZHRfYXBsaWNfZmluZF9pbXNpY19u
b2RlKGNvbnN0IHZvaWQgKmZkdCwgaW50IG5vZGVvZmYsCj4gICAgICAgICAgICAgICAgICAgICAg
ICAgcmV0dXJuIG5vZmY7Cj4KPiAgICAgICAgICAgICAgICAgcmMgPSBmZHRfYXBsaWNfZmluZF9p
bXNpY19ub2RlKGZkdCwgbm9mZiwgaW1zaWMsIG1tb2RlKTsKPiAtICAgICAgICAgICAgICAgaWYg
KCFyYykKPiArICAgICAgICAgICAgICAgaWYgKCFyYyB8fCByYyA9PSBTQklfRUlOVkFMKQo+ICAg
ICAgICAgICAgICAgICAgICAgICAgIGJyZWFrOwo+ICAgICAgICAgfQo+Cj4gQEAgLTY4NSw2ICs2
ODUsOCBAQCBpbnQgZmR0X3BhcnNlX2FwbGljX25vZGUoY29uc3Qgdm9pZCAqZmR0LCBpbnQgbm9k
ZW9mZiwgc3RydWN0IGFwbGljX2RhdGEgKmFwbGljKQo+ICAgICAgICAgICAgICAgICAgICAgICAg
IHJldHVybiBTQklfRUlOVkFMOwo+ICAgICAgICAgICAgICAgICBhcGxpYy0+bXNpY2ZnX21tb2Rl
LmhoeHMgLT0gMjQ7Cj4gICAgICAgICAgICAgICAgIGFwbGljLT5tc2ljZmdfbW1vZGUuYmFzZV9h
ZGRyID0gaW1zaWMucmVnc1swXS5hZGRyOwo+ICsgICAgICAgfSBlbHNlIGlmIChyYyA9PSBTQklf
RUlOVkFMKSB7Cj4gKyAgICAgICAgICAgICAgIHJldHVybiByYzsKPiAgICAgICAgIH0KPgo+ICAg
ICAgICAgcmMgPSBmZHRfYXBsaWNfZmluZF9pbXNpY19ub2RlKGZkdCwgbm9kZW9mZiwgJmltc2lj
LCBmYWxzZSk7Cj4gQEAgLTY5OCw2ICs3MDAsOCBAQCBpbnQgZmR0X3BhcnNlX2FwbGljX25vZGUo
Y29uc3Qgdm9pZCAqZmR0LCBpbnQgbm9kZW9mZiwgc3RydWN0IGFwbGljX2RhdGEgKmFwbGljKQo+
ICAgICAgICAgICAgICAgICAgICAgICAgIHJldHVybiBTQklfRUlOVkFMOwo+ICAgICAgICAgICAg
ICAgICBhcGxpYy0+bXNpY2ZnX3Ntb2RlLmhoeHMgLT0gMjQ7Cj4gICAgICAgICAgICAgICAgIGFw
bGljLT5tc2ljZmdfc21vZGUuYmFzZV9hZGRyID0gaW1zaWMucmVnc1swXS5hZGRyOwo+ICsgICAg
ICAgfSBlbHNlIGlmIChyYyA9PSBTQklfRUlOVkFMKSB7Cj4gKyAgICAgICAgICAgICAgIHJldHVy
biByYzsKPiAgICAgICAgIH0KPgo+ICAgICAgICAgZm9yIChkID0gMDsgZCA8IEFQTElDX01BWF9E
RUxFR0FURTsgZCsrKSB7Cj4KPiAtLS0KPiBiYXNlLWNvbW1pdDogODZmNDA1YTcwMjk1NDUzMDhk
NDA2YzE5OTI3MjI0MDdhY2E4MzFmMAo+IGNoYW5nZS1pZDogMjAyNjEyMTUtYjQtYXBsaWMtaW52
YWxpZC1pbXNpYy01OTI1ZmQxMDM3NjUKPgo+IEJlc3QgcmVnYXJkcywKPiAtLQo+IEJhcHRpc3Rl
IExlIER1YyA8YmFwdGlzdGUubGUtZHVjQHZhdGVzLnRlY2g+Cj4KCi0tIApvcGVuc2JpIG1haWxp
bmcgbGlzdApvcGVuc2JpQGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVh
ZC5vcmcvbWFpbG1hbi9saXN0aW5mby9vcGVuc2JpCg==
