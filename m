Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35525606A31D
	for <opensbi@archiver.kernel.org>; Tue, 15 Dec 2026 16:16:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=v3mHSv59;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=ZII7lFIB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=GjfH4WQnMW1kwtdulnau61fdypu7mZAbBWnDJt7yylU=; b=v3mHSv59mOQgj9KjJ1QDqgoqdU
	H0q7jxvO3zT/zeOxrA1mgcISk8inKRkvj4sMqotuAgL4o222tTg/CiQre/bSSw2hfCJMkyQ+kKVTq
	h96kC2HKuBzVhNRcERjpJlrsO1LTEQd4b8mxmvHW+7+6SdOh6sjJrwEIcSadwCCrFNCVuCcjfb8zP
	6jSvB92vgkoDzRsyMrVptPxuYpOv8fUGKQb6xSbrkNTnb+S8dVvX3nXtCLJ3DgslbC8dcTHr1jful
	9CS3FgoXDXsj1CAgDWnvy8yy4S+D0zKse3h+gc3g66J8rhFT3nffN7pZW/JT7n6WpuEobjxh3DW2f
	qmmMELCQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdVCh-0000000B9HW-1Dmo;
	Tue, 15 Dec 2026 16:16:39 +0000
Received: from mail-yx1-xb131.google.com ([2607:f8b0:4864:20::b131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdVCe-0000000B9Gd-2ESK
	for opensbi@lists.infradead.org;
	Tue, 15 Dec 2026 16:16:37 +0000
Received: by mail-yx1-xb131.google.com with SMTP id 956f58d0204a3-679aeeddc6bso1038049d50.2
        for <opensbi@lists.infradead.org>; Tue, 15 Dec 2026 08:16:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797351394; cv=none;
        d=google.com; s=arc-20260327;
        b=NUa3W9wPOk2NUww6kv53D/Jrzw5Dky22hVJic/UAE6IKKVEMnePeFvk510mIYfrUBL
         y0FkG5trK8H+fq3IkT6pHlRBKgxq29R40uM9fFfWyqxXQnF14SlCENyKJ19UxsaM60qV
         d6o1JmLBeNCDvsUFFvfI3ZNbzKfGPts0K/UMRMCzSmSfxuvc2ub+AtW8VPyrM9x9eARm
         dOQsL9/C6yF96Su/WdjUt/duteazQZl66RBf2YZlFH8iL8yDruSZkius1dbIyPvASgXx
         fb3ZARvkpsu5q1qJ0X1U88JjWW5IbQ1i//T+7ubc6EgljsTuGPBIRtRbst9mA6FjaN3W
         77bQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=br9eBbiVumL5jKzkQrCYBAb8VicIpPCmINpSj6IRBE8=;
        fh=nMvDOaIyZRq9Q1o3URwueOV7KxHsmAeqBc5ehj6fvy8=;
        b=fxDiJ++g6NDDjAce9+d3sPCWvMeBRRb/rbJIQEhmVbHKs+727QRuuo5Hl3ofVx/2lA
         0wOVJv1/HpCHE4vR6CzffZo5NkvyUSNmRJBHBESPr7Y0vZXpBzJM4VMG6k1C+AYREuU/
         E8PYaiApzFA+p0DKNk8NvFu1xl/52aiB956IsbZpsFUfBCukSEy4zwClxOn/iE2SWTU9
         B5MX/hpRY5oa1go6WOnD4NzU7rZJ3k3SFbH1oR2036+0AAQJsUqwgy3u7dCbq8l5MZ3Z
         42RwqxtTK+EqrXz3UkkRXyfB9vdOVS0fvVXkVa55K/VhDb7ne+nWvT4PAJwHhv7FpHXQ
         Sfzg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sifive.com; s=google; t=1797351394; x=1797956194; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=br9eBbiVumL5jKzkQrCYBAb8VicIpPCmINpSj6IRBE8=;
        b=ZII7lFIBX0K5lHfpbrUEEfuVrWrRpP6XBy0H3ftQpRD3CX5cNbBFr2C71UnWpLm4rY
         Prr5HkjbRTbziUlIKQGBkSUSQW2q2kqqsjoiMXZZi91YYZaID9RoRSOCu4emd541ISaD
         Hqbqcon0yWX/fA7i9/JwIrIPSdCtdcfUF8bKkwWpFVFjjg7tR7QjOEq1f/PW+LMYQzFR
         PWjBhFnU7an+q8Ay70NnIBkX6J4gkC/H7+CtM58e24+V0QTVZxguvvfal03ZjlpO2Wxb
         MeMjFJJ8PEFCaY3TN2/olgxjzd7yqJlpIXoRGURnraRrWZ1Mww60rgabv4OGG/MHW8XD
         EKqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797351394; x=1797956194;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=br9eBbiVumL5jKzkQrCYBAb8VicIpPCmINpSj6IRBE8=;
        b=L08t6aGmwbHligErypaAOXAKlRq4vJqoXoudz+gegFuwz+pkDDdjIPA9S7scpESZyh
         XyIdtsKKHKCgMhJZ3I5DCC/RvlSwJxUnwEpc5apd5vPrd5LxSDqePQRTx6jEhaRsMjGP
         xFayCiLwFcBn3P/OwjfWGDZbdCAx9P4zZZ4j96U+lybYvEm9O8Sh146E6t5Ejfqip6YI
         Jq0suSqLIHh+NrWKqcQ6ZXcp6Oxpk5uX0BRwbevNdamjdzO0e/ZZUsLdLfwcc3lVN1b9
         KK+W9RpDF3oR09Pv+tY3kq9xLL0iJWZmgy1xEVlfjThTGj5Gy5yJJLr/x0/ZGvXtQx97
         C1ag==
X-Gm-Message-State: AB4q+uENwgYluohWvwBuzzKVE1BZd+A1myMy0F/RLp0dWeJw22MsG/2U
	+sqxeDYEQogmniJtZBHtELPkuflL554qB27UI3xmDOmEF5AaBj6mIjD7ONPwOIu+Cyk56vrFwP6
	QOuo8dC/mIitMVYQOz6if2AsqojwjlHdgPhDuxa74gA==
X-Gm-Gg: AZFdTZdzk+310hhTFepNYVgBOZY0bwyLyjEQ4SForfy4fjg8Dyjov7pRhcsA7xe9yN5
	sVGNO4Me5/08qg1uSvba2cWKiT/DhNvjsKmhfkOh5oJChS4GjMtsw33epfXjd7v26DDwYFVn2Iz
	QHjLKKbgXY5wLiZ/KjkieA4WDBQcOeg7W2I4m0d5HSUF2bVQHNm/Bt/dzQ2SdFrwaO8KZyG8/aY
	FuIHgwJB+47LE2F3fIGA+ybTLwexArsd62dzVn6qIRFQcSDYEjZ428UA3vk4rDuQprvfNswD2ba
	N8bWyGSHgjJgoYMyH/iN475/OyX0hkGL4EsWnd2aiXoHmqlGj2ht39FNfn2LaWc8tv6/NLy5iJC
	TU6eRygJn2AHZb7I3HSpHVFBTiDCMnglPBEnzOE4=
X-Received: by 2002:a05:690e:1206:b0:67d:a73e:2b61 with SMTP id
 956f58d0204a3-68067e4ecfamr4310970d50.99.1797351394128; Tue, 15 Dec 2026
 08:16:34 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20260930054210.3498806-1-leo.liang@sifive.com> <CAAhSdy36a=wseO6k79aSgocgS7_5rbv6_EvvwJo6m2n2C26Jhw@mail.gmail.com>
In-Reply-To: <CAAhSdy36a=wseO6k79aSgocgS7_5rbv6_EvvwJo6m2n2C26Jhw@mail.gmail.com>
From: Leo Liang <leo.liang@sifive.com>
Date: Wed, 16 Dec 2026 00:16:21 +0800
X-Gm-Features: Aa3M54pPwqP7gKfOHTykazXSsVGJN6TfUI7JafwVWLqwZT143QlNH4KekMEYDXw
Message-ID: <CAC7DN2A-yNHHknmKaHh5K0JLDsrD8A5FL9rMsp0k=42NsoN08w@mail.gmail.com>
Subject: Re: [PATCH 0/5] Per-hart feature-configuration CSR support
To: Anup Patel <anup@brainfault.org>
Cc: opensbi@lists.infradead.org, zong.li@sifive.com, nick.hu@sifive.com, 
	samuel.holland@sifive.com
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_081636_586523_5C343DE1 
X-CRM114-Status: GOOD (  10.87  )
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
X-Spam-Status: No, score=-5.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgQW51cCwKCk9uIEZyaSwgRGVjIDExLCAyMDI2IGF0IDc6NDDigK9QTSBBbnVwIFBhdGVsIDxh
bnVwQGJyYWluZmF1bHQub3JnPiB3cm90ZToKPgo+IE9uIFdlZCwgU2VwIDMwLCAyMDI2IGF0IDEx
OjEy4oCvQU0gTGVvIFl1LUNoaSBMaWFuZyA8bGVvLmxpYW5nQHNpZml2ZS5jb20+IHdyb3RlOgo+
ID4KPiA+IFNvbWUgUklTQy1WIGltcGxlbWVudGF0aW9ucyBleHBvc2UgcGVyLWhhcnQgbWFjaGlu
ZS1tb2RlIENTUnMgdGhhdAo+ID4gc2VsZWN0IG1pY3JvYXJjaGl0ZWN0dXJhbCBiZWhhdmlvdXIs
IHN1Y2ggYXMgYnJhbmNoIHByZWRpY3Rpb24gcG9saWN5Cj4gPiBvciBoYXJkd2FyZSBwcmVmZXRj
aGVyIGNvbmZpZ3VyYXRpb24uIFRoZXNlIENTUnMgbXVzdCBiZSBzZXQgb24gZXZlcnkKPiA+IGhh
cnQsIGFuZCBvbiBoYXJ0IHJlc3VtZSB0b28sIHNpbmNlIGEgbm9uLXJldGVudGl2ZSBzdXNwZW5k
IGNhbiByZXNldAo+ID4gdGhlbSB0byB0aGVpciBwb3dlci1vbiB2YWx1ZXMuCj4KPiB3aHkgZG8g
d2UgbmVlZCBzZXBhcmF0ZSBmcmFtZXdvcmsgZm9yIHNldHRpbmcgdXAgbWljcm8tYXJjaGl0ZWN0
dXJhbAo+IGJlaGF2aW91cnMgb3IgY3VzdG9tIENTUnMgPwoKV2UgaW50cm9kdWNlZCB0aGlzIGZy
YW1ld29yayB0byBpZGVudGlmeSB0aGUgQ1BVIGJ5IHZlbmRvciBJRApiZWNhdXNlIG11bHRpcGxl
IHBsYXRmb3JtcyBzaGFyaW5nIHRoZSBzYW1lIENQVSByZXF1aXJlIGlkZW50aWNhbCBzZXR1cC4K
Rm9yIGluc3RhbmNlLCBib3RoIFNpRml2ZSBhbmQgRVNXSU4gcGxhdGZvcm1zIHJ1biBTaUZpdmUg
Q1BVcywKc28gdGhleSBzaGFyZSB0aGUgZXhhY3Qgc2FtZSBjb25maWd1cmF0aW9uIGxvZ2ljLgoK
VGhlIG1haW4gYWR2YW50YWdlcyBvZiB0aGlzIGFwcHJvYWNoIGFyZToKCjEuICBSZWR1Y2VzIGNv
ZGUgZHVwbGljYXRpb246CiAgICAgTW92aW5nIGlkZW50aWNhbCBzZXR1cCBwcm9jZWR1cmVzIHRv
IGEgc2hhcmVkIGxvY2F0aW9uCiAgICAgYXZvaWRzIGR1cGxpY2F0aW5nIGNvcmUgaW5pdGlhbGl6
YXRpb24gbG9naWMgYWNyb3NzIHBsYXRmb3Jtcy4KMi4gIEhhbmRsZXMgc3VzcGVuZC9yZXN1bWUg
YXV0b21hdGljYWxseToKICAgICBCZWNhdXNlIHRoZSBmcmFtZXdvcmsgaW50ZWdyYXRlcyBkaXJl
Y3RseSBpbnRvIHRoZSBjb2xkYm9vdC93YXJtYm9vdCBmbG93cywKICAgICBzYXZlL3Jlc3RvcmUg
bWVjaGFuaXNtIGlzIGhhbmRsZWQgc2VhbWxlc3NseS4KCkRvZXMgdGhpcyBhcHByb2FjaCBtYWtl
IHNlbnNlIHRvIHlvdT8KCkJlc3QgcmVnYXJkcywKTGVvCgo+IE90aGVyIHBsYXRmb3JtcyBhbHJl
YWR5IGluaXRpYWxpemUgc3VjaCB0aGluZ3MgdmlhIGVhcmx5X2luaXQoKSBvciBmaW5hbF9pbml0
KCkKPiBpbiB0aGVpciBwbGF0Zm9ybSBvdmVycmlkZSBzbyBJIHN1Z2dlc3QgdGFraW5nIHNhbWUg
YXBwcm9hY2ggZm9yIFNpRml2ZQo+IHBsYXRmb3Jtcy4KPgo+IFJlZ2FyZHMsCj4gQW51cAoKLS0g
Cm9wZW5zYmkgbWFpbGluZyBsaXN0Cm9wZW5zYmlAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8v
bGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL29wZW5zYmkK
