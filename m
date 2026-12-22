Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A701D606A333
	for <opensbi@archiver.kernel.org>; Tue, 22 Dec 2026 10:54:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hFUqIIUB;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YF+9PgAy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:To:From:Reply-To:Cc:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=c97Sek/Z31FfZ1O46p9JZxtvG8BqtevdhhWUBWl2XCY=; b=hFUqIIUBaBzDSXCGJ8Z/PfDDFA
	BAFeuEy2dvHHFJU0KuZJfo/MfyjRi89LodjM78lb2g/NnYi0wHDWCdjuC5kP2o0Xc7EQkQdoCKsiF
	q7UZ6NPtqS7sCon8ovYYoPzR9gMLOXXKYeN8Kj3ew/0n69Hbe1AxBN6We5cXXGB518AN+j4quU1WY
	ehdlKXlQXk2S716d8D0Q5/i9PKpd1GU67pch7vzaI8PgOp9SkVWIbKW1tjmQVPHFIkGnaHpJTQgQg
	wM4OOpF1KQEpQFAvtbsg0Clpa7zLeKnPKUkJyjj3hHxXgyYC58qrLBwqUtOIzAa8slBK9sxJ0/wFq
	Tt7JdSvA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfxVx-0000000ARt1-2dpE;
	Tue, 22 Dec 2026 10:54:41 +0000
Received: from mail-wm1-x333.google.com ([2a00:1450:4864:20::333])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfxVv-0000000ARrQ-01O5
	for opensbi@lists.infradead.org;
	Tue, 22 Dec 2026 10:54:40 +0000
Received: by mail-wm1-x333.google.com with SMTP id 5b1f17b1804b1-4bdbf05de88so4777015e9.2
        for <opensbi@lists.infradead.org>; Tue, 22 Dec 2026 02:54:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797936877; x=1798541677; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/EZYJYoqxEVJmCO6YEIChxbEie9M09fp9ygryYD4CYo=;
        b=YF+9PgAydoeKBsXmPWy7rhydlzSgNCeBEDmENKx2E2u/joveQ5hJK+UkKsrOKSUR7x
         zs4z6sZ0ekkUdE58pGOWFHanpCeVCZiiFxVHtKLCUwub5z/kPlJ1c+lyGjoR0p10G1Q/
         fyo8sDbGJXpJ7mn5uf42tOTWxG1h7qAjiKZrA/+78PLnLjFvVI2NbwsUljCNWoOPKxB+
         je6k/1NsWTPfme8dX3ch54m9sqTl8Bwhzu8c1RohgDDN4NNOsK4L/4Ve25TSVuBapBZE
         L9f+Qe/i4YvOyFGQToX/LwBse6ctfO5bujmgKxWbYa/IaKBT4kq9koKHkO5GLfwLbFtW
         8+5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797936877; x=1798541677;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/EZYJYoqxEVJmCO6YEIChxbEie9M09fp9ygryYD4CYo=;
        b=ReezCaPBNjOFUxvkWJcdoWJy/H8f+3oYjNWc1tgu+H1Ni7g+qpFAr1Y7KxA3lEFM8V
         R18vwnTZGcCEHVsRSTte7ziBVRu6FGBsLiGudcEn/n5TvmaU38Z5oOEgA+CjUJjCKa65
         7mC9pcYwCxTJevxCfv6DKWVsERFmxcCV7T3PBTyqLBgb4vTC4g83w4UDqos1+cSl5K9A
         VlThIzaCIVg0m5PxYsR5XKeYllN4mQLuatYAmf3BE/KNp4EsGpKdnJEcWrI4a67BhIwT
         Se+Ls04z1xfEKQtY5+Zs8ZiI0l8EgODROs4oqzZajZ4YhfyFv6Pj6JFJy23C1xZJpeD8
         /eag==
X-Gm-Message-State: AB4q+uEXJ6nIOqofTx7spEln6NZ6bbRFf9gPLvkKsIX+f/6XXPSaa6pd
	iG0+zShmmKBD5+MppFsfpVdANKelQ4qxamgZiO0S7NXLpPbXUPVuTwiaUscGSSI0
X-Gm-Gg: AZFdTZeHCIv7YaiNVU5fjFb/duhylnVJU5dEzqlB/b5BKivJhQyVlJ0RMVLVUbqL4J2
	cTE/H9gz4BKMx/2gZBlRTBCVxP3jwdwhPB6c8pFFFISrMiHOwslpGoURXBQSojNCVv2ouBWalsK
	cBei58M2Hzy/xpAXpwTRjYlxob2mgNpJt0g8joygGgYQ1ZDlGNr6P6hIMNaMJjRXu9pXum6kO6N
	G14joWVuzYMUfQkAfe7jwyxa4RQUjeczuTrl37T8wiGqLHp9Sqc37yply/sjwpz0NgFNZfGVH5n
	2Qg9NA5fbZKDFfd0/4HKa7eTVaYulsdkYBkSEGxkIW14Kfi/s0O58MFKW8VEWtrU2EgTgy1eE23
	LBiMOktD3ihloyWrNQRJH2j5srgTDq+PNwUmn8cfRQ5D7W/+1SmFCrY4RPxFzyA24rTR5YRHKtg
	serchFBmG4Hh0MPPVyEHP19cc5qDSMJL4sKKpdmJG07NKLePknJ+jvaW0QTZcgrcfAeRfvbP0YX
	Z7U5mTe5xbBKqATv9ykbA02yCAPs1p3v6OiHD8ObjLKINpIiil+KPPqhVyf35jBq72DTTMmvAjK
	H83qtM3e67GN83F6OMfrDB2Xu39IFeFn6oZGslY3GBahU8G0WKZ/l8YxRJXrGoxi4yE+7XBIg5+
	OgHYmqCYoTWaNIjMjGmG2S3Uy2hAhnTQ6ToqKLDvXCkTgJtwb8YKAssJ+jIy7kXecTzIhBW1Uqb
	U8ttM80K4dXcempiCl
X-Received: by 2002:a05:600c:c107:b0:4bd:c114:f278 with SMTP id 5b1f17b1804b1-4bdcf8a16f6mr24093995e9.17.1797936877035;
        Tue, 22 Dec 2026 02:54:37 -0800 (PST)
Received: from jp-linux.tailbfef0e.ts.net ([2001:8a0:f59c:a900:e358:a605:e8a2:230d])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2e93f2sm290814435e9.5.2026.12.22.02.54.36
        for <opensbi@lists.infradead.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 02:54:36 -0800 (PST)
From: =?UTF-8?q?Jo=C3=A3o=20Peixoto?= <joaopeixotooficial@gmail.com>
To: opensbi@lists.infradead.org
Subject: [PATCH 2/2] docs: domain_bridge: Use the channel ID property the driver reads
Date: Tue, 22 Dec 2026 10:54:13 +0000
Message-ID: <opensbi-bridge-m1-1-30071c04ed76@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <opensbi-bridge-m1-0-30071c04ed76@gmail.com>
References: <opensbi-bridge-m1-0-30071c04ed76@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_025439_056550_498130FA 
X-CRM114-Status: GOOD (  11.70  )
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhlIGRvY3VtZW50IG5hbWVzIHRoZSBjaGFubmVsIElEcyBvcGVuc2JpLGRlc3RpbmF0aW9uLWNo
YW5uZWwtaWQgYW5kCm9wZW5zYmksc291cmNlLWNoYW5uZWwtaWQsIGJ1dCBmZHRfbXB4eV9ycG1p
X2JyaWRnZS5jIHJlYWRzCnJpc2N2LHNiaS1tcHh5LWNoYW5uZWwtaWQgb24gdGhlIGJyaWRnZSBu
b2RlIGFuZCBvbiBlYWNoIHNvdXJjZSBub2RlLAp0aGUgcHJvcGVydHkgdGhlIG90aGVyIE1QWFkg
UlBNSSBub2RlcyB1c2UgdG9vLiBBIGJyaWRnZSB3cml0dGVuIGZyb20KdGhlIGRvY3VtZW50IGZh
aWxzIHRvIGluaXQgd2l0aCBTQklfRU5PREVWLgoKVXNlIHJpc2N2LHNiaS1tcHh5LWNoYW5uZWwt
aWQgaW4gdGhlIHByb3BlcnR5IGxpc3QgYW5kIGluIHRoZSBleGFtcGxlLgoKRml4ZXM6IDg5NGNh
Mzg5YjQ2OCAoImRvY3M6IGFkZCBPcGVuU0JJIGRvbWFpbiBicmlkZ2UgZG9jdW1lbnRhdGlvbiIp
ClNpZ25lZC1vZmYtYnk6IEpvw6NvIFBlaXhvdG8gPGpvYW9wZWl4b3Rvb2ZpY2lhbEBnbWFpbC5j
b20+Ci0tLQogZG9jcy9kb21haW5fYnJpZGdlLm1kIHwgMTAgKysrKystLS0tLQogMSBmaWxlIGNo
YW5nZWQsIDUgaW5zZXJ0aW9ucygrKSwgNSBkZWxldGlvbnMoLSkKCmRpZmYgLS1naXQgYS9kb2Nz
L2RvbWFpbl9icmlkZ2UubWQgYi9kb2NzL2RvbWFpbl9icmlkZ2UubWQKaW5kZXggYjU3OTc4MDcu
LmM4NjY2ZWFlIDEwMDY0NAotLS0gYS9kb2NzL2RvbWFpbl9icmlkZ2UubWQKKysrIGIvZG9jcy9k
b21haW5fYnJpZGdlLm1kCkBAIC04Nyw3ICs4Nyw3IEBAIFRoZSBicmlkZ2Ugbm9kZSBoYXMgdGhl
IGZvbGxvd2luZyBwcm9wZXJ0aWVzOgogICBSUE1JIHJlcXVlc3QtZm9yd2FyZGluZyBicmlkZ2Us
IHVzZQogICBgIm9wZW5zYmkscnBtaS1tcHh5LXJlcWZ3ZC1icmlkZ2UiYC4KIC0gYHJpc2N2LGRv
bWFpbmAgKHJlcXVpcmVkKSDigJQgcGhhbmRsZSBvZiB0aGUgZGVzdGluYXRpb24gZG9tYWluLgot
LSBgb3BlbnNiaSxkZXN0aW5hdGlvbi1jaGFubmVsLWlkYCAocmVxdWlyZWQpIOKAlCBNUFhZIGNo
YW5uZWwgSUQgdXNlZCBieSB0aGUKKy0gYHJpc2N2LHNiaS1tcHh5LWNoYW5uZWwtaWRgIChyZXF1
aXJlZCkg4oCUIE1QWFkgY2hhbm5lbCBJRCB1c2VkIGJ5IHRoZQogICBkZXN0aW5hdGlvbi4KIAog
IyMjIFNvdXJjZSBub2RlCkBAIC05Niw3ICs5Niw3IEBAIEVhY2ggc291cmNlIGlzIGEgY2hpbGQg
b2YgdGhlIGJyaWRnZSBub2RlIGFuZCBoYXMgdGhlIGZvbGxvd2luZyBwcm9wZXJ0aWVzOgogCiAt
IGBjb21wYXRpYmxlYCAocmVxdWlyZWQpIOKAlCBpZGVudGlmaWVzIHRoZSBzb3VyY2UgcHJvdG9j
b2wgb3Igc2VydmljZS4KIC0gYHJpc2N2LGRvbWFpbmAgKHJlcXVpcmVkKSDigJQgcGhhbmRsZSBv
ZiB0aGUgc291cmNlIGRvbWFpbi4KLS0gYG9wZW5zYmksc291cmNlLWNoYW5uZWwtaWRgIChyZXF1
aXJlZCkg4oCUIE1QWFkgY2hhbm5lbCBJRCB1c2VkIGJ5IHRoZSBzb3VyY2UuCistIGByaXNjdixz
YmktbXB4eS1jaGFubmVsLWlkYCAocmVxdWlyZWQpIOKAlCBNUFhZIGNoYW5uZWwgSUQgdXNlZCBi
eSB0aGUgc291cmNlLgogCiBBIGJyaWRnZSBtYXkgY29udGFpbiBtdWx0aXBsZSBzb3VyY2Ugbm9k
ZXMuIEVhY2ggc291cmNlIGhhcyBpdHMgb3duCiBjb21wYXRpYmxlIHN0cmluZywgZG9tYWluLCBh
bmQgY2hhbm5lbCBJRC4gU291cmNlIGFuZCBkZXN0aW5hdGlvbiBkb21haW5zCkBAIC0xMDgsMTcg
KzEwOCwxNyBAQCBjb25maWd1cmVkIGZvciBhIGJyaWRnZSBtdXN0IGhhdmUgaWRlbnRpY2FsIHBv
c3NpYmxlLWhhcnQgc2V0cy4KIGJyaWRnZTA6IHVudHJ1c3RlZC10by10cnVzdGVkLWJyaWRnZSB7
CiAgICAgY29tcGF0aWJsZSA9ICJvcGVuc2JpLHJwbWktbXB4eS1yZXFmd2QtYnJpZGdlIjsKICAg
ICByaXNjdixkb21haW4gPSA8JnRkb21haW4+OwotICAgIG9wZW5zYmksZGVzdGluYXRpb24tY2hh
bm5lbC1pZCA9IDwweDI+OworICAgIHJpc2N2LHNiaS1tcHh5LWNoYW5uZWwtaWQgPSA8MHgyPjsK
IAogICAgIHNvdXJjZTAgewogICAgICAgICBjb21wYXRpYmxlID0gIm9wZW5zYmkscnBtaS1tcHh5
LXJlcWZ3ZC1tbSI7CiAgICAgICAgIHJpc2N2LGRvbWFpbiA9IDwmdWRvbWFpbj47Ci0gICAgICAg
IG9wZW5zYmksc291cmNlLWNoYW5uZWwtaWQgPSA8MHgxPjsKKyAgICAgICAgcmlzY3Ysc2JpLW1w
eHktY2hhbm5lbC1pZCA9IDwweDE+OwogICAgIH07CiAKICAgICBzb3VyY2UxIHsKICAgICAgICAg
Y29tcGF0aWJsZSA9ICJvcGVuc2JpLHJwbWktbXB4eS1yZXFmd2QtdGVlIjsKICAgICAgICAgcmlz
Y3YsZG9tYWluID0gPCZ1ZG9tYWluPjsKLSAgICAgICAgb3BlbnNiaSxzb3VyY2UtY2hhbm5lbC1p
ZCA9IDwweDM+OworICAgICAgICByaXNjdixzYmktbXB4eS1jaGFubmVsLWlkID0gPDB4Mz47CiAg
ICAgfTsKIH07CgotLSAKb3BlbnNiaSBtYWlsaW5nIGxpc3QKb3BlbnNiaUBsaXN0cy5pbmZyYWRl
YWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vb3BlbnNi
aQo=
