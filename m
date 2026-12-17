Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F442606A33B
	for <opensbi@archiver.kernel.org>; Thu, 17 Dec 2026 15:49:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FWDKgs8z;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=B9QA30vY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=pqDLAfscIkjixCNw0FNdKa0dWeMO/gks7xmBNT/Y4gw=; b=FWDKgs8zUXpK2GH8EWL8VAyuTT
	HXfltOndDSRA3ppFaRH1gLpcZJAyuRNOV1hIT+SoiVLBfdMBVW4AAdqnevI/FgxDrAnpGhaRY4YSX
	jh2EpRSeam053x3c34XZR5gebjMwRwDLY+YgAIYaUtzexKn9PF9JxKbgavlXUIcC4zqpfO0BqRqGx
	atz2uW7ufqWOo8yI/ggEde6Nr6n14ztHQr9EH0Cc6IX2c6KIOY0JHEI5xAUf+d0jEAZW8K7LiD0hH
	QzOoegEWy4p+CRnm9P89kn+UDWFQ4jQ7aFnJcj4bQqIKxiR1w1g9tlAUPwjLclU8Uuy8pFBRWT0rH
	T6g3T/qQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeDja-0000000HFJe-3zmj;
	Thu, 17 Dec 2026 15:49:34 +0000
Received: from mail-wm1-x335.google.com ([2a00:1450:4864:20::335])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeDjY-0000000HFJJ-0Qca
	for opensbi@lists.infradead.org;
	Thu, 17 Dec 2026 15:49:33 +0000
Received: by mail-wm1-x335.google.com with SMTP id 5b1f17b1804b1-4bc36889656so6171965e9.0
        for <opensbi@lists.infradead.org>; Thu, 17 Dec 2026 07:49:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797522570; cv=none;
        d=google.com; s=arc-20260327;
        b=eM+ktSbskiuj9fZ4yAAHze6k2bEt0XcdLLtd6leCluOm9Hda4Sx9DjSS1KrvMwv3h4
         qQVB+UrBJpyVH5BIOP/uiRjTMG3TRh1V7jXNKB3cGBqqq6GRPvFodDkZriNviWujE7tn
         Pz/8c8mCfsZ7oq9+G6YhsATM/qqfpXjXzFp2l3a6eaSLRt6MJWu4p8VOUtdlzcFAcDMK
         MdhQ/eqoiXTWLV87BJz0BiABNHhuV2gJd1DY1mfy+KkCipb3p6kfYbH5xcF2NUAhbOQI
         0pb8+7GVAebqXrcC8YQhbJvTCSpIO7jjYD/FAHbZd0lAOvYmEJde4m22ToiJlBgz/RBB
         f1Wg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=vagH2Ush0WZ+GQoC9BjuG9DXhM7H5/kyXAlMWBiP3MQ=;
        fh=MdmvXSUFENyCa9IM0o2OrD48qc7mts4Xf6MuVA5kyZ4=;
        b=JDiuDAaV0d/U4CxQKo7hyr1hRUmAHl1/NvUBdKy5Cba/yLdS06E1q3ZsUKD6mqiz1O
         dV4tGFL/FL5ajrVSvyOS1g68+IHQym3FBD3jY7zUDX9IT+iAXIPO3gClRfNZogw1AnNp
         FpUiyK85+rgi6/ID/enFJjpYRCifhl3vPFV7kt3IwuPgyilPlmxDGNhi/qYf02sAFOXA
         hqm6KdJEdNi03BOUVOO61A8Mse8pYuPVSzrtdwirkTxzaUTusbdoijprMRtPy89pDuSU
         YMS7+3ECUagc/Agq6AlRecRj0aUgmvbFuMQmhhXmhgxOW8YzCqbsmUemm/1g7GmpxfFh
         mfuA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1797522570; x=1798127370; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vagH2Ush0WZ+GQoC9BjuG9DXhM7H5/kyXAlMWBiP3MQ=;
        b=B9QA30vYvii/uZT9Vb67tymbM2qFe9EcG0DnybahSoH7p8IS2XWQL1hnpXVp5E81IG
         /EM9VIWM/h8zRa/9lO/L+mwcwekhUW2Nym0hYBma/l0W3yu9eXNOGJ7XTXe3sM02KL0m
         l+A9ULC11OOFOEqvi3DwMiTQ3MRsgrfb5isJ6fxa9elXuwleQ9sRHRrVqrJSQLzI+ev2
         uZIA4+Sl4Plbqv0WG6Cy1zQAwkrjxKOiETN/C0uQe/QK+gVjVjO0XD26EX6KZzkC+K+a
         Fdc2Uqck74TXFlavPpP6bWvi1E1opoaU1Erj3YWJLGskSUp+aEXm+G1igN3dAvoWB6qc
         JNGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797522570; x=1798127370;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vagH2Ush0WZ+GQoC9BjuG9DXhM7H5/kyXAlMWBiP3MQ=;
        b=ON1WlQlS2jdJ1A9vpxolJ2rqbnTmZ+q5B6eyDsYptqrdpeFkam8mizhYt82nxylIZq
         ycERWznJ/DBZ9ATMBbpENhqKNAA99liFnAVRStL2CPr4Zfzv3tKRniFb7u2nsZ7w18gO
         06IpbDafd4vzzS6Lqe+gHt3L1wo4qUfecPoZreuzaawQ3Igu/AkZuKFcVsUD0xfUI/ne
         jZ5LAs6Aul/opaUb29W+cEdBafBqH/eBc4CrZ/6D+0SEYSLqg4OWxUddExE7uZOneFa1
         YdcUt23fv9ibCjct7e3ll36VxIWIWXkmG/+HlYFDnCjd843byEynEeP1/TutD78xb+Gf
         7aYA==
X-Gm-Message-State: AB4q+uGh16oW2gikl3EhIVEqKVgtCK3nbEEAWxtFGsxG0MiawuvoqBRF
	K04/w1I5SQJuc8NNIYJbaZoy7r56dHaJ4hqODvvkHEry6rfDlx5OOt5Jj3Da+3dzq219ii8NhOJ
	HOhB7QxfQ07XU5Arco4DRRmKIX5gRVfkA1V8NXJgWSw==
X-Gm-Gg: AZFdTZd9uafTlw07NJxgTSx1H83snk0ewETAqqmz36G+n3OGEUyHWUVzL/NBWaT+vfq
	bq7fRgS47tFti/MjluBdEcRRQyeAX+dz3xp+Xd69QxYXQuqxzhlO/3o5HXU2aj05nUZhyJ/iiWU
	+tXE0G+G7hYtXN0UOlNjIh5E5bJ2PvvZYOyrVGKE7WIrByyA40HvGYePvVcVSG5O7G6qRq93uTK
	mYxSAGu9VTJy6y8/T+WBpsUKJElu4Sf0Zt1klkeKLhYgzM/hIDylt3c4xlutMpV8CViSx97E2bd
	GeerpKCS6CQ6T8c/WRWnIvZTS7srryDk2OEXd+wfSGGjDkcYhEPrsa/8/OIQbnF67N7v7Qs0P+d
	JqJUI3hQ0N5N0Sa0KNolNvgfaXha0icMA6Dz/5v3rzmzH5cd9v7ALV51rc4NwT/eM9VoJCctOfe
	qDPExVxKuhfGvk7O0Oo4dSet/0wnbtHy8FHWaidLw/Oj85rWwDDYSXFcB2jwDZcH2n86vRfUB3o
	w==
X-Received: by 2002:a05:600c:a117:b0:4bd:a28c:1fa5 with SMTP id
 5b1f17b1804b1-4bda28c1ff1mr9306725e9.30.1797522569888; Thu, 17 Dec 2026
 07:49:29 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261213113640.828894-1-rahul.pathak@oss.qualcomm.com>
In-Reply-To: <20261213113640.828894-1-rahul.pathak@oss.qualcomm.com>
From: Anup Patel <anup@brainfault.org>
Date: Thu, 17 Dec 2026 21:19:16 +0530
X-Gm-Features: Aa3M54oEdv5BJ1tQ1tais0GTfvcZp3fgSPlUlyzXCS-Dy1rvN0IiXNSBr7YYcAs
Message-ID: <CAAhSdy3kq9fNF1mS2AUt4b2VvGtjGuJxG4x9ptFi2URWMg57iA@mail.gmail.com>
Subject: Re: [PATCH 1/3] lib: sbi: init the ret to fix error due to maybe-uninitialized
To: Rahul Pathak <rahul.pathak@oss.qualcomm.com>
Cc: opensbi@lists.infradead.org, rahul@summations.net
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_074932_293182_41255341 
X-CRM114-Status: GOOD (  14.93  )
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
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gU3VuLCBEZWMgMTMsIDIwMjYgYXQgNTowN+KAr1BNIFJhaHVsIFBhdGhhawo8cmFodWwucGF0
aGFrQG9zcy5xdWFsY29tbS5jb20+IHdyb3RlOgo+Cj4gT3B0aW1pemF0aW9uIGxldmVsIC1PZyBy
ZXR1cm5zIGludG8gd2FybmluZyBhbmQKPiBidWlsZCBmYWlsdXJlIGR1ZSB0byB1bmluaXRpYWxp
emVkIHJldC4gU2V0IHJldD0wCj4gdG8gZml4IHRoZSBidWlsZC4KPgo+IFNpZ25lZC1vZmYtYnk6
IFJhaHVsIFBhdGhhayA8cmFodWwucGF0aGFrQG9zcy5xdWFsY29tbS5jb20+CgpQbGVhc2UgYWRk
IEZpeGVzIHRhZyB0byB0aGlzIGFuZCBmb2xsb3dpbmcgcGF0Y2hlcy4gT3RoZXJ3aXNlLCBhbGwK
cGF0Y2hlcyBsb29rIGZpbmUgdG8gbWUuCgpSZWdhcmRzLApBbnVwCgo+IC0tLQo+ICBsaWIvc2Jp
L3NiaV9tcHh5LmMgfCAyICstCj4gIDEgZmlsZSBjaGFuZ2VkLCAxIGluc2VydGlvbigrKSwgMSBk
ZWxldGlvbigtKQo+Cj4gZGlmZiAtLWdpdCBhL2xpYi9zYmkvc2JpX21weHkuYyBiL2xpYi9zYmkv
c2JpX21weHkuYwo+IGluZGV4IGEwOWEwOWRjLi41NjAzOWYxNSAxMDA2NDQKPiAtLS0gYS9saWIv
c2JpL3NiaV9tcHh5LmMKPiArKysgYi9saWIvc2JpL3NiaV9tcHh5LmMKPiBAQCAtNjI5LDcgKzYy
OSw3IEBAIGludCBzYmlfbXB4eV93cml0ZV9hdHRycyh1MzIgY2hhbm5lbF9pZCwgdTMyIGJhc2Vf
YXR0cl9pZCwgdTMyIGF0dHJfY291bnQpCj4gICAgICAgICBzdHJ1Y3Qgc2JpX2RvbWFpbiAqZG9t
ID0gc2JpX2RvbWFpbl90aGlzaGFydF9wdHIoKTsKPiAgICAgICAgIHUzMiAqbWVtX3B0ciwgYXR0
cl9pZCwgYXR0cl92YWw7Cj4gICAgICAgICBzdHJ1Y3Qgc2JpX21weHlfY2hhbm5lbCAqY2hhbm5l
bDsKPiAtICAgICAgIGludCByZXQsIG1lbV9pZHg7Cj4gKyAgICAgICBpbnQgcmV0ID0gMCwgbWVt
X2lkeDsKPiAgICAgICAgIHZvaWQgKnNobWVtX2Jhc2U7Cj4gICAgICAgICB1NjQgZW5kX2lkOwo+
Cj4gLS0KPiAyLjQzLjAKPgo+Cj4gLS0KPiBvcGVuc2JpIG1haWxpbmcgbGlzdAo+IG9wZW5zYmlA
bGlzdHMuaW5mcmFkZWFkLm9yZwo+IGh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4v
bGlzdGluZm8vb3BlbnNiaQoKLS0gCm9wZW5zYmkgbWFpbGluZyBsaXN0Cm9wZW5zYmlAbGlzdHMu
aW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZv
L29wZW5zYmkK
