Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D17E1606A31A
	for <opensbi@archiver.kernel.org>; Wed, 23 Dec 2026 06:24:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=g+4JlWzl;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=eQa4XL/k
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=KHEkMjnhl+b79Et7DgifCi4oAIa8bLKF1spmxdKCfOc=; b=g+4JlWzllo32QeWhxMu1e2uH6Q
	7LhzMnohMoWKVJISfM/h4k6V3T63mxfvrKt3U4z6O1ox/Z4GbRzA7ZTZe9Z0xOTLlW+WdV/rakMTP
	O8A7vJ951yKLrMPbSnw3Flbyz/eQBGVkLdn8JPUju2qBnVXggAc5iMczXwVDx8oqllpauUE3mjld9
	tJEwXC9W63jvOBJOJ7abPY6H2vNco9wH3ApwiycwZZABl2OSCUxnnsKBQRg0UGICIOdVevO+SyVnq
	rTxdpRGYrbZ68SnM1nhR1bl0yQHZ0Lie8GG5ct63pGJMGh7uUBFFXHdcmkTd6TMa+wLE+vbkw1TRD
	blw9zwdQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgFmH-0000000CZw1-1uI7;
	Wed, 23 Dec 2026 06:24:45 +0000
Received: from mail-wr1-x42a.google.com ([2a00:1450:4864:20::42a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgFmF-0000000CZvB-1Jpa
	for opensbi@lists.infradead.org;
	Wed, 23 Dec 2026 06:24:44 +0000
Received: by mail-wr1-x42a.google.com with SMTP id ffacd0b85a97d-4efc9afdbe8so963330f8f.1
        for <opensbi@lists.infradead.org>; Tue, 22 Dec 2026 22:24:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798007081; cv=none;
        d=google.com; s=arc-20260327;
        b=Ins6CHnTPwwDctiiLk6jMfwQeiH/C1ra1hiJhmXCWhkujmhzKpMS+O1cW5/GHWvMtw
         014HBmqAEm6PDsXtdiewUTvs2IJWmnAlcc9RaaBa/3X69l1PteK36mEy9iN4yLbWyZPM
         YFDTBA3bxuHUAQRbC1yhLlSCvNvHczWGTNmnXJblVDhqzmJBrejhlCT6hHk7/xF6tPfa
         MJ9fvTtTkTOn1PuMD6EuKVp2ng/7rOJIM1tKiN1g3lFKF+kK8AF1whMHT3z+hbTJEXxB
         k94F3+hYdlMf+K8dLLZsCnMkvIZhUCCXO1CtCz1443Jy89aFzKTBtC0/mmsHGUdwciX5
         LcFA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=+Cx1dmVzSosz8Kj5j//2RRN/FJ0JsyL/Vtfa/g6wZDY=;
        fh=KrYJhzZvIgXYjgi9IqeDq7QDVTAAX0EvLn/l70df43w=;
        b=KtDaVn/GlfPiIdw7d0AwkBJ0YXX6iFSXkTiE9ZW4dMhp71l452wfTQzLLFL35xAFLp
         GgGWYXa3S1LhR0mZqUWBGoPeLnAF+CBBUcbHeB8v3hD7TtZ0FGjVUCsOsMtArqc9rK2q
         mJhdGc7Sxa1lUwG7/m1y5ON/IZ2S02YBHuFrX1ovBovBbswhMCRX2z0Viv0Rdjh3FrV5
         LKf0LfMQzpcbEfnBBP06tLjGcamPW7YDkuh/0iGTPQLxTeIjaIe7QOUi8Ee0QMH4He4M
         Ny0lrx0hQnkLzHLyH4q80fgDSFIYqLEUh2s24Ox5xfqNfKWpWCDqgSjlZtGMr9i9G/hi
         BZ9Q==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1798007081; x=1798611881; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+Cx1dmVzSosz8Kj5j//2RRN/FJ0JsyL/Vtfa/g6wZDY=;
        b=eQa4XL/kgw8niWT0srwsZVHSzhZ9hYjqvL2UWSEZpUEIahtQPyRbV7o2tRBJwZa/Vm
         k0dh+wMhQTYUcddB8YkAaAhXgi/6b7S0HgfK1ALrPjLEI4q7B75ItJInSyXhXlaOVm2m
         fdoh1Gc/XqehHCt8xXgBvfaJyOTc3OO3FMpE17vvCOLa0P2ncP0jgB+qRAf49ewFX1Dc
         RoL937tMRb2yLBuVRadGcIDs1tpjXd1fTmvdisRaIvFByTgW1YRBAm4xFHP6hRA1jHS8
         il0Kzpq07J7KdyChUqGlWZq8ASh3bc3G7UKgeMPK2Zv1jtnRD6NVujKgrmpKrx5GpljC
         o4AA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798007081; x=1798611881;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+Cx1dmVzSosz8Kj5j//2RRN/FJ0JsyL/Vtfa/g6wZDY=;
        b=P2tGqY7gJ+Lh4OpvCATBKS0gY4FGM1mBPGEx+cZUU8RXSMOLvajQyUq6qi3j1pjweQ
         Uwd8uPt/oqKdCWGj6aupBew+u5hr1QZdjOD6i5VrYXAbsfXWeCysy374s69wRYd8wUBc
         /RyBhumFzggdfU1SOl4D+FZfENNZWqcXxxFuuDzLeZTljHtlL7RUiLQSaCZ5mGpz43Oy
         8nskGJJjng7b/mq0RrcoS8SxyBcjZhaPGCEmacG9do0rhzkh0rkIyARhbc2JBRsxXhd3
         tu3mv14YXQF7EJ0nZlIcofXpspk+7TAXGULHCvWewWpqCLzGqOTBmHMlDTfGfQr2nflh
         13XQ==
X-Gm-Message-State: AB4q+uFkS1UnbZzktJgBDL9cLLyx4hRPPsD9rCnfJDo15sxP650QuCkf
	5oE5bip8DYroPZkQkuKFCMzX0sWZjki78DLheyg+SK3+YTx+quVWxrLWJywUaVJmVNVF5OqqO3A
	gExVzILo/KU9nXjLkZ2lVPvWBRyL7A2PlCoY0rlf5nNZ2t9rlIhC7cbBXgw==
X-Gm-Gg: AZFdTZcQzPye9auXUNnYJzsdrYULaNKIjgrAZx7UNnQA7OctoKb+uNlDVJeXbdhZ+Br
	JA1Y81ubT2RSu5WDQy4ZejN86C8WIebPBhua/vfMeSIX8rc8rYw0oIXpWBHBhoDEA/WzPuKt4sc
	C7SkcCihwvlfNu5rhb8Y8qepeNLlZRztWWDZpAKwPUuxXppdnYuWUas9I6FPH7pL7Caa38Q9oru
	7ooqQZhg8P25n0AgTbtWTT8bkCcpzXHK8iNBptn5sWn840jV5Gzuqp1QSCbrZplUxlAReFUTTPq
	l4hHc5a9e/3f6UJzdtQrBpAwrtAPi0+4VXIg4cDfOWyqIJK6B3Wf6SjBjDTIG18hWZ9blsmHtCQ
	2RgDIhEDQmC4yJWOWZtXyFBTNmUBlj/2EyeDFMfs0yw0BHa+i6evre/Dfrhww1m8lRFasYtGBUl
	i4l9YgLdfF0pO2xCbK9o6XH1piD9EHJZOHisvRuWrMiIbHv9VSlyrQNhcahacAb9n/BjoVFV1Ks
	MpozvhZNRlsHbfAfmp9XXqb8xo=
X-Received: by 2002:a05:6000:4282:b0:4ef:fa3f:b13d with SMTP id
 ffacd0b85a97d-4effbcba2e3mr8020153f8f.20.1798007081471; Tue, 22 Dec 2026
 22:24:41 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261222184840.1398032-1-pawandeep.oza@oss.qualcomm.com>
In-Reply-To: <20261222184840.1398032-1-pawandeep.oza@oss.qualcomm.com>
From: Anup Patel <anup@brainfault.org>
Date: Wed, 23 Dec 2026 11:54:29 +0530
X-Gm-Features: Aa3M54oC1qFiHdL-_H9w3dlqeyaxBhnE9Me7W2CKRvdPlyOyBFDfj30CtnO4H9w
Message-ID: <CAAhSdy0HCaCE=jXKUciJQRCkNLCqPVzTFUy+ZMtFnxYmk+6mjQ@mail.gmail.com>
Subject: Re: [PATCH v2 1/3] lib: sbi: Add atomic_raw_add_return() helper
To: Pawandeep Oza <pawandeep.oza@oss.qualcomm.com>
Cc: opensbi@lists.infradead.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_222443_368857_0A66BDBB 
X-CRM114-Status: GOOD (  19.36  )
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
X-Spam-Status: No, score=-15.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gV2VkLCBEZWMgMjMsIDIwMjYgYXQgMTI6MTjigK9BTSBQYXdhbmRlZXAgT3phCjxwYXdhbmRl
ZXAub3phQG9zcy5xdWFsY29tbS5jb20+IHdyb3RlOgo+Cj4gRnJvbTogT3phIFBhd2FuZGVlcCA8
cGF3YW5kZWVwLm96YUBvc3MucXVhbGNvbW0uY29tPgo+Cj4gQWRkIGF0b21pY19yYXdfYWRkX3Jl
dHVybigpLCB3aGljaCBhdG9taWNhbGx5IGFkZHMgYSB2YWx1ZSB0byBhIDMyLWJpdAo+IHVuc2ln
bmVkIHZhcmlhYmxlIGFuZCByZXR1cm5zIHRoZSBuZXcgdmFsdWUuIEl0IGlzIGJ1aWx0IG9uCj4g
X19hdG9taWNfYWRkX2ZldGNoKCkgd2l0aCByZWxheGVkIG9yZGVyaW5nLCB3aGljaCBjb21waWxl
cyB0byBhIHNpbmdsZQo+IGFtb2FkZC53IG9uIFJJU0MtVi4KPgo+IFNpZ25lZC1vZmYtYnk6IE96
YSBQYXdhbmRlZXAgPHBhd2FuZGVlcC5vemFAb3NzLnF1YWxjb21tLmNvbT4KPiAtLS0KPiAgaW5j
bHVkZS9zYmkvcmlzY3ZfYXRvbWljLmggfCA4ICsrKysrKysrCj4gIGxpYi9zYmkvcmlzY3ZfYXRv
bWljLmMgICAgIHwgNiArKysrKysKPiAgMiBmaWxlcyBjaGFuZ2VkLCAxNCBpbnNlcnRpb25zKCsp
Cj4KPiBkaWZmIC0tZ2l0IGEvaW5jbHVkZS9zYmkvcmlzY3ZfYXRvbWljLmggYi9pbmNsdWRlL3Ni
aS9yaXNjdl9hdG9taWMuaAo+IGluZGV4IGM1YWEwNWU0Li4zMDkzMzg0NyAxMDA2NDQKPiAtLS0g
YS9pbmNsdWRlL3NiaS9yaXNjdl9hdG9taWMuaAo+ICsrKyBiL2luY2x1ZGUvc2JpL3Jpc2N2X2F0
b21pYy5oCj4gQEAgLTY3LDQgKzY3LDEyIEBAIGludCBhdG9taWNfcmF3X3NldF9iaXQoaW50IG5y
LCB2b2xhdGlsZSB1bnNpZ25lZCBsb25nICphZGRyKTsKPiAgICovCj4gIGludCBhdG9taWNfcmF3
X2NsZWFyX2JpdChpbnQgbnIsIHZvbGF0aWxlIHVuc2lnbmVkIGxvbmcgKmFkZHIpOwo+Cj4gKy8q
Kgo+ICsgKiBBdG9taWNhbGx5IGFkZCB0byBhIDMyLWJpdCB1bnNpZ25lZCB2YWx1ZSBhbmQgcmV0
dXJuIHRoZSBuZXcgdmFsdWUuCj4gKyAqIEBwdHI6IGFkZHJlc3Mgb2YgdGhlIHZhbHVlIHRvIG1v
ZGlmeQo+ICsgKiBAaW5jOiB2YWx1ZSB0byBhZGQKPiArICovCj4gK3Vuc2lnbmVkIGludCBhdG9t
aWNfcmF3X2FkZF9yZXR1cm4odm9sYXRpbGUgdW5zaWduZWQgaW50ICpwdHIsCj4gKyAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICB1bnNpZ25lZCBpbnQgaW5jKTsKCkl0IHdvdWxkIGJl
IGJldHRlciB0byBzdXBwb3J0IGF0b21pYyBhZGQgb24gInVuc2lnbmVkIGxvbmciIGp1c3QgbGlr
ZQpvdGhlciBhdG9taWNfcmF3X3h5eigpIGZ1bmN0aW9ucy4gSSB3aWxsIHVwZGF0ZSBpdCBhdCB0
aGUgdGltZSBvZiBtZXJnaW5nLgoKPiArCj4gICNlbmRpZgo+IGRpZmYgLS1naXQgYS9saWIvc2Jp
L3Jpc2N2X2F0b21pYy5jIGIvbGliL3NiaS9yaXNjdl9hdG9taWMuYwo+IGluZGV4IGQ5YWJlMzQz
Li4yYzlmODdmNyAxMDA2NDQKPiAtLS0gYS9saWIvc2JpL3Jpc2N2X2F0b21pYy5jCj4gKysrIGIv
bGliL3NiaS9yaXNjdl9hdG9taWMuYwo+IEBAIC0xODksMyArMTg5LDkgQEAgaW50IGF0b21pY19j
bGVhcl9iaXQoaW50IG5yLCBhdG9taWNfdCAqYXRvbSkKPiAgewo+ICAgICAgICAgcmV0dXJuIGF0
b21pY19yYXdfY2xlYXJfYml0KG5yLCAodW5zaWduZWQgbG9uZyAqKSZhdG9tLT5jb3VudGVyKTsK
PiAgfQo+ICsKPiArdW5zaWduZWQgaW50IGF0b21pY19yYXdfYWRkX3JldHVybih2b2xhdGlsZSB1
bnNpZ25lZCBpbnQgKnB0ciwKPiArICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIHVu
c2lnbmVkIGludCBpbmMpCj4gK3sKPiArICAgICAgIHJldHVybiBfX2F0b21pY19hZGRfZmV0Y2go
cHRyLCBpbmMsIF9fQVRPTUlDX1JFTEFYRUQpOwo+ICt9Cj4gLS0KPiAyLjQzLjAKPgoKT3RoZXJ3
aXNlLCBMR1RNLgoKUmV2aWV3ZWQtYnk6IEFudXAgUGF0ZWwgPGFudXBAYnJhaW5mYXVsdC5vcmc+
CgpBcHBsaWVkIHRoaXMgcGF0Y2ggdG8gdGhlIHJpc2N2L29wZW5zYmkgcmVwby4KClRoYW5rcywK
QW51cAoKLS0gCm9wZW5zYmkgbWFpbGluZyBsaXN0Cm9wZW5zYmlAbGlzdHMuaW5mcmFkZWFkLm9y
ZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL29wZW5zYmkK
