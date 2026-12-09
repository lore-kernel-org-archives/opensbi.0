Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29D4B606A330
	for <opensbi@archiver.kernel.org>; Wed,  9 Dec 2026 16:26:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tMtkgwCK;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=oUfUOVIW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=MFL2tOvG+yTBgU2oxbDoR70WS0K36ka5kFRd1miuaKo=; b=tMtkgwCK6lPbXmwoZCvhs+73aw
	Rt0BTVkTbAUCBHEUuvrbXFX/4gsgVUGrKD/3NHSckpDxGU07NWo1XDSJr2nU8MHVCP/7um/R1ma4a
	2OWGbpikmXTDCuBapPSCRrtNxK/LVyLT1/El4FxvR9D/t4kI8IO+pa1Zv3+2WfEZKv+6V3W84hvfp
	yk1bBe95MSyAdYU/NCZ/pYVe1x7fY0g0q4xP0RzmjBE+Q0/AJkzosTROLwS8X4JgcKicWx4lg1oFD
	ukSJgBNR++nA9ZG4bDuUOW7NU0sLX9WRnmdwtzOh+cGkWjbxwukDQm4Je80JxV2NaYaQLmooR/oNo
	lSf2JirQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbKUw-0000000Ccmu-26Ff;
	Wed, 09 Dec 2026 16:26:30 +0000
Received: from mail-lj1-x233.google.com ([2a00:1450:4864:20::233])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbKUu-0000000Cclx-0Sx4
	for opensbi@lists.infradead.org;
	Wed, 09 Dec 2026 16:26:29 +0000
Received: by mail-lj1-x233.google.com with SMTP id 38308e7fff4ca-3b02c6ae58cso8052501fa.2
        for <opensbi@lists.infradead.org>; Wed, 09 Dec 2026 08:26:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796833585; cv=none;
        d=google.com; s=arc-20260327;
        b=F/AEQCEqQsgUxJL33xGiHLTecoFDPgnSz901BR5a9ZFDU6pQPmmVygsvTtfTuBlzJM
         zHlP9PTIdrrMIt4b276T22sxWat2QlNya7MA8Nohy12oQ+1U8kbjfK1nGsBeCdTItfpM
         WFeLOu6S3V4hdG7kSmm3NoDHpDaFs3TbQ5g6ki5nBW7Z/XIKb7RTJtwxb1fnlh0U3VP+
         HtTaNT+r6Aw6RXKHolU+HqfAB+GJLpeYghOGGpjtkk0++orUM2TBdT7bqN5nvs8DQ18t
         R6kpBkPLwuZtTh4vAwW4EeAbkoS6Pi8wIvx1WNPeO6A5GhG0RaHjZSYmIzIKQ2SAmDfk
         8l5w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=7f0HK6UZnn8A4LNawerp2KbHUNOgdkaObRP+bDnShso=;
        fh=0zT0KIhzoSwcNHB1qjkFnm3a0fIlWkoMaRsX5JMO/sA=;
        b=oIH7GAL5vM1ec5j0qxG0kyRKGvdRmNuQ44qRhXXbQ+Pu3fQftQLpWA0YDKO/Wf+iGP
         zfoGfr+p13Z4mxApTJrMvPGSzdVX3MnUZuDRCUDPfaMAVAo3rGFcAyQ0JLjYq1nGJz2d
         8kjgV6I1VvFYGoJ+HEhf8Nl4Gf5ni9qPXcMDY7YaVKnZWfQ87RTB9qWgx4K9+MZDeNBB
         RjHoUcxtvOt6T76t0DUB6ar22uc5qBXXRPCl1GDhWjiQIs+4Y84P78HgRzdJASecj0Uz
         tOJW9SAYmEMmJmiva8VX5gtuppZ3yQIU2HeVcj9Dm4Gen+aO12F2u+QS7HuGhicTIIye
         t+rA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1796833585; x=1797438385; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7f0HK6UZnn8A4LNawerp2KbHUNOgdkaObRP+bDnShso=;
        b=oUfUOVIWM1NN0OEENFjExRDpT46OYS/kUKKf1Wzx3ZTyfcmznEbqjiu6oMJOMBpbbP
         YTPem0h4HrP9/8XwRRhq0bMS6UcQcWdZRWQaiMV9lAbzH4oAWq0KISl2dd2R4GyNGcgz
         w+YH6lat2XAt2DMJVeZseJ/IX2uaAlQYQSxFkVyZYl9foutwcIU4xLWxZ2FyCnfTPYUE
         SXBwRm5gz21KrGuznn8IvgcAPV5Wqxq6MNvyKhZPX/cYXjdA3w6t86o+K6W9JqS4O2GH
         Ey7zFTTPI3DGZGE4ctDtK5d1DAztxw8Tm8hOTaKZ0Nh1V/GRgBIx8NVF8OCy+6udwFEL
         Cvbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796833585; x=1797438385;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7f0HK6UZnn8A4LNawerp2KbHUNOgdkaObRP+bDnShso=;
        b=bsV99YSol7Wkmd5yt0+H5zuon19GTX73RAsufBbE288hS3Hr+z+mr8gOvdQAGWy+gB
         SF2AdoGfzghRuGW3DLxBG+0cvY+vIQL9C7oi30Xv0vjICrrYYX7XOcIEyZn5D6rmShaJ
         Co1PVa5fuRR4K+yF0RmFi0xspJPm59vZ/Lao5jHrEDIilBbPM9OKNWjxavhHuNymdkh7
         1GSvaLSUHIV6ISSeCLILDfbspQlGMv8r2F49lprl9QxdbpvmnQ0Aig+Piy6CsYvHfwKi
         k1lKA6GvedXGpCNNmutVckVIoj6OHSoO1KQbGl/pf29MKgmiOqo61xzg2D4FW/pDfyND
         G7oQ==
X-Gm-Message-State: AB4q+uHin6PF5CsYx8cbIwIDGI4705B8cIguTa8ZvGvfXaRAMCp2YsG9
	5teTD8Kwnakjxw0FqnjpM5VhO1jCFpc3fSQAVhO27B4FOxo83RSQNS3aHDSNP9cPNDWWKA2lj42
	l7L4cznjuaWiakCCbt9FlG3cBv6Eg7aQLieUSbfmTQodhphYc5cZ1x0x0VA==
X-Gm-Gg: AZFdTZdcbO0borQ//uHfylDw7jk+rnPYk3mBSAs9MMBUb3KMITTNFxwqV3ZxkneERE/
	JOatdWeZPEenAQUvPOVafT3OM+jdVkgDVU12PFj0sZbosLmq58BWu7L5rW/oJ/Ub//bAUxGFOqn
	+3JvCPNHTfPvIXI75cKf4THC3y8ksR7PSPru19tCm5CIciLy/xB7nzl2DhAVHSscjomImL5a4qF
	1sVSI3zhaP6SCGCMKhWO+a4Qz6NJCt8UdTHinj9pQVGYN5QxaeUXmz6X5yTjM/chbATeE9iVfWS
	J2kTnudYOprE6oTAVGnLzMFkUz6KQc0gVrt+5qoSkdibK2DpCoUu4FtBnYYEiwB6QD/zNYqaY/6
	hqcrjDGmhkt9azxyIf5PuikgGhI98qunzQn+5ksoQy+jmkSh4AlpP5TtvpM42AWKua0xxyP72DB
	EtkGWmjr78fuoKtMq8dBI9WCCiarYDBhSAtj4Xj0cZTC01MHjTRX1PLr05rKoE4qwPTUSfogczG
	W15
X-Received: by 2002:a05:651c:1511:b0:3ac:4254:fcb1 with SMTP id
 38308e7fff4ca-3b04481d703mr7109651fa.19.1796833584769; Wed, 09 Dec 2026
 08:26:24 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261014113848.2202759-1-samuel.holland@sifive.com>
In-Reply-To: <20261014113848.2202759-1-samuel.holland@sifive.com>
From: Anup Patel <anup@brainfault.org>
Date: Wed, 9 Dec 2026 21:56:11 +0530
X-Gm-Features: Aa3M54rBabUwmZxh7tDSZzbZfVKC_OUlk2jsAYJxWoUCkVh14MNZVL9nBuN6KbU
Message-ID: <CAAhSdy1rwJ944_2aQs9KDnaUpyVysOZ8WXP2GAkKWXijh9qSuw@mail.gmail.com>
Subject: Re: [PATCH] Makefile: Enable warnings for excessive stack usage
To: Samuel Holland <samuel.holland@sifive.com>
Cc: opensbi@lists.infradead.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_082628_182100_81919995 
X-CRM114-Status: GOOD (  14.82  )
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

T24gV2VkLCBPY3QgMTQsIDIwMjYgYXQgNTowOeKAr1BNIFNhbXVlbCBIb2xsYW5kCjxzYW11ZWwu
aG9sbGFuZEBzaWZpdmUuY29tPiB3cm90ZToKPgo+IFRoZSBkZWZhdWx0IE9wZW5TQkkgcGVyLWhh
cnQgc3RhY2sgc2l6ZSBpcyA0MDk2IGJ5dGVzCj4gKFNCSV9QTEFURk9STV9ERUZBVUxUX0hBUlRf
U1RBQ0tfU0laRSAtIFNCSV9TQ1JBVENIX1NJWkUpLiBXYXJuIGZvciBhbnkKPiBmdW5jdGlvbiB3
aGljaCB1c2VzIG92ZXIgMjUlIG9mIHRoZSBzdGFjaywgYXMgdGhpcyBpbmNyZWFzZXMgdGhlIHJp
c2sKPiBvZiBhIHN0YWNrIG92ZXJmbG93LiBDdXJyZW50bHkgb25seSBmb3VyIGZ1bmN0aW9ucyBo
YXZlIHN0YWNrIGZyYW1lcwo+IGxhcmdlciB0aGFuIDEwJSBvZiB0aGUgZGVmYXVsdCBzdGFjayBz
aXplIHdoZW4gY29tcGlsZWQgd2l0aCBlaXRoZXIgZ2NjCj4gb3IgY2xhbmc6IGZkdF9wYXJzZV9h
cGxpY19ub2RlKCksIGZkdF9yZXNlcnZlZF9tZW1vcnlfZml4dXAoKSwKPiBzYmlfbWlzYWxpZ25l
ZF92X2xkX2VtdWxhdG9yKCksIGFuZCBzYmlfbWlzYWxpZ25lZF92X3N0X2VtdWxhdG9yKCkuCj4K
PiBTaWduZWQtb2ZmLWJ5OiBTYW11ZWwgSG9sbGFuZCA8c2FtdWVsLmhvbGxhbmRAc2lmaXZlLmNv
bT4KCkxHVE0uCgpSZXZpZXdlZC1ieTogQW51cCBQYXRlbCA8YW51cEBicmFpbmZhdWx0Lm9yZz4K
CkFwcGxpZWQgdGhpcyBwYXRjaCB0byB0aGUgcmlzY3Yvb3BlbnNiaSByZXBvLgoKVGhhbmtzLApB
bnVwCgo+IC0tLQo+Cj4gIE1ha2VmaWxlIHwgMSArCj4gIDEgZmlsZSBjaGFuZ2VkLCAxIGluc2Vy
dGlvbigrKQo+Cj4gZGlmZiAtLWdpdCBhL01ha2VmaWxlIGIvTWFrZWZpbGUKPiBpbmRleCA5MGJm
N2Q1ZC4uMTJlMmE4MzcgMTAwNjQ0Cj4gLS0tIGEvTWFrZWZpbGUKPiArKysgYi9NYWtlZmlsZQo+
IEBAIC0zODUsNiArMzg1LDcgQEAgR0VORkxBR1MgICAgKz0gICAgICAkKHBsYXRmb3JtLWdlbmZs
YWdzLXkpCj4gIEdFTkZMQUdTICAgICAgICs9ICAgICAgJChmaXJtd2FyZS1nZW5mbGFncy15KQo+
Cj4gIENGTEFHUyAgICAgICAgID0gICAgICAgLWcgLVdhbGwgLVdlcnJvciAtZmZyZWVzdGFuZGlu
ZyAtbm9zdGRsaWIgLWZuby1zdGFjay1wcm90ZWN0b3IgLWZuby1zdHJpY3QtYWxpYXNpbmcgLWZm
dW5jdGlvbi1zZWN0aW9ucyAtZmRhdGEtc2VjdGlvbnMKPiArQ0ZMQUdTICAgICAgICAgKz0gICAg
ICAtV2ZyYW1lLWxhcmdlci10aGFuPTEwMjQKPiAgQ0ZMQUdTICAgICAgICAgKz0gICAgICAtZm5v
LW9taXQtZnJhbWUtcG9pbnRlciAtZm5vLW9wdGltaXplLXNpYmxpbmctY2FsbHMKPiAgQ0ZMQUdT
ICAgICAgICAgKz0gICAgICAtZm5vLWFzeW5jaHJvbm91cy11bndpbmQtdGFibGVzIC1mbm8tdW53
aW5kLXRhYmxlcwo+ICBDRkxBR1MgICAgICAgICArPSAgICAgIC1zdGQ9Z251MTEKPiAtLQo+IDIu
NTIuMAo+Cj4gYmFzZS1jb21taXQ6IDZhZDI0NmExNDk0ODA3ZWU5MWUzNmZmY2Y2MGU0YzMwYmIz
MDlkNDUKPiBicmFuY2g6IHVwL3N0YWNrLXNpemUKPgo+IC0tCj4gb3BlbnNiaSBtYWlsaW5nIGxp
c3QKPiBvcGVuc2JpQGxpc3RzLmluZnJhZGVhZC5vcmcKPiBodHRwOi8vbGlzdHMuaW5mcmFkZWFk
Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL29wZW5zYmkKCi0tIApvcGVuc2JpIG1haWxpbmcgbGlzdApv
cGVuc2JpQGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFp
bG1hbi9saXN0aW5mby9vcGVuc2JpCg==
