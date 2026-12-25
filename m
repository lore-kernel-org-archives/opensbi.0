Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6958606A31F
	for <opensbi@archiver.kernel.org>; Fri, 25 Dec 2026 04:09:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qBUHK7bk;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=nmgdXsdz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=AwlIrp37F4s4X7nqYM3gfEfljKVZPkdpOL7U5G7eNRg=; b=qBUHK7bk5sFnza3RI1+G4cb9xV
	z/X6MkBdQ8f6tMDJPf4zRwOZ5GJR3QCzFbQcltcNKkkBj+fbQo/I3+dmGBcl+tUxYcpTbyxgzHU1k
	OtN9+zbcyooyv9Uj0agKezyBhNYhxH4KpEycYY66SCGyWNQIay5qK/dDa5dC0nNk5a6MgXE3zJ8o3
	KbBZ4FdxT3dFPt9Z2r8EGSCKSvi8Q6usFnwcvpQD1Rcv+pxExKoZZvG/0P3cb/acxiRpT64oLC4Lw
	eZkPI3oFYO++bW5eZAWKOZ72PYNY3TQsCWej5owzk3osC2bSqML+VzkenmKRHfG3nWAcQRLFHy+R/
	AirBiDdQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgwc6-0000000FxkO-1gdc;
	Fri, 25 Dec 2026 04:09:06 +0000
Received: from mail-wm1-x334.google.com ([2a00:1450:4864:20::334])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgwc1-0000000Fxim-27eQ
	for opensbi@lists.infradead.org;
	Fri, 25 Dec 2026 04:09:05 +0000
Received: by mail-wm1-x334.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so22309155e9.3
        for <opensbi@lists.infradead.org>; Thu, 24 Dec 2026 20:09:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798171739; cv=none;
        d=google.com; s=arc-20260327;
        b=S0Q7HP+uAagYrl8nqOtnwDbn3EctsBjYsuPq3/aKcT2MvqpVO/m76rwtvHpjS+xg1s
         f4ApL3KE3KBh3u/0mbJ2nz1xb90WuuQpBNSSGmfrv5faZEyyQaiZemy99Gd65zX69wT2
         0BY7kmKDW3SM4UZc9L+O3fKdvqFX26+D8ZnmTPPYiytDDkfiniLymME0J+5AG3tr+gaR
         WW2Peik/qaSboIIs6c4hKbTguwYCYVLZMx+zJ07wIyEuVMmizVErMcEvHC2JTJaFUULb
         U7SPPgJhecCB4q8Bre4K9RajeViqKkcXQv5Jn84lhYy3yesxhz5ZAi9BJHuVOWawhhsa
         kG5g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=sz1/HwY6nloL/otOzD6uQcMZ+HV/zyV2gSSxjCqMQiY=;
        fh=0zT0KIhzoSwcNHB1qjkFnm3a0fIlWkoMaRsX5JMO/sA=;
        b=XWklxOX8k3Zv1Fjxr6ojZbXpLvi0kvItNbKUVlSs+uOM0Z4Uk86hJgVMQxXzGPfCRr
         kmT/xYKefudulJXdVQThJo650YOKu2nHWKNF0emdcLDoMO8dbBrDLJXyCFj+42kUzUyQ
         V5lvqPM5GYDsFsXTxnofW2QWSTQgzZO7T/HZDQvz73vN65eGsy3Dq+HUyIkdUPtrFOg1
         ZVxJZ5dEv0HEuU2gqpP4fhWfiYr/a1chwFU0L9DsvvOkPcTYVHYKDKJ1w0tN6oIYJRW2
         RhFL319Ae8cudybDw+XRXmMq7DEkozzYG7AMCVfo7Lk91cvuNrU8ogX2P3iDonKM16Kq
         opzg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1798171739; x=1798776539; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sz1/HwY6nloL/otOzD6uQcMZ+HV/zyV2gSSxjCqMQiY=;
        b=nmgdXsdzcIxSuNRLjYX5SQtO4kzWuDO4xpwGWxWMQwNwRVGS4RwfYNHmdqs7l7Ojdm
         4ZLWWJnNn2YMKwyDAm+FqKJCOvtN2/oCV1iS1jEcpDiVhVZyza2CzHfZ8nKtfLYhBuei
         KigTWbbIrUf7eIwpyn1+UoxY8eZHX0K7jawEuuGXCl1RsUET4fyVLoZyq0MqtKB1/E+e
         +h+StYT035iwFqUbNocybzmCqHQOgDqB29/QcBXAYUFLVllA6otBAkHb9yshTECVikrJ
         MNq9T68aZ54u/4/ruvd+IqYOwNnFAXvtHT1m5t57wb0Qo5sEslnp+xBw+Q/nII+8Cyv3
         sHKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798171739; x=1798776539;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sz1/HwY6nloL/otOzD6uQcMZ+HV/zyV2gSSxjCqMQiY=;
        b=0i1p8jFlUa/Z+aaktqkgHBtmo3PEEpWOLQohUsAY3DCFSes+a7AbDMx8w41f+Vu7hw
         lZlaBVJ3507Y4foPHut7AFddJ2Mifs3prba39tlJbb6hiW9cJeyYQq+/S0DMekWmvI1L
         qfI/ZyEoE9klLwKZ+JNhtfHTJrnO4ruMOgRdno0vK9lapUyiyv1cHosKr1JSRlQuQzqM
         92cBXkvYOTBzTV/7L63ARLSkj74joULAQ974/fm070RamfDodLSj1G1rm6cbE39nB+hz
         cmfGEDEW5a+ipa1AHKQe+h9Uc2Oit3++bj3OUMFPTZJzv50y4b57IAR15QHptRUMOW1u
         TQnQ==
X-Gm-Message-State: AB4q+uEyuRteibwwRsWtBAB1/8YCkVc2gDW/itZrEgcwvQjFnBzZQA6G
	N1RFYH+lJGZXPaAMlFqjGNTmmB5QXU7lfWr5YQxmeY2WJFPtceVzLoa+5coCUB31t49lHqwnWnf
	KI6qUE30wkJG2MXJmDzmHombHKANWBDIPpgoMmKJ/DYHd88o31193Bmg=
X-Gm-Gg: AZFdTZeIB2Nm9um38yHW5ImXDhil+mVxetWBAyGROLi841f/uflF7Riyf1ZEI9SsQZc
	BmtIA+uf7cYRv7XvzV2JXWdRnjRCieKi6NbClOZ3zFh9yjLvIdsy0fejKRNQjs9BlOhrlyK0aG0
	+cuV13oGCe4SPs4GBlpwR/s3WePO9CHW8bZqvmi/lWkloawNkeinujRdAA+gER0r1oOtAWrL2CT
	cmxK+pOFnHt3xIZLM1YwUoR4DDwWBBu1pZAT3XxDz2DhRwI9WdlrpGplCzOUdGo/G6CtzF177Yj
	t4O9ncS+OMJKZCA1IB8Nhjx9mGZocCbsacdvONNx69iaPLTVL2gacScWJS0u+0LUVZR6TBphQc6
	P8N8kW4+wRUyqfgbeV+cz2qHvfm4OHALB0oVeM5vYIgQ/BOFPxGLTdBn+yHt9Bpzbt2FBT3knTa
	oUUMumwwYMZy23W1J33h9Tx7HQWAKlxW1WerSAUtG1+C91e7YTD+17kKbxIwv9r4nCzzC/qAqir
	QvJ
X-Received: by 2002:a05:600c:3ba9:b0:4bd:d2be:c89c with SMTP id
 5b1f17b1804b1-4bdd2beca89mr150121075e9.0.1798171739606; Thu, 24 Dec 2026
 20:08:59 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261208002855.4002960-1-samuel.holland@sifive.com> <20261208002855.4002960-5-samuel.holland@sifive.com>
In-Reply-To: <20261208002855.4002960-5-samuel.holland@sifive.com>
From: Anup Patel <anup@brainfault.org>
Date: Fri, 25 Dec 2026 09:38:45 +0530
X-Gm-Features: Aa3M54qshonkY_E4xz8qUu806lz_tN9gh_vou18welTNcRkg54o9c1uQAnNPeng
Message-ID: <CAAhSdy3RVkrJMZ6ryFnFmtVrbfhuGo8DKZPNUvaqLRg6MykCwQ@mail.gmail.com>
Subject: Re: [PATCH 4/5] lib: sbi_heap: Handle sbi_heap_alloc_new() allocation failure
To: Samuel Holland <samuel.holland@sifive.com>
Cc: opensbi@lists.infradead.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_200901_557842_882A1F1F 
X-CRM114-Status: GOOD (  13.84  )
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
X-Spam-Status: No, score=-15.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVHVlLCBEZWMgOCwgMjAyNiBhdCA1OjU54oCvQU0gU2FtdWVsIEhvbGxhbmQgPHNhbXVlbC5o
b2xsYW5kQHNpZml2ZS5jb20+IHdyb3RlOgo+Cj4gUmV0dXJuIFNCSV9FTk9NRU0gaWYgYWxsb2Nh
dGlvbiBmYWlscy4gV2hpbGUgaGVyZSwgc2ltcGxpZnkgdGhlCj4gdW5uZWNlc3NhcmlseSBjb21w
bGV4IHNiaV9jYWxsb2MoKSBjYWxsIHRvIHNiaV96YWxsb2MoKS4KPgo+IFNpZ25lZC1vZmYtYnk6
IFNhbXVlbCBIb2xsYW5kIDxzYW11ZWwuaG9sbGFuZEBzaWZpdmUuY29tPgoKTEdUTS4KClJldmll
d2VkLWJ5OiBBbnVwIFBhdGVsIDxhbnVwQGJyYWluZmF1bHQub3JnPgoKQXBwbGllZCB0aGlzIHBh
dGNoIHRvIHRoZSByaXNjdi9vcGVuc2JpIHJlcG8uCgpUaGFua3MsCkFudXAKCgo+IC0tLQo+Cj4g
IGxpYi9zYmkvc2JpX2hlYXAuYyB8IDExICsrKysrKysrKy0tCj4gIDEgZmlsZSBjaGFuZ2VkLCA5
IGluc2VydGlvbnMoKyksIDIgZGVsZXRpb25zKC0pCj4KPiBkaWZmIC0tZ2l0IGEvbGliL3NiaS9z
YmlfaGVhcC5jIGIvbGliL3NiaS9zYmlfaGVhcC5jCj4gaW5kZXggYTY0Yjg1OTEuLjViMGY4MDhk
IDEwMDY0NAo+IC0tLSBhL2xpYi9zYmkvc2JpX2hlYXAuYwo+ICsrKyBiL2xpYi9zYmkvc2JpX2hl
YXAuYwo+IEBAIC0yODUsNiArMjg1LDEzIEBAIGludCBzYmlfaGVhcF9pbml0KHN0cnVjdCBzYmlf
c2NyYXRjaCAqc2NyYXRjaCkKPgo+ICBpbnQgc2JpX2hlYXBfYWxsb2NfbmV3KHN0cnVjdCBzYmlf
aGVhcF9jb250cm9sICoqaHBjdHJsKQo+ICB7Cj4gLSAgICAgICAqaHBjdHJsID0gc2JpX2NhbGxv
YygxLCBzaXplb2Yoc3RydWN0IHNiaV9oZWFwX2NvbnRyb2wpKTsKPiAtICAgICAgIHJldHVybiAw
Owo+ICsgICAgICAgc3RydWN0IHNiaV9oZWFwX2NvbnRyb2wgKmhlYXA7Cj4gKwo+ICsgICAgICAg
aGVhcCA9IHNiaV96YWxsb2Moc2l6ZW9mKCpoZWFwKSk7Cj4gKyAgICAgICBpZiAoIWhlYXApCj4g
KyAgICAgICAgICAgICAgIHJldHVybiBTQklfRU5PTUVNOwo+ICsKPiArICAgICAgICpocGN0cmwg
PSBoZWFwOwo+ICsKPiArICAgICAgIHJldHVybiBTQklfT0s7Cj4gIH0KPiAtLQo+IDIuNTYuMQo+
Cj4KPiAtLQo+IG9wZW5zYmkgbWFpbGluZyBsaXN0Cj4gb3BlbnNiaUBsaXN0cy5pbmZyYWRlYWQu
b3JnCj4gaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9vcGVuc2Jp
CgotLSAKb3BlbnNiaSBtYWlsaW5nIGxpc3QKb3BlbnNiaUBsaXN0cy5pbmZyYWRlYWQub3JnCmh0
dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vb3BlbnNiaQo=
