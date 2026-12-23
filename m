Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42E19606A31A
	for <opensbi@archiver.kernel.org>; Wed, 23 Dec 2026 12:16:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OpzfwlIw;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=E5rMmSRw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=LLXXc8PjcbACvqFBo3ViBFmMp6UeFdP2kG61Al4BOu8=; b=OpzfwlIwSvmK9L2+yWHsyeW3hz
	Ctns6Wx+CkhPTq+tXBYTiiXDsrWpSSO8+ZDu3+DINveZ1IM8BCrgq2zUjXmOPl2YP/KKCQSwPoljP
	zzDISjxIcu30CT08tn9/F+vJoyzMac3GaN3sO1HYpluKgK4/hlpuJAVqQA9go1zUQtYy6WKnLRSau
	LKaQz+wWNUhvpsOd5vt4V6ajpBaS4xWp+jylcFTEPRK5778Ye4DHMaYATH/gVsjsZh2CB1yGD1tj4
	6zLXJdXajOfqiq43kSyUzu1rrj89qzk3P0Q61k+mFPnX3CckI4rUZirFO/72ZHdy//jfPBvqlIR/N
	S7oYLTgQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLGl-0000000D7lu-1FmI;
	Wed, 23 Dec 2026 12:16:35 +0000
Received: from mail-wr1-x434.google.com ([2a00:1450:4864:20::434])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLGi-0000000D7l5-3PW8
	for opensbi@lists.infradead.org;
	Wed, 23 Dec 2026 12:16:34 +0000
Received: by mail-wr1-x434.google.com with SMTP id ffacd0b85a97d-4ef905a69b2so1097894f8f.1
        for <opensbi@lists.infradead.org>; Wed, 23 Dec 2026 04:16:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798028191; cv=none;
        d=google.com; s=arc-20260327;
        b=Q4sb0TROmGvvklmg5z08vTPBDarAtAdgA6PUsGI32ixEWSnMNJ8BTOwCI2qI8Cw6Cw
         up1gP/Jpd1CL5+5O2WPUrePtG7hJmMAidyiE3vXZ0BdBcOwhWliQ5Ycl6Ysh0uOG632F
         +OZ26Ca3TKaIheOCBROIKX+ubFfwaMBJg/8V3QQVRBLZ1zv10DV+z7EzH0OqNsYD9It8
         651csEB6BQz6AMkW++3NfGkBtNruIQA8Qwb+dWidA0p+uNDYlqKO03TVVeWlb/EadpEq
         boZ35iaYNWB6oiIRtoZNtOEY6lI3Qu4YSIcIhJrLqW7IavcmV1ETOwFRBNz6eOIqRBCv
         lkhg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=VSambOJHaDpYyCselRhptFQVP1R3kiOO3SNq7HruY50=;
        fh=0zT0KIhzoSwcNHB1qjkFnm3a0fIlWkoMaRsX5JMO/sA=;
        b=fBG7ZHI+kFduQoQhqrWA/grZ4WzadW9YayXPddVbf714BKP5CFNnvPOvq4BhFTOEty
         P7o/5lEGDlyve8lSlCMHYqpTB9fNleCEsqDrV/2VVRvNddNDxsrMtsZsrZJMp6TToufN
         pve4evowO57ubIWpOD8/VHPgOIexFRe3KxUtkoY/B7ijRakuiz7iuC+JAuW4nZfYtO6M
         hMIHBoLNfIeovKuNM7aLxZhm5Ulq7Mv0u61Upypt0zwx/gD+MCnt/VQNujcFoLj4sJ08
         jcouSU14wkRck1Hx0ST70RXvX9eJWTJqAr6NM1ckLEoeH8x2OxDG/E1NdI0ZOL2g+pEa
         I5GQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1798028191; x=1798632991; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VSambOJHaDpYyCselRhptFQVP1R3kiOO3SNq7HruY50=;
        b=E5rMmSRwM0sRHM5/M3JM5rd1h0YM2yX3vPdTvQAoKYFgIqrDjkGK9eFRv3hm7Qb1HG
         Do2w+JoclgjgyUQw0yPoFbTROud9c/Avngf6XFDNQ6rl8NBdUYFbf9OWZceV7AYYz9Z8
         kxQKUHkYRF5U3M2yWh+2N2UuHMan7V0LEsLa1Wl7mMCSa3RFqi6s+u1buV2cwqY3gCgX
         ZnXTpHrR95NwRTpjI4moci0CPCMQDfctQSkVSVZrtxZB6WMBIu4mfTZ3sI41oUOjCcZ4
         EN6ZNNqsczV2OzOGuYTOoUd+MQ2rl6JtKjTO0C4mjwj1OrSetiVGPDDKtO8FljYB0fKh
         iD6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028191; x=1798632991;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VSambOJHaDpYyCselRhptFQVP1R3kiOO3SNq7HruY50=;
        b=lEJI433I+Gk3YI/tiwFnx99jSTCKysfYAxUSwhRW0yIitr6ehwjzQfDM4g1nWfVG3l
         mNtXXw5/PA7a8k1CWRvlGRpXYzxftYiW0RvoWXk681mNEu/DgHofKzXsVRMeB4SOiqE6
         f115RASU2CMmzbcyedYfZH6EfiuRlKYl3lIgu/641sLkZv+Us0DeVwp1bZzZF5tui4iy
         wDl4vjsC+bFlfl2IgH7Q9UvQUwSIbODc/CazEGKbGeEad8PU5sM7vWpYvGWBw1gwpx0S
         bOCxNBW9tm2lo3Oh8XiyMrHPrXie4njSCp22wEVqGrnV2W55GnwBrxbLHA1fbomu+SLZ
         YNxw==
X-Gm-Message-State: AB4q+uENZpBNhpl3n3bbGlDDSx4ctEPJZCzrZKWyxBbYLpR7GJeJAuTh
	lHffYcFzCEM+6WE0nuWJ49v4vJr8apylUQgUGELJdDjfA2Gvn2sWoSh70aalEKW3PZCfl40cI/Z
	eklHk2o9SgjhNl/8/nfZJMlujVqJb5hE/fGK2h1ZhEw==
X-Gm-Gg: AZFdTZda195Ai9a9VDKEqb0qcmJZTYNsh+wql2XCX538kbYl/wrG/dPxgLu7kaYMRGZ
	VjBaRQC4xd0hHt6Zg+Py81+dH1G2SJKVDbTH+9NCTnlghku1fX8LRM+os050IBwavpqQZrkmLBS
	F2iEOu9+KKDcFFITNUdfas4MvopQVCPw3dUEUP8dSy+Y7Er5z/O/Nw1IGDttF2pq9+e5HIZtRSD
	hj9Ez8d/lurO2iSbEdZq9ry/kVpiuQ0gewPMVAkKgKeOhqvCd+YOzRwpbVNs2d75ZQYuxrutTDQ
	YDN4wg9uUT8olC9Wzl6M1k7ZyiaRfZUMXZpq+HVF8KR+Cd+k6NWW8B2eiWf6k0ilwEcvmynJVpu
	tnc+hPCdpnnnQUuolnbKA1NDT2gqUn+lICXBkmQ1Xmp33IA9B227bLPMTmUSVDPB22O9g9eI2pX
	f1m+vQ7FCgUpiL8Faz391pnZ+G3YdcCQemWsWkLI3W5VX7IiWty53lc9cJxkoAzSmN4PtcmVX43
	PqAzw==
X-Received: by 2002:a05:6000:4502:b0:4ef:deb3:1045 with SMTP id
 ffacd0b85a97d-4effbcbfc1amr7058065f8f.16.1798028190805; Wed, 23 Dec 2026
 04:16:30 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261204043505.2947233-1-samuel.holland@sifive.com> <20261204043505.2947233-5-samuel.holland@sifive.com>
In-Reply-To: <20261204043505.2947233-5-samuel.holland@sifive.com>
From: Anup Patel <anup@brainfault.org>
Date: Wed, 23 Dec 2026 17:46:18 +0530
X-Gm-Features: Aa3M54qIXwmCaCvHsGwvUM5wMPJhcmpeo1PpR8XlhIYHPTfE7oV-toY-R5RBvtk
Message-ID: <CAAhSdy3Y-H8qXyH=oBqQLWn50iJrY7+rJ1-=_E++5kx7Q0bDzA@mail.gmail.com>
Subject: Re: [PATCH 4/8] firmware: Catch future GOT indirection at build time
To: Samuel Holland <samuel.holland@sifive.com>
Cc: opensbi@lists.infradead.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_041632_874566_432FD857 
X-CRM114-Status: GOOD (  13.85  )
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

T24gRnJpLCBEZWMgNCwgMjAyNiBhdCAxMDowNeKAr0FNIFNhbXVlbCBIb2xsYW5kCjxzYW11ZWwu
aG9sbGFuZEBzaWZpdmUuY29tPiB3cm90ZToKPgo+IEFzc2VydCB0aGF0IHRoZSBHT1QgaXMgKGVm
ZmVjdGl2ZWx5KSBlbXB0eSBvciBlbnRpcmVseSBhYnNlbnQuCj4gVGVzdGVkIHdpdGggYm90aCBC
RkQgYW5kIExMRC4KPgo+IFNpZ25lZC1vZmYtYnk6IFNhbXVlbCBIb2xsYW5kIDxzYW11ZWwuaG9s
bGFuZEBzaWZpdmUuY29tPgoKTEdUTS4KClJldmlld2VkLWJ5OiBBbnVwIFBhdGVsIDxhbnVwQGJy
YWluZmF1bHQub3JnPgoKQXBwbGllZCB0aGlzIHBhdGNoIHRvIHRoZSByaXNjdi9vcGVuc2JpIHJl
cG8uCgpUaGFua3MsCkFudXAKCgo+IC0tLQo+Cj4gIGZpcm13YXJlL2Z3X2Jhc2UubGRTICAgICAg
ICAgICB8IDQgKysrKwo+ICBmaXJtd2FyZS9wYXlsb2Fkcy90ZXN0LmVsZi5sZFMgfCA0ICsrKysK
PiAgMiBmaWxlcyBjaGFuZ2VkLCA4IGluc2VydGlvbnMoKykKPgo+IGRpZmYgLS1naXQgYS9maXJt
d2FyZS9md19iYXNlLmxkUyBiL2Zpcm13YXJlL2Z3X2Jhc2UubGRTCj4gaW5kZXggMTJjN2E4NDQu
LjQwNjNmZTVkIDEwMDY0NAo+IC0tLSBhL2Zpcm13YXJlL2Z3X2Jhc2UubGRTCj4gKysrIGIvZmly
bXdhcmUvZndfYmFzZS5sZFMKPiBAQCAtMTAwLDMgKzEwMCw3IEBACj4gICAgICAgICAuID0gQUxJ
R04oMHgxMDAwKTsgLyogTmVlZCB0aGlzIHRvIGNyZWF0ZSBwcm9wZXIgc2VjdGlvbnMgKi8KPgo+
ICAgICAgICAgUFJPVklERShfZndfZW5kID0gLik7Cj4gKwo+ICsgICAgICAgLyogbGQuYmZkIGFs
d2F5cyBhZGRzIF9HTE9CQUxfT0ZGU0VUX1RBQkxFXywgb3IgdGhpcyB3b3VsZCBiZSB6ZXJvLiAq
Lwo+ICsgICAgICAgQVNTRVJUKChTSVpFT0YoLmdvdCkgPD0gOCksCj4gKyAgICAgICAgICAgICAg
ICJGaXJtd2FyZSBzaG91bGQgbm90IGhhdmUgYSBHT1QuIFVzZSBgbGxhYCBpbnN0ZWFkIG9mIGBs
YWAgaW4gYXNzZW1ibHkuIikKPiBkaWZmIC0tZ2l0IGEvZmlybXdhcmUvcGF5bG9hZHMvdGVzdC5l
bGYubGRTIGIvZmlybXdhcmUvcGF5bG9hZHMvdGVzdC5lbGYubGRTCj4gaW5kZXggNjYzMmMxMzIu
LjIwNTI3YTQ1IDEwMDY0NAo+IC0tLSBhL2Zpcm13YXJlL3BheWxvYWRzL3Rlc3QuZWxmLmxkUwo+
ICsrKyBiL2Zpcm13YXJlL3BheWxvYWRzL3Rlc3QuZWxmLmxkUwo+IEBAIC04OCw0ICs4OCw4IEBA
IFNFQ1RJT05TCj4gICAgICAgICAuID0gQUxJR04oMHgxMDAwKTsgLyogTmVlZCB0aGlzIHRvIGNy
ZWF0ZSBwcm9wZXIgc2VjdGlvbnMgKi8KPgo+ICAgICAgICAgUFJPVklERShfcGF5bG9hZF9lbmQg
PSAuKTsKPiArCj4gKyAgICAgICAvKiBsZC5iZmQgYWx3YXlzIGFkZHMgX0dMT0JBTF9PRkZTRVRf
VEFCTEVfLCBvciB0aGlzIHdvdWxkIGJlIHplcm8uICovCj4gKyAgICAgICBBU1NFUlQoKFNJWkVP
RiguZ290KSA8PSA4KSwKPiArICAgICAgICAgICAgICAgIkZpcm13YXJlIHNob3VsZCBub3QgaGF2
ZSBhIEdPVC4gVXNlIGBsbGFgIGluc3RlYWQgb2YgYGxhYCBpbiBhc3NlbWJseS4iKQo+ICB9Cj4g
LS0KPiAyLjU2LjEKPgo+Cj4gLS0KPiBvcGVuc2JpIG1haWxpbmcgbGlzdAo+IG9wZW5zYmlAbGlz
dHMuaW5mcmFkZWFkLm9yZwo+IGh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlz
dGluZm8vb3BlbnNiaQoKLS0gCm9wZW5zYmkgbWFpbGluZyBsaXN0Cm9wZW5zYmlAbGlzdHMuaW5m
cmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL29w
ZW5zYmkK
