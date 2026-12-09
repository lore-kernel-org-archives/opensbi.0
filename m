Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39C39606A31D
	for <opensbi@archiver.kernel.org>; Wed,  9 Dec 2026 16:15:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pi6da3qu;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=fKpKV74V
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ZBFbxV/TScVaRuyCG4uybzBGhn2xMHNlzAcY3vc0b8Y=; b=pi6da3quzRuvV0FtU9CHwU1GA/
	cdszHm7b4cFwAHNRoFnQ4+rFGHwaXA76UqyRhCIjrIRSJghkUbG1bKfbQLVhO6tnnz3L1hqeQJ/1y
	xDnQ+3IAUKSH93wx1HMcDnqoA/zB9O1vfaeBY2Itnd17+T46ebSrtpxcto3C8STDEN77r/AhGT1R+
	17mBcPOndE8ovIvqC/i/YTz5Vrfb/sMi3qQeu4TbOaGsrAyw2sH7nmzIVuaMCuTMl5EZqSkzHFGV/
	1b0YfpXgi8qs5tuweTwrNFOoRPtUp79mxROyPxBNQ+Qio9QNExA4DDxMlJmH6u1IWP6Sjy54g7TSc
	LeVS/0Iw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbKK6-0000000CbKp-1lEo;
	Wed, 09 Dec 2026 16:15:18 +0000
Received: from mail-lj1-x22d.google.com ([2a00:1450:4864:20::22d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbKK3-0000000CbKJ-1Yf6
	for opensbi@lists.infradead.org;
	Wed, 09 Dec 2026 16:15:16 +0000
Received: by mail-lj1-x22d.google.com with SMTP id 38308e7fff4ca-3b049886bb1so5947851fa.2
        for <opensbi@lists.infradead.org>; Wed, 09 Dec 2026 08:15:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796832912; cv=none;
        d=google.com; s=arc-20260327;
        b=OGpnLwxe3pc6l85B4CQeX2YWSwsmqIY+XiTnxVKnEwimR1z4E8+0b7NOd5TkUrefTV
         Cx0GeEX7BgoMqUP/CPEklOd1DESue+dukXj3+IsLOMgFUck7lF0PW+WFGCBhH7XGu3YN
         EIV34IgjZViY/A8LWmwBQYq7E7ln2WmaiMKFO82qAXxrzMXaopqrDq4lTTOVNJJrqIfO
         FThDfYTQpEQyaBq1SRMXmSIo5WO0JjKmN4H8xfuXwgmYvLQLUbNtbPLYYNtnkHDUBIS+
         Zibar0/SsWJTVLJx7Ko43Tf8CezziC4AD1OmQEA7r+b47MnCj37VFZEco3vJOmRkDliM
         WzdA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=x+pQQ2/fR7zmzv41Vrwx5wFjPsN06a0J6HKFlb24xAA=;
        fh=0zT0KIhzoSwcNHB1qjkFnm3a0fIlWkoMaRsX5JMO/sA=;
        b=cMMKhbaHtHpqGMbsbpwG/3O6YEh/23QT9d4ksEO16CoBSO7iGcL8Lc55XTW7EO1RdB
         ycfIIbu5xj2E730RLi+CNYNGxc56RZcHLtE0pM4f/Hfe4XkLVXIEWaKc1G951Iujitg3
         gtCwIcbZsfUi7n741Qvb1RgGN7BgqYsdmgzqt9r+LFTn5PZk4gLuGQQFmCR6Lg8NZih7
         2Cd7cEQwZTAd1rhmWnHnY6wNluYPvL8oLEGw4qmXQv+uW8Cey8/XAwGMQZ5Hf0qI/2Ov
         RWVCAbGpU0ExpPPpD0f3Td+ObRFwpVf1mpwS0HQQFRloFWga3BX5OCd/g91algFUySI4
         QztA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1796832912; x=1797437712; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=x+pQQ2/fR7zmzv41Vrwx5wFjPsN06a0J6HKFlb24xAA=;
        b=fKpKV74V97yq7gM4DSx5ToZ1HGXM4Yn0ay7NdB6NOWAm9A12fM4NHbsKVG+mVuNCcs
         7Gt70SVw5OVTrlKWHwxC1NRIWdWyt6PBBBlXeHqfRL9UCeLKASlqBJjqsWh2blbxY/Tp
         LTOr4YKBPyd4ZdSNM0m2qHk2DApePUK1sfOCzhA04JGsfgXzXsxSgG3TW2UbV7v15vAr
         I9ZR5kGqR8bO2jo70tCsGf2NTy58ZPi+mfGBkHdnJwcsSHvzNn/kfFpJprHQgNIRgMMn
         9DcOjKpDVIT4HgOjk4QlhdYURPSdZekWT25511HtxTkgu9O+9A5Za4BlYwN4BU+Hj1NV
         sObw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796832912; x=1797437712;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x+pQQ2/fR7zmzv41Vrwx5wFjPsN06a0J6HKFlb24xAA=;
        b=n6FprwNlXRm+XVcyefW2kx2MXAiTIUssgE36pgJvWPPasJoW8Du5wcn/yUchZ4RJ4M
         SVDkBMudoWQk+qBhY4sWcmWGubho6bHGiycjyu+tkcZ8NbPDYJZp0q+BWSkq/yypERUY
         2ouIDPtLwzUgADoWIph3WXPMKNHQ1ej6cUEx/EmbEuOsdgAJsupoJ//oHliA+ZGPhciW
         t+WcoQzcgiuGmkyj/9PjYTPd84rx/YqFgS+frTza/OSiOs4am9WfhsS+NwQizMQnGM22
         vGsothnnJMzZTRxO3PMq9L6M7eRelyh+uu171SQUXB7Kz+QKIUI8jeH+2VJcY/AirnBE
         X+8A==
X-Gm-Message-State: AB4q+uGqh+Vpeb4Znnrc/Pw0yWrWMjBQVOPlpCZH78HKNPj6sva0iIB+
	g3zVy0TsQ8QtGN5eb0JL0ivVZ32Pc7Nypb8IohhVhmzqYcSBKhjxuAnUaopOTeVEurjd5gdDOE2
	R8YoNbiPHmijinAxb6wZf14L7X/P2pzeGaXl/6z2GYzmBB8AiGCW8iAcGmg==
X-Gm-Gg: AZFdTZe63ZV0oC1k9I7DmsStCN9HzC9GIB2fXSxfHl1SuiVb67oWIQdseYBsFPu5sbB
	ifzbYKyV5fieGII0pZ4AlNCb28q4w2tFlEaAD6frD1aeE3665ioMq+uXCEagsoROxyD8RNIuDbr
	FHqspX9a2pMe+mkagroYlj3g7rnRCbANpfRv8hI3ao1ylpji/CbRnlzSuSdaQp8GekgHElN5c3p
	n6jdJUAJ6OZV0bH8r4KQJpNEPT4FXMoD+lKNMlpEjpyLXKEwUrV3+U/NSFdkhAobpGs3KKFlkzo
	1tYbouX7nnirbizEK1fJmUoTZf8JL2387svfS9SdrIcIi6Ewoz1NwZcSNTSLcsL8V+ZteNtTzh1
	SFYeYWeT5ptaZ4End16DN8EEyoirV78mu6+YGky1RdLgj1XwrpA4ANWEEd7FTZWYvp+cGZSHRdr
	Frx4o8gC3kHs5uvdoBdQZ8EWftuaDq5X8/GhJQqYz6dSb97gWnmIY7U8c=
X-Received: by 2002:a05:651c:1112:b0:3af:eb9b:147f with SMTP id
 38308e7fff4ca-3b044a7cc33mr7348851fa.26.1796832912467; Wed, 09 Dec 2026
 08:15:12 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261203215033.2830209-1-samuel.holland@sifive.com>
In-Reply-To: <20261203215033.2830209-1-samuel.holland@sifive.com>
From: Anup Patel <anup@brainfault.org>
Date: Wed, 9 Dec 2026 21:44:59 +0530
X-Gm-Features: Aa3M54pVnMtu6F3V19IeaNJAdzEuW9Zx4lLv2_Qhm9I6Jchg2j_GCh3kFv9pAbk
Message-ID: <CAAhSdy2LM8mVYmp-vN1hEQed4OX1QHt1M5tf4_XEZn3WaH5VXA@mail.gmail.com>
Subject: Re: [PATCH] lib: utils/mpxy: Fix clang build
To: Samuel Holland <samuel.holland@sifive.com>
Cc: opensbi@lists.infradead.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_081515_466743_C1E078E3 
X-CRM114-Status: GOOD (  15.50  )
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gRnJpLCBEZWMgNCwgMjAyNiBhdCAzOjIw4oCvQU0gU2FtdWVsIEhvbGxhbmQgPHNhbXVlbC5o
b2xsYW5kQHNpZml2ZS5jb20+IHdyb3RlOgo+Cj4gY2xhbmcgMjEgcmVwb3J0czoKPgo+IGxpYi91
dGlscy9tcHh5L2ZkdF9tcHh5X3JwbWlfYnJpZGdlX21tLmM6MTYwOjQ6IGVycm9yOiBsYWJlbCBm
b2xsb3dlZCBieSBhIGRlY2xhcmF0aW9uIGlzIGEgQzIzIGV4dGVuc2lvbgo+ICAgICAgIFstV2Vy
cm9yLC1XYzIzLWV4dGVuc2lvbnNdCj4gICAxNjAgfCAgICAgICAgICAgICAgICAgICAgICAgICBz
dHJ1Y3QgcnBtaV9tbV9nZXRfYXR0cmlidXRlc19yc3AgKmF0dHJfcnNwOwo+ICAgICAgIHwgICAg
ICAgICAgICAgICAgICAgICAgICAgXgo+Cj4gRml4IHRoaXMgYnkgbW92aW5nIHRoZSBkZWNsYXJh
dGlvbi4KPgo+IEZpeGVzOiAzN2JkZTk1YzhjMzggKCJzYmlfdXRpbHM6IG1weHk6OiBBZGQgTVBY
WSBSUE1JIGJyaWRnZSBNTSBkcml2ZXIiKQo+IFNpZ25lZC1vZmYtYnk6IFNhbXVlbCBIb2xsYW5k
IDxzYW11ZWwuaG9sbGFuZEBzaWZpdmUuY29tPgoKTEdUTS4KClJldmlld2VkLWJ5OiBBbnVwIFBh
dGVsIDxhbnVwQGJyYWluZmF1bHQub3JnPgoKQXBwbGllZCB0aGlzIHBhdGNoIHRvIHRoZSByaXNj
di9vcGVuc2JpIHJlcG8uCgpUaGFua3MsCkFudXAKCj4gLS0tCj4KPiAgbGliL3V0aWxzL21weHkv
ZmR0X21weHlfcnBtaV9icmlkZ2VfbW0uYyB8IDIgKy0KPiAgMSBmaWxlIGNoYW5nZWQsIDEgaW5z
ZXJ0aW9uKCspLCAxIGRlbGV0aW9uKC0pCj4KPiBkaWZmIC0tZ2l0IGEvbGliL3V0aWxzL21weHkv
ZmR0X21weHlfcnBtaV9icmlkZ2VfbW0uYyBiL2xpYi91dGlscy9tcHh5L2ZkdF9tcHh5X3JwbWlf
YnJpZGdlX21tLmMKPiBpbmRleCA1NWIzMTg3Mi4uNDNkZTg4N2EgMTAwNjQ0Cj4gLS0tIGEvbGli
L3V0aWxzL21weHkvZmR0X21weHlfcnBtaV9icmlkZ2VfbW0uYwo+ICsrKyBiL2xpYi91dGlscy9t
cHh5L2ZkdF9tcHh5X3JwbWlfYnJpZGdlX21tLmMKPiBAQCAtMTQ2LDYgKzE0Niw3IEBAIHN0YXRp
YyBpbnQgbXB4eV9ycG1pX2NvcHlfcGF5bG9hZChzdHJ1Y3QgbXB4eV9icmlkZ2Vfc3JjX2N0eCAq
c3JjLAo+ICBzdGF0aWMgaW50IG1weHlfcnBtaV9tbV9jb21wbGV0ZShzdHJ1Y3QgbXB4eV9icmlk
Z2Vfc3JjX2N0eCAqc3JjLAo+ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICB2b2lk
ICptc2didWYsIHUzMiBtc2dfbGVuKQo+ICB7Cj4gKyAgICAgICBzdHJ1Y3QgcnBtaV9tbV9nZXRf
YXR0cmlidXRlc19yc3AgKmF0dHJfcnNwOwo+ICAgICAgICAgY29uc3QgdTggKnBheWxvYWQ7Cj4g
ICAgICAgICB1MzIgcGF5bG9hZF9sZW47Cj4gICAgICAgICBpbnQgcmV0Owo+IEBAIC0xNTcsNyAr
MTU4LDYgQEAgc3RhdGljIGludCBtcHh5X3JwbWlfbW1fY29tcGxldGUoc3RydWN0IG1weHlfYnJp
ZGdlX3NyY19jdHggKnNyYywKPgo+ICAgICAgICAgc3dpdGNoIChzcmMtPmhlYWRlci5zZXJ2aWNl
X2lkKSB7Cj4gICAgICAgICAgICAgICAgIGNhc2UgUlBNSV9NTV9TUlZfR0VUX0FUVFJJQlVURVM6
Cj4gLSAgICAgICAgICAgICAgICAgICAgICAgc3RydWN0IHJwbWlfbW1fZ2V0X2F0dHJpYnV0ZXNf
cnNwICphdHRyX3JzcDsKPiAgICAgICAgICAgICAgICAgICAgICAgICBhdHRyX3JzcCA9ICAgICAg
KHN0cnVjdCBycG1pX21tX2dldF9hdHRyaWJ1dGVzX3JzcCAqKXBheWxvYWQ7Cj4KPiAgICAgICAg
ICAgICAgICAgICAgICAgICBtbV9zaG1lbS5hZGRyID0gKCh1NjQpbGUzMl90b19jcHUoYXR0cl9y
c3AtPm1tYS5zaG1lbV9hZGRyX2hpKSA8PCAzMikgfAo+IC0tCj4gMi41Ni4xCj4KPiBiYXNlLWNv
bW1pdDogZDAxMzllZGYzMTY4YmI2M2RmOWIyYTQ5OWU5MDMxYTFhOGVkZDY1ZQo+IGJyYW5jaDog
dXAvY2xhbmctYnVpbGQtZml4Cj4KPiAtLQo+IG9wZW5zYmkgbWFpbGluZyBsaXN0Cj4gb3BlbnNi
aUBsaXN0cy5pbmZyYWRlYWQub3JnCj4gaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1h
bi9saXN0aW5mby9vcGVuc2JpCgotLSAKb3BlbnNiaSBtYWlsaW5nIGxpc3QKb3BlbnNiaUBsaXN0
cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGlu
Zm8vb3BlbnNiaQo=
