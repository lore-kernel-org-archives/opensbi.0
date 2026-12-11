Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF848606A31A
	for <opensbi@archiver.kernel.org>; Fri, 11 Dec 2026 11:40:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4g3Z2Uzd;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=IegrOTlk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=oNh+HQGD5BZsGq+IZa4/oy2vqXJJNaSVM3M43imKdio=; b=4g3Z2UzdrXe+Jjd40XC2Y8O2OZ
	8T8pkajxAM8/aesLKBaSy5ZwSZs42JTshHS6ufypyzRPwLUhRJIo5Q4XYa0//nX+eWepi+Bcl4n5Z
	PVyhHgP/+GzCY7FvcAOSVZbYQAXJIznoLLeCPVeb806IKef04cR5gmacaZY5rQO4YqYJstM60sys1
	4rCN0Odlj9ar0qfUjYvMQzXcfrjOk3A5V3+nrJIyGdJlNSYK5lXQ8lo1Sz9zxoKryk+S0eTff+h9I
	v+MIpJNYky4rFGRDjVmLSE9Vh4Ct9//WaXPh7101eSgYZRv/aDv/235k72ctR5xVKA/vKFsHdivgI
	IqniX//w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbyz9-00000000aNv-0S8X;
	Fri, 11 Dec 2026 11:40:23 +0000
Received: from mail-wr1-x42d.google.com ([2a00:1450:4864:20::42d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbyz6-00000000aNT-3vU5
	for opensbi@lists.infradead.org;
	Fri, 11 Dec 2026 11:40:22 +0000
Received: by mail-wr1-x42d.google.com with SMTP id ffacd0b85a97d-490d59c3edaso355779f8f.1
        for <opensbi@lists.infradead.org>; Fri, 11 Dec 2026 03:40:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796989219; cv=none;
        d=google.com; s=arc-20260327;
        b=T6Mnskd+mt9ZaZbqRFyqQzfpX0JiW2+eQIGwHcbCnNeKYDTjzlhIZqe3CgewgznplD
         zgoO3LqCZp38bXLNYBGELJvu2jvO9lLAzxL5FSKWYrZ3klRGFRAGnO952rbHz7iUeIWy
         dC+wH5AgQ1zHfoUDPjE9favUI08EU5r5MoVE+2gXNa7gdYnrkzVccrCYFdv0d+T9ryX8
         mf9S6PcXUENmJXhRy9kebf0wz14ZqheosuUtnEXNDEe/LtSxVkyVYbiBr8PXOXujuYky
         fohZaDsF280Ap5A20ooFpa9WOHmmh/67uVzZQ3QnYOSufHNVNEIDp2C9c4m8Apypdop0
         H7Gw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=YgPZmeOfKU5DyWlGgHPaLPcFhb3PzEecYv5p8dg4z0g=;
        fh=Nbe+K3wAA7UOuk7HaMQp56/47mQ3FrG3TDFKR5x2WKY=;
        b=sO21cF05ZFfC4lEpMoQqKj36m9ycp72mlftFJYMWfonpZfIOog63at3IhFsoDPZ4+F
         i1cI+xS1bhDng0x+62j5yan7HvNKnrdC5wyh2neIwPE6gHP/t2yle5hH21AHiPnXUw0G
         VY8/OuciXQlRd9sorMqeOP988sW8pIvv3v3RE0qlLjJQ2891/xTpeDXmh1qTVQUAGo7R
         pPUDAxCujn9q7rQ5iNDLKW9lD1ZqMuDPFtyrci5k8mkqyGhSHHQqcOQFiHGWAbplFEYM
         ZWnr3LbbP+1c4K/SjfNExGlIzhp5GCdbHFa1cqq6ZNgxHVc9jUro6PIjDt6HSBMKVQXz
         WuDA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1796989219; x=1797594019; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YgPZmeOfKU5DyWlGgHPaLPcFhb3PzEecYv5p8dg4z0g=;
        b=IegrOTlkpZMrlHxPAdcU4DTb7zEq36bGT9PSNdwsRFcZZe6dYUUnpAGxTRxKxhrozZ
         bQDoTZxx6Y7g8sn4iVYZTIvswTqJhdj3rgj6orFaksC50vLOS1ZNSUgbJSrdPlDKSG6s
         sHJprFD0GBntPi+5CVErKNaD5QNWrQSCTj9qLwPZ/0xTKIVTUW4VzJrEy9pTSY9rRKw/
         8F9J5SnFyGwm/+iSFTMgU8t0yHd4itvkdo245gCEmeWaVttveBTU+8CqNoWv1rLrr3OW
         EPddzWIpML45LatLLC58zZk4aI7ZWM3pVGpk+3EkowhNpcnGl/bqiDn9W/KFWbWPOFHd
         pkFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796989219; x=1797594019;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YgPZmeOfKU5DyWlGgHPaLPcFhb3PzEecYv5p8dg4z0g=;
        b=MC0Of+nCAkLj6eWBm3sZu5K0YhwXFSHd+Q/SpF08qdBW/6VOS10ufkp72yC4JhjKSn
         QSyIb6eHWAODOVCIvCLAsD9hQpN6rQA5zyL9mqsIBpKgEHZpjI35k9N5D4t1Yf4nCUNo
         OQJHuEf+Nsig/tQl/MFIpsyZ7HkwTMV1UKgZOUIWzB2aWeWXlLNcNbopbFZxTjUP4jh0
         UP3gzlybDi/P/TY4BrMKfUNJaox+qcIu4cbwWdgnY56qu9j/rHkzZIzu9q5TPLh7Ogrj
         g+o7dqBY8JJ4KYYxC9oNHg5UzGk9GdaKj6I4BnJiyNC7OgZUrbZUtaRLoap3uTUBk83C
         s3Kw==
X-Gm-Message-State: AB4q+uHVWTxDaBkho7WOPil5qpKcZm2W+FmQOtV1NFFEMf0dKwu7GbKX
	ytiGppjnVOKh+/6zv6pqBpGpF8SEZ0ATCb4LDUl7ichuNLZEn0/iWadnW17LjgPknVBFsoqn3eP
	+jqzvSpiWvKe6vDofLI+4p4kqtC/vTuUFBym0de35eKHPWhtgtGow
X-Gm-Gg: AZFdTZegN07sGjjwNRRg4Qk2ULP849TngP/b1OgOEJayLSMG/u+jccbqABfdiHGAbbo
	6L749t9+bkywRcXByLBjiKWZE+RDO4XAS4owBzmipowHad4x1yevgFXDi9tZOsmCdHRXTNVbC6H
	u2PG8EZofYQSY2xPuOkQJmiFW77xWSgLwro76FRHqt2tcBQ2cNHFQr7PiRGDEJkir/17JYHtkbR
	t18ZTuqOTIZ2w1eN85cGTOyd0TMLzNMI9uVv5lylDfwCX+QuVZmQ7JOaCcSVH592vmERtY8Ux6S
	ZIOkzmA2ckPtpUXiVi5ZXjqHj0emPDOg02rqECMi79zPzDslj0cXHQrjj3UOm9SkP1mwrBzLhju
	jDfvo6MQZTPOznkUSBo9XgOtUxfyV2IMFoZZm3ulJ7Off9G2lwjDh+xXn9TEnvxH6nPzSsCmErM
	7ukaisMqxH0LzVPsvB1r6QhLDsuVjfX8tUaf/jg8/S0pyN9XCnmTka6u4=
X-Received: by 2002:a05:6000:22c6:b0:4e1:7594:a89a with SMTP id
 ffacd0b85a97d-4e38ff3f5d3mr2733567f8f.2.1796989218481; Fri, 11 Dec 2026
 03:40:18 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20260930054210.3498806-1-leo.liang@sifive.com>
In-Reply-To: <20260930054210.3498806-1-leo.liang@sifive.com>
From: Anup Patel <anup@brainfault.org>
Date: Fri, 11 Dec 2026 17:10:06 +0530
X-Gm-Features: Aa3M54pz12HwiEXiYfdPlQsBWjM92e2s3b_eLWj5K6IQEk0y9d_-iLjcq2547QQ
Message-ID: <CAAhSdy36a=wseO6k79aSgocgS7_5rbv6_EvvwJo6m2n2C26Jhw@mail.gmail.com>
Subject: Re: [PATCH 0/5] Per-hart feature-configuration CSR support
To: Leo Yu-Chi Liang <leo.liang@sifive.com>
Cc: opensbi@lists.infradead.org, zong.li@sifive.com, nick.hu@sifive.com, 
	samuel.holland@sifive.com
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_034020_994638_0E1C3972 
X-CRM114-Status: UNSURE (   7.02  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-4.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gV2VkLCBTZXAgMzAsIDIwMjYgYXQgMTE6MTLigK9BTSBMZW8gWXUtQ2hpIExpYW5nIDxsZW8u
bGlhbmdAc2lmaXZlLmNvbT4gd3JvdGU6Cj4KPiBTb21lIFJJU0MtViBpbXBsZW1lbnRhdGlvbnMg
ZXhwb3NlIHBlci1oYXJ0IG1hY2hpbmUtbW9kZSBDU1JzIHRoYXQKPiBzZWxlY3QgbWljcm9hcmNo
aXRlY3R1cmFsIGJlaGF2aW91ciwgc3VjaCBhcyBicmFuY2ggcHJlZGljdGlvbiBwb2xpY3kKPiBv
ciBoYXJkd2FyZSBwcmVmZXRjaGVyIGNvbmZpZ3VyYXRpb24uIFRoZXNlIENTUnMgbXVzdCBiZSBz
ZXQgb24gZXZlcnkKPiBoYXJ0LCBhbmQgb24gaGFydCByZXN1bWUgdG9vLCBzaW5jZSBhIG5vbi1y
ZXRlbnRpdmUgc3VzcGVuZCBjYW4gcmVzZXQKPiB0aGVtIHRvIHRoZWlyIHBvd2VyLW9uIHZhbHVl
cy4KCndoeSBkbyB3ZSBuZWVkIHNlcGFyYXRlIGZyYW1ld29yayBmb3Igc2V0dGluZyB1cCBtaWNy
by1hcmNoaXRlY3R1cmFsCmJlaGF2aW91cnMgb3IgY3VzdG9tIENTUnMgPwoKT3RoZXIgcGxhdGZv
cm1zIGFscmVhZHkgaW5pdGlhbGl6ZSBzdWNoIHRoaW5ncyB2aWEgZWFybHlfaW5pdCgpIG9yIGZp
bmFsX2luaXQoKQppbiB0aGVpciBwbGF0Zm9ybSBvdmVycmlkZSBzbyBJIHN1Z2dlc3QgdGFraW5n
IHNhbWUgYXBwcm9hY2ggZm9yIFNpRml2ZQpwbGF0Zm9ybXMuCgpSZWdhcmRzLApBbnVwCgotLSAK
b3BlbnNiaSBtYWlsaW5nIGxpc3QKb3BlbnNiaUBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9s
aXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vb3BlbnNiaQo=
