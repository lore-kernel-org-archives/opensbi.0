Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B5DD606A31F
	for <opensbi@archiver.kernel.org>; Tue, 29 Dec 2026 03:05:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=X7E3fKn0;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=q/FHjd7F
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=dfq25w7sylrb0Gun5MSRAK7iGux2OA93UfDQRJ8JM1o=; b=X7E3fKn0+pzTe2arApbtbM8dHH
	8qUJWHQyrt0d9FFiJTMK9P5GPoKl/2R89F7DtVNFM9QrlGwOydmNz6tXT+UWFDcfqoaP6jcjyCk6W
	KwBkB+kjS2uUWLLZgdGitveyyzQL/UEIbXFVb7qx0pSZtvcmmrYVSUoWGAokyFsC5+Wf2Iezx9G9t
	UpMGtJVFWwzohxp0ahii2fNzf132mY0vo2IR1ors7zly9TuROICZpMP2VVFQgRhngHjVqWH4WifBj
	RcfYYp1kUjx0q7RinHIPTq8xHSZjRKM2maiksoV9yLoI+opai1wb3xBXv+vwkZaZcwHammzKf46iL
	j3AMzZAQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiNWN-00000003Kr7-0gba;
	Tue, 29 Dec 2026 03:05:07 +0000
Received: from mail-wm1-x32c.google.com ([2a00:1450:4864:20::32c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiNWK-00000003Kou-1nvT
	for opensbi@lists.infradead.org;
	Tue, 29 Dec 2026 03:05:05 +0000
Received: by mail-wm1-x32c.google.com with SMTP id 5b1f17b1804b1-4bd84544573so38940015e9.0
        for <opensbi@lists.infradead.org>; Mon, 28 Dec 2026 19:05:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798513502; cv=none;
        d=google.com; s=arc-20260327;
        b=VEzw2P1/+d/x4JkQKHt2+TjwnxpaBvHxKgTT2KcKHYRmYQ24IWsKq7uFnc4gb4qtUL
         LtXNPRNCzaLcuYFmeilnKKuem5gZYUxKHtKlQpbR1eX1C4O6gm5dX0RDiahVXBXoQl+X
         IQkenGL41/Z61QJA21WgGq5Nvq6ppFY0Rg4Q9LgPs0TZ/1KSwSM+WU2a8ZiHhQ5OEaPH
         Xb5sTZjFahldFNYYnE7gH4Lb5TuShqrTd5xoHjXTkCw8LydAmazeDyYDDb2miy/A0i30
         5bTNZqx86F3wfITAAZdndmQL8NTA3AbHjwMO+sm9LQIILhZvAA0b0frXi2oOcBbA1NrW
         kQDw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Aejom2tCsAMf8SUnILS9c/rwI6V/a2asKZG2JCH1uD8=;
        fh=0zT0KIhzoSwcNHB1qjkFnm3a0fIlWkoMaRsX5JMO/sA=;
        b=rgpBCQOqNo7+8i6XWTpAJy3szPog2cPscmnzXKiChRvx2L10wfwne+SdiWxBMD47gd
         4ATvKjg5nxE/EGyY1HoJ2iNliXX0DLLcdjumRblXvxKYxRytR1UcZQn7RO7DDZ7mfzOv
         5xta8ly6RmF4hPvyabMM8Od0ybtRTwbmnSKJKSM/l2X7OwdoYfyQPrk+CEmvhXLDMgUp
         jVNodBcwlxfTdDh4YMy66afFk2sKyaVypJOzFkQzKEea4ZAUzv5FBHoBqun/DWz+6Afj
         ONvUWdFF7dUACEaFBbQeufClRYQfWYVdyqN0dNHDGpiXMCIcyMu4fi8HhPeqPfs3ol9C
         yQVQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1798513502; x=1799118302; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Aejom2tCsAMf8SUnILS9c/rwI6V/a2asKZG2JCH1uD8=;
        b=q/FHjd7FCn62dOY59EDClBLHeLg5x3Nxw31Cp+Ks1vMvRJVpYhTvG3N9IngXU6QyA1
         m2wIX28iT+xmV4N+ngW1GuafWjykqmDwsCEQl1YO6ORzUMkpox2LgU77iKmnJguL0gjG
         gWY2KwtJhZF78IR7sLolTF6+Hi18uPhznsprHRqwEDaRVytrK7elbBcxBdyYS/U7LwBd
         Pe3GtxlCyiOOOPz0zpAyYiJjn3QvEETb9LFR9oeubD4hHPUASWx7JqGRjEQOOuQueJkR
         moAYfuNT+/Z34f8O9uzvBT4GaF13qSZX/VDaMqxgARpMf001zMqYws8w/vdXsWFjyQqs
         NAJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798513502; x=1799118302;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Aejom2tCsAMf8SUnILS9c/rwI6V/a2asKZG2JCH1uD8=;
        b=J702rTA87t9YjskgC+3KyOv/h1FU44vmNFcF7EhsnxDkP/v+yFSN3INwV+N58gRlpi
         wMBiZdJinN9NDaFLovtpoNfTQLKspwF7SMfjTmXaw72LxvLW+O4UCfWQNCVF5Y0jzLce
         20T0QwUB7It3/ZXswI0yHqSiDlfg2L7y1DdMB5kLJc1tMzBoULGqR8rgKnda13mWbCco
         b9K/KMI9LE5IvfSh+ZbtJ7/iQKaBOLWW36x/Z7kYgBWlCdGzy7ZN4rlRFhte6Ry9awfy
         CrPc+oWbKYPkTgZXdVpVwjtpvTUM4rjTS65bopAkx67YHZzLJ4K4fnXhTzxN/tWC8en9
         4kgQ==
X-Gm-Message-State: AB4q+uGtRZkqvXeTS/zA+HPuAMYtoUn1sa/TcGaGXKR0NXv7VPYA4URY
	FvYic8H4ZwqvKPhsXtrVq2oxH3EPFpQC5jcVsv7+Rsj+f4LeUxDWo3pxc299+jl8vR9XkEiATIq
	cl5l5OEU0HvZQXUY85QWvMfKZkMwH2gqktzoYzXJUKOxALqYAdssf
X-Gm-Gg: AZFdTZemL7x5uJ2FG+MvpBL8ZL/ayniFbPFc1I8CAUVvDwrMbv1HfaYN1RGKgLeiMeb
	Y4BJUCg7VZYacomNQbycLJXWqWf0m8vKILKbgO7sYjlenYgwVIYLYRT14UgWpDncPuRVfaWFrVt
	U9YXn2C/HWkL1vfoiYr965jNzLdaH6WX8FLWNIxPCEYpcUy1LiAMU5F/b+24YvLV6TyFWQulTeT
	dKJe9RA727ODe+Kz4hs7zVPKkRRgJ1ezwNIUyTlFneQGY86Xzhy/YS5qafXqIpuOyPgkkSmt68S
	qFcuxvOvHaUqQYIw/gj9UcmDCZAId5kwwNx4XTedLMVlX5koheXtue0qsRqZcWH8GhDVWHyjO2h
	xxYfM93Ir/c56CMtU41b/tVpwALZQ23JxmyJFpyO9W+yfU8licMl0WMZAeVkC+p0jPhhOJyL0fG
	mTN85BsOQy4kez504UI5PsGieyTS4UHCsiszc/jBPwsMWuKnJYgVrz93CNeP5Oyg0elSjEwQqVT
	De8dg==
X-Received: by 2002:a05:600c:8b74:b0:4bd:972f:d350 with SMTP id
 5b1f17b1804b1-4bdcf8911aamr329134565e9.8.1798513501660; Mon, 28 Dec 2026
 19:05:01 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261228001239.517397-1-samuel.holland@sifive.com>
In-Reply-To: <20261228001239.517397-1-samuel.holland@sifive.com>
From: Anup Patel <anup@brainfault.org>
Date: Tue, 29 Dec 2026 08:34:45 +0530
X-Gm-Features: Aa3M54rm-kP34D2cVaAWC7FhWp3y6ISE_qLRsoCVE2RHp-U5eEiZrkh627Gtqj4
Message-ID: <CAAhSdy3f1uzGHAyyS0fhxL5p9CkVJTy_j5bTLuzme-nSdoo1VA@mail.gmail.com>
Subject: Re: [PATCH] lib: utils/serial: Update BL808 UART compatible string
To: Samuel Holland <samuel.holland@sifive.com>
Cc: opensbi@lists.infradead.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_190504_515580_316F6BE4 
X-CRM114-Status: GOOD (  18.31  )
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

T24gTW9uLCBEZWMgMjgsIDIwMjYgYXQgNTo0MuKAr0FNIFNhbXVlbCBIb2xsYW5kCjxzYW11ZWwu
aG9sbGFuZEBzaWZpdmUuY29tPiB3cm90ZToKPgo+IFdoaWxlIHRoZSBCTDgwOCBVQVJUIGJpbmRp
bmcgaXMgc3RpbGwgaW4gcHJvY2VzcyBvZiBiZWluZyB1cHN0cmVhbWVkLAo+IHRoZXJlIGlzIGNv
bnNlbnN1cyB0aGF0IHRoZSB2ZW5kb3IgcHJlZml4IHNob3VsZCBiZSAiYm91ZmZhbG9sYWIiWzFd
WzJdLAo+IHNvIHVwZGF0ZSB0aGUgY29tcGF0aWJsZSBzdHJpbmcgaW4gdGhlIGRyaXZlciB0byB1
c2UgdGhhdCBwcmVmaXguCj4KPiBMaW5rOiBodHRwczovL2xvcmUua2VybmVsLm9yZy9saW51eC1y
aXNjdi8yMDIzMDYwNzE5NTAyNy5HQTM4OTQ0MDQtcm9iaEBrZXJuZWwub3JnLyBbMV0KPiBMaW5r
OiBodHRwczovL2xvcmUua2VybmVsLm9yZy9saW51eC1yaXNjdi9hdVF4Znc3TmduZm5WaTJHQGRl
Ymlhbi8gWzJdCj4gRml4ZXM6IGM3NTc2N2M4MmZkNyAoImxpYjogdXRpbHMvc2VyaWFsOiBBZGQg
Qm91ZmZhbG8gTGFiIEJMODA4IFVBUlQgZHJpdmVyIikKPiBTaWduZWQtb2ZmLWJ5OiBTYW11ZWwg
SG9sbGFuZCA8c2FtdWVsLmhvbGxhbmRAc2lmaXZlLmNvbT4KCkxHVE0uCgpSZXZpZXdlZC1ieTog
QW51cCBQYXRlbCA8YW51cEBicmFpbmZhdWx0Lm9yZz4KCkFwcGxpZWQgdGhpcyBwYXRjaCB0byB0
aGUgcmlzY3Yvb3BlbnNiaSByZXBvLgoKVGhhbmtzLApBbnVwCgoKPiAtLS0KPgo+ICBsaWIvdXRp
bHMvc2VyaWFsL2ZkdF9zZXJpYWxfYmw4MDguYyB8IDIgKy0KPiAgMSBmaWxlIGNoYW5nZWQsIDEg
aW5zZXJ0aW9uKCspLCAxIGRlbGV0aW9uKC0pCj4KPiBkaWZmIC0tZ2l0IGEvbGliL3V0aWxzL3Nl
cmlhbC9mZHRfc2VyaWFsX2JsODA4LmMgYi9saWIvdXRpbHMvc2VyaWFsL2ZkdF9zZXJpYWxfYmw4
MDguYwo+IGluZGV4IDk5ZTE5YmFlLi41NGYwODQzYiAxMDA2NDQKPiAtLS0gYS9saWIvdXRpbHMv
c2VyaWFsL2ZkdF9zZXJpYWxfYmw4MDguYwo+ICsrKyBiL2xpYi91dGlscy9zZXJpYWwvZmR0X3Nl
cmlhbF9ibDgwOC5jCj4gQEAgLTM0LDcgKzM0LDcgQEAgc3RhdGljIGludCBzZXJpYWxfYmw4MDhf
aW5pdChjb25zdCB2b2lkICpmZHQsIGludCBub2Rlb2ZmLAo+ICB9Cj4KPiAgc3RhdGljIGNvbnN0
IHN0cnVjdCBmZHRfbWF0Y2ggc2VyaWFsX2JsODA4X21hdGNoW10gPSB7Cj4gLSAgICAgICB7IC5j
b21wYXRpYmxlID0gImJmbGIsYmw4MDgtdWFydCIgfSwKPiArICAgICAgIHsgLmNvbXBhdGlibGUg
PSAiYm91ZmZhbG9sYWIsYmw4MDgtdWFydCIgfSwKPiAgICAgICAgIHsgfSwKPiAgfTsKPgo+IC0t
Cj4gMi41Ni4xCj4KPiBiYXNlLWNvbW1pdDogYTViNjUxZmE0YTEwMGEzYzQ1MDQ2NjhkNjlhNjcx
ZDQ0N2I0MWU4MAo+IGJyYW5jaDogdXAvZml4LWJmbGItdWFydAo+Cj4gLS0KPiBvcGVuc2JpIG1h
aWxpbmcgbGlzdAo+IG9wZW5zYmlAbGlzdHMuaW5mcmFkZWFkLm9yZwo+IGh0dHA6Ly9saXN0cy5p
bmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vb3BlbnNiaQoKLS0gCm9wZW5zYmkgbWFpbGlu
ZyBsaXN0Cm9wZW5zYmlAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFk
Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL29wZW5zYmkK
