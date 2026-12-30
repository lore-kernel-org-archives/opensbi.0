Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 312CE606A31F
	for <opensbi@archiver.kernel.org>; Wed, 30 Dec 2026 12:08:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TALGgs9i;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=BhcO/mSE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=gZtZdSWixZ0OXJ08Jxxfh0jvtEQ0P+HOKGDNxIAQ7KI=; b=TALGgs9igKEY43HLWj6QbWsWYx
	trx+fichu1eKkvg55RARad/BWexexPzQ/LfsSycktpepQ+kESlYSqXfRX5ENggDX8214cIm+NIMJR
	FNjIfw3lCqyV8hCpTuDaBeH8ZcB1PPS50KGR7r0fke1kcm9xCrC8JHC3JIEtLRIpUb+oXq7KFy6TI
	xFJHaXsh679eLmknyXrZSTH+ybTGxKB7IaXEPlG0ln76ekrr0Wkv7dZSqYhFBk+zVSlyWNTlRJNbn
	h6ey0vgbt03QuWFc+PZzQc08PR852y2tNMvqFkq2AIMCKZMWh0M35O0JQZJdOlNY5kEhq9DRC6hkN
	mSaCl16Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xisUC-00000005Z3R-1p1N;
	Wed, 30 Dec 2026 12:08:56 +0000
Received: from mail-wm1-x335.google.com ([2a00:1450:4864:20::335])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xisU9-00000005Z2b-2wmu
	for opensbi@lists.infradead.org;
	Wed, 30 Dec 2026 12:08:55 +0000
Received: by mail-wm1-x335.google.com with SMTP id 5b1f17b1804b1-4bd84544573so47435015e9.0
        for <opensbi@lists.infradead.org>; Wed, 30 Dec 2026 04:08:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798632531; cv=none;
        d=google.com; s=arc-20260327;
        b=s+as5AMypIZ86eHBWV2H/+ZNFt8qvlrMT+gcwZmcfpjaR/va1r4RzATbh+IsmZuM/H
         ymaaAsc8apjO82kcdiF3DUX42IwzkH9iT2byIletYwh2rt0Mor0pfCUX6YmHiUcqbtra
         AmdHscNDnsYSi7DJ8WsU9z67lVNLF3Vj/X4pg+Iocl3JEUIHqVJAp3L3LI2DBPKgjgJT
         ic0JjFGiPri8Hm0CJND24ABESxXJKBs5jbEy0hlNJEWghL8F/ZSn2AAsUUM2xXMEfXGw
         ubWsJZNerFNJTzH2cTXHGPTHIdL22La08CUJlWTfxw1C+tJ3wHCFSx03iX42ewp/uf4h
         uetQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=FozfWm+okCEGllpJf0C33iz87iBL3/K2UckL9o7nIhw=;
        fh=Z/HOyhQ0aK3J3QT3d1XWddCkj2ZlHZDS6WDFABFDhes=;
        b=UGiJmamUdIpO0Oz/KXfmyj0rUFv0XpUYe6h+pKI+v3xdFZhC60+cyN8kXX8lnY5eqg
         1vMOs2Tft5UtFxC6D9LmpdTyJxbz4qBRNKc6RVQ8KU+A3+UyoTU+k/MhDf+fBEQ/BexD
         s873/bCxPQ51WBOY2/T+OFMZQllHqL1IXd5IXrBKzR31k6kjuPn5FrTx6E3OWx4Zqg9R
         2HjDyTDViOtGN/Xd7wjrdSaGKEJVkBbwE8MyHj9SMSCREd75zk2BjP9Dd19BZDmPy0wV
         4SF/0Blydj+EuIXYpkzUdnk/jjg5LLPyjxXyQabOKy79u2MgfgyPOqLAE8mXMAw//xUm
         4vww==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1798632531; x=1799237331; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FozfWm+okCEGllpJf0C33iz87iBL3/K2UckL9o7nIhw=;
        b=BhcO/mSEA+OzQhDEkB55qFYCGVlyKBV5Gh/InoB8zfZ3K8AG396TwQ9/b5Gy0sXDwq
         Nz1ebhcaUdhFGnGHzJZ7voNGULqYTBs1JzkA6KpGQmsmyz3dJXLc9HA89OGxeDMJ3mlI
         kG3Lp3bfhSf26ildUq4Zr8/OwVSlPUWvVxDSSoGGE9+/EjoxaHZX62n1CVwA4eBDNec3
         tWTf4G+hVKT4TRijlyvbzpeVqWjzm7qZ0Kz+0LNWQ+EWsuzs0z4eG0M+g8w/8kBuGBOM
         76mDmA/CITrlczzDG/1DfX5C+mWwYGmM4uFHSfWKjQ3y4mUAiFgK+UGEZ1ijd8GBv02p
         ILcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798632531; x=1799237331;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FozfWm+okCEGllpJf0C33iz87iBL3/K2UckL9o7nIhw=;
        b=QuX4kgW2IjddZKNqrO6W0N4K6ICJUI86fVXAhn92Is6k4ESIua7GmeLm94lk46TQ0T
         tJgvAeQUpSPkH5nV01vhm2MJbpJvRWeo/WRRu9usr1sar4xXqEoMYwTOKmtQKpR0jc5Q
         6XtZ7hj5CiLsxmkqFQ1ruz5kNspnKxf40u9DeZDQPhSFEu4Ol++mIHZa4UmiqBJlTAov
         DF1/vETdiSb8Rr6qSzjF7TikGG6QVGnFo9/iWIa1LP0qZLdkmOVZ3wuZUf+qPg9JjFMA
         AKfqZhFPfdUZFRZeS7G3l1XjPa5/DaSbkYbfJ8mJ4t0WGZGsDw2FvcB44u2H80wqw4SI
         41JQ==
X-Gm-Message-State: AB4q+uEu067L/1WkNlRGDYKQ6nuPZQgv9qv8YpB9sQ2NnIkBey622Tl8
	2NoZuqVztW37E9LrviYkCkHYmTFlvSPZqQc3gyGpc5TbleSDvCBKymHdAIDzVf0U6tdU8WFaVVm
	4A2torHU4fA0yR9bHUVYHekJGW3p8tALpGSMZ7cKPVyJwsvuWrzJLNpg=
X-Gm-Gg: AZFdTZd5ZVhOqdV5xV6PLL9yjSgGwdWmwej0/8gGcLGm/2TTb9WgD5d7xMQ8K03VMv6
	FVTJBjHgfY5vPWmZn1FYwpddY/op8FksSkBi1tTwQYOlPoU6XX8RluWRoAgkGdjV2LUYYBzwmC6
	4NYtbNpsSS7CG1e7Tdy6Qg/5opGOKwrZTki4yEWDoBBbyx8lm7Ipz4S+KPdgyL5unJtUmMC2knV
	3LOH6sR+FyaUNniV32nJ/2/TU3zuSyRCxDeJpqPJW9t4y1PqB3ywIkkuHuIybtfiuj5MCGMRPtM
	vRMRX3uE3RfQpy5tr0met7agpmXTm2GbTsWvrZRrE8wkeBsEivouYPhvYA0k3Qe13EUl6lQrIyg
	+bUMEHcDIsUukDWwiLN7OoEiDv0wXtYz/UOQsD4huKmDtxuqzn6m6pQoSauZNhxAQrzYKx9a0Ou
	+JfX4FjN7eVyOPkxZjkZmByMCG684G9DLLqV1+cMJflFLnWaTBubJiOUCLVUxQgw3Eo+TSEXaYM
	9UlrQ==
X-Received: by 2002:a05:600c:468f:b0:4bb:7987:fbc4 with SMTP id
 5b1f17b1804b1-4bdcf8af11dmr429387725e9.19.1798632530892; Wed, 30 Dec 2026
 04:08:50 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <opensbi-vlenb-m1-0-4aa1ddbae671@gmail.com>
In-Reply-To: <opensbi-vlenb-m1-0-4aa1ddbae671@gmail.com>
From: Anup Patel <anup@brainfault.org>
Date: Wed, 30 Dec 2026 17:38:39 +0530
X-Gm-Features: Aa3M54rTu0PpKtn86b7IbE_9NygxEFdCcbe4R9HLiSRPKimtNKUHOEiKAx72QSY
Message-ID: <CAAhSdy3iaO+GHJ5nf0UpEQQqFNnbXBJ38WNg2uvAT46zi5Y0nA@mail.gmail.com>
Subject: Re: [PATCH] lib: sbi: Enable VS before reading vlenb in sbi_vector_context_size()
To: =?UTF-8?Q?Jo=C3=A3o_Peixoto?= <joaopeixotooficial@gmail.com>
Cc: opensbi@lists.infradead.org, Dave Patel <dave.patel@riscstar.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_040853_770488_A6EACD47 
X-CRM114-Status: GOOD (  26.77  )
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

T24gVHVlLCBEZWMgMjksIDIwMjYgYXQgMjo1M+KAr1BNIEpvw6NvIFBlaXhvdG8KPGpvYW9wZWl4
b3Rvb2ZpY2lhbEBnbWFpbC5jb20+IHdyb3RlOgo+Cj4gVGhlIHZsZW5iIENTUiBjYW4gb25seSBi
ZSByZWFkIHdoZW4gbXN0YXR1cy5WUyBpcyBub3QgT2ZmLgo+IHNiaV92ZWN0b3Jfc2F2ZSgpIGFu
ZCBzYmlfdmVjdG9yX3Jlc3RvcmUoKSBhbHJlYWR5IGVuYWJsZSBWUyBmaXJzdCwKPiBzYmlfdmVj
dG9yX2NvbnRleHRfc2l6ZSgpIGRvZXMgbm90Lgo+Cj4gaGFydF9jb250ZXh0X2luaXQoKSBjYWxs
cyBpdCBvbiB0aGUgZmlyc3QgZG9tYWluIHN3aXRjaCBvZiBhIGhhcnQsIHdpdGgKPiBtc3RhdHVz
LlZTIGFzIHRoZSBkb21haW4gbGVmdCBpdC4gSWYgdGhhdCBkb21haW4gaGFzIHR1cm5lZCBWIG9m
ZiwgdGhlCj4gcmVhZCB0cmFwcyBpbiBNLW1vZGUgYW5kIHRoZSBoYXJ0IHN0b3BzOgo+Cj4gICBz
eXN0ZW1fb3Bjb2RlX2luc246IEZhaWxlZCB0byBhY2Nlc3MgQ1NSIDB4YzIyIGZyb20gTS1tb2Rl
Cj4KPiBFbmFibGUgVlMgYXJvdW5kIHRoZSByZWFkLCBhcyB0aGUgc2F2ZSBhbmQgcmVzdG9yZSBm
dW5jdGlvbnMgZG8uCj4KPiBTZWVuIG9uIGEgU3BhY2VtaVQgSzMsIHdpdGggT1AtVEVFIGluIGEg
c2Vjb25kIGRvbWFpbiB0dXJuaW5nIFYgb2ZmIG9uCj4gaXRzIGhhcnRzIGJlZm9yZSB0aGVpciBm
aXJzdCByZXR1cm4uCj4KPiBGaXhlczogMjE0NjExNTZkYTJiICgibGliOiBzYmk6IEFkZCBSSVND
LVYgdmVjdG9yIGNvbnRleHQgc2F2ZS9yZXN0b3JlIHN1cHBvcnQiKQo+IFNpZ25lZC1vZmYtYnk6
IEpvw6NvIFBlaXhvdG8gPGpvYW9wZWl4b3Rvb2ZpY2lhbEBnbWFpbC5jb20+CgpMR1RNLgoKUmV2
aWV3ZWQtYnk6IEFudXAgUGF0ZWwgPGFudXBAYnJhaW5mYXVsdC5vcmc+CgpBcHBsaWVkIHRoaXMg
cGF0Y2ggdG8gdGhlIHJpc2N2L29wZW5zYmkgcmVwby4KClRoYW5rcywKQW51cAoKCj4gLS0tCj4g
VGhpcyBpcyBHaXRIdWIgUFIgIzQ0NCByZWJhc2VkIG9uIG1hc3Rlciwgc2FtZSBjb2RlLgo+Cj4g
VGVzdGVkIHdpdGggT1AtVEVFIE9TIG1hc3RlciBpbiBhIHNlY29uZCBkb21haW4sIGl0cyB2ZWN0
b3Igc3VwcG9ydCBvbjoKPgo+IC0gUUVNVSB2aXJ0LCAyIGhhcnRzLCBvbiB0aGlzIGJhc2U6IHdp
dGhvdXQgdGhlIHBhdGNoIGJvdGggaGFydHMgc3RvcCBhdAo+ICAgdGhlIHZsZW5iIHJlYWQgb24g
dGhlaXIgZmlyc3QgcmV0dXJuIGZyb20gT1AtVEVFLiBXaXRoIGl0LCBVLUJvb3QgYW5kCj4gICBM
aW51eCBib290IHRvIHRoZSBsb2dpbiBwcm9tcHQuIEEgYm9vdCB3aXRob3V0IFYgaW4gdGhlIENQ
VSBhbmQgaW4KPiAgIE9QLVRFRSBPUyBpcyBmaW5lIHRvby4KPiAtIFNwYWNlbWlUIEszIENvTTI2
MCwgT1AtVEVFIE9TIG9uIDggb2YgdGhlIDE2IGhhcnRzLCBvbiBjMWY5OTJmMmMwODg6Cj4gICBz
YW1lIHN0b3Agb24gYWxsIDggd2l0aG91dCB0aGUgcGF0Y2gsIHdpdGggaXQgbm9uZSBvZiB0aGVt
IHRyYXBzIGFuZAo+ICAgVS1Cb290IHN0YXJ0cy4KPgo+IEJvdGggcnVucyBoYXZlIGEgbG9jYWwg
aGFjayBzbyBPUC1URUUgT1MgY2FuIHJldHVybiB0byB0aGUgZmlybXdhcmUsIGFuZAo+IHRoZSBL
MyBvbmUgYWxzbyBhIGJpZ2dlciBPcGVuU0JJIGhlYXAuIE9QLVRFRSBpcyBub3QgY2FsbGVkIGFm
dGVyIGl0cwo+IGluaXQgaGVyZSwgc28gdGhpcyBkb24ndCB0ZXN0IHRoZSBzYXZlIGFuZCByZXN0
b3JlIG9mIGEgbGl2ZSB2ZWN0b3IKPiBzdGF0ZS4KPgo+ICBsaWIvc2JpL3NiaV92ZWN0b3IuYyB8
IDkgKysrKysrKystCj4gIDEgZmlsZSBjaGFuZ2VkLCA4IGluc2VydGlvbnMoKyksIDEgZGVsZXRp
b24oLSkKPgo+IGRpZmYgLS1naXQgYS9saWIvc2JpL3NiaV92ZWN0b3IuYyBiL2xpYi9zYmkvc2Jp
X3ZlY3Rvci5jCj4gaW5kZXggNTNjMmU1YTcuLjNkNDI1MTU3IDEwMDY0NAo+IC0tLSBhL2xpYi9z
Ymkvc2JpX3ZlY3Rvci5jCj4gKysrIGIvbGliL3NiaS9zYmlfdmVjdG9yLmMKPiBAQCAtMTYsNyAr
MTYsMTQgQEAKPgo+ICBzaXplX3Qgc2JpX3ZlY3Rvcl9jb250ZXh0X3NpemUodm9pZCkKPiAgewo+
IC0gICAgICAgcmV0dXJuIHNpemVvZihzdHJ1Y3Qgc2JpX3ZlY3Rvcl9jb250ZXh0KSArICgzMiAq
IGNzcl9yZWFkKENTUl9WTEVOQikpOwo+ICsgICAgICAgdW5zaWduZWQgbG9uZyB2bGVuYiwgbXN0
YXR1c19vcmlnOwo+ICsKPiArICAgICAgIC8qIHZsZW5iIGlzIG9ubHkgYWNjZXNzaWJsZSB3aXRo
IFZTIGVuYWJsZWQgKi8KPiArICAgICAgIG1zdGF0dXNfb3JpZyA9IGNzcl9yZWFkX3NldChDU1Jf
TVNUQVRVUywgTVNUQVRVU19WUyk7Cj4gKyAgICAgICB2bGVuYiA9IGNzcl9yZWFkKENTUl9WTEVO
Qik7Cj4gKyAgICAgICBjc3Jfd3JpdGUoQ1NSX01TVEFUVVMsIG1zdGF0dXNfb3JpZyk7Cj4gKwo+
ICsgICAgICAgcmV0dXJuIHNpemVvZihzdHJ1Y3Qgc2JpX3ZlY3Rvcl9jb250ZXh0KSArICgzMiAq
IHZsZW5iKTsKPiAgfQo+Cj4gIHZvaWQgc2JpX3ZlY3Rvcl9zYXZlKHN0cnVjdCBzYmlfdmVjdG9y
X2NvbnRleHQgKmRzdCkKPgo+IGJhc2UtY29tbWl0OiAzNDQwYzJkNmQ0ZjllOTdhMGM3NTVkMzk4
MzljODhhYTQxZmEyZmU3Cj4KPiAtLQo+IG9wZW5zYmkgbWFpbGluZyBsaXN0Cj4gb3BlbnNiaUBs
aXN0cy5pbmZyYWRlYWQub3JnCj4gaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9s
aXN0aW5mby9vcGVuc2JpCgotLSAKb3BlbnNiaSBtYWlsaW5nIGxpc3QKb3BlbnNiaUBsaXN0cy5p
bmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8v
b3BlbnNiaQo=
