Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 666D2606A31A
	for <opensbi@archiver.kernel.org>; Wed, 23 Dec 2026 12:16:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ER1qFKZ1;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=BEGa2J+d
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=u+Qc4srmXww2G4jxPQ1KkS9ADtPik1nHTEDZrqBwq8M=; b=ER1qFKZ10Inc0wyP0G7RP0eIOS
	yxXSa3J1WoEJTUTjGorJ2ZHnFQdGWbmWUs7qE0ZXjMBwyQ07utoIkaoLy+1ZqBAQAK7wkwKxgKHck
	TUH6xbe2PfJlQ2c9b44maim/THvdDqzl9J5cm7MIYM2JO8C89rTXtKIWMuusQGUOF5jIaunyFvANv
	x0RUYgK9RaOlAFmstOM5OhS4ONpnbrpEGMY7YK8Jw2J2yOaUPpPsyNCsvZC5gwiN+ANOKhv4x6v0G
	UYxppEKCIe9nG054xlbj02DXBkXfYtkuPvXUJn7Kzg3HSjWrYzHr5jN00ee/NNqMhHAr9n2J7bTtY
	VZr+itcQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLGu-0000000D7pO-1pzR;
	Wed, 23 Dec 2026 12:16:44 +0000
Received: from mail-wr1-x436.google.com ([2a00:1450:4864:20::436])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLGr-0000000D7oB-33zb
	for opensbi@lists.infradead.org;
	Wed, 23 Dec 2026 12:16:43 +0000
Received: by mail-wr1-x436.google.com with SMTP id ffacd0b85a97d-4ed62c3bb67so1127471f8f.3
        for <opensbi@lists.infradead.org>; Wed, 23 Dec 2026 04:16:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798028200; cv=none;
        d=google.com; s=arc-20260327;
        b=eEC16k6jSKUdegEm+PrbQB0mnJGEj2aszFKhwgAcoblNt4A9/cg1VXnpOQk/xmvUVK
         ky23oxF5FKZ9Dx9Sl4WDS7PwL9nRwBCmYdwm104/k4X8L6r5zynaeP+kAo5zvaHsns1o
         6jbltPd8eEPjopbaiEJalYOy5UXRIPbs2Toc3hIWuku7Cbr3SvGGXLGJS5AiskIqj1QH
         ID8t14t32Wxt5amSb5Aixhe8XrE3+S/DzdlncQFV8Ma9gCepY7bjfsaRhxKf1vXMSYOy
         kQq41a4xSPmEmTSbW3caPx5AJiahXfv8iSGEPwrFk47UxSosTxC8Ay04pbxloTcggPeT
         LEBw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=k3byobEM0AKTTdxAa5rGOIIbIxFUAXwyF/Ya4sZWAXE=;
        fh=0zT0KIhzoSwcNHB1qjkFnm3a0fIlWkoMaRsX5JMO/sA=;
        b=mXVcPLZleYEddtImexETWXL3+4Hx/PllXD81qd1ATi/edtWl6wxGjzsXVmRFU+h4TG
         9RlVOt7YvDryzlFCBy357vp8rGHRtrD6EQSe5eHitLgqatp/9wfzQJeStXxqds86wfrx
         9EL/BoODuXW/L2CfzkvjWgK9STz3YhQyd3tE2G78LeUgOUW+Ty8EZL5KGd6GQE0duM0F
         TY+9MmCUlSf/JbsHOGKc6kk6wRMKuOMvXO0d3Iy2/N5Mh94yNLQqsvr7hLR9/YvMkqIZ
         n6dxCkNV+lYPoYEJdZoapfrS3R8tYgYijf5P833rVaekmFFO0et0A4++sLn80P6yjZXh
         OrfQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1798028200; x=1798633000; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=k3byobEM0AKTTdxAa5rGOIIbIxFUAXwyF/Ya4sZWAXE=;
        b=BEGa2J+dhrkG5Svf5Roaxb3Ou9OCamZPZPZQv9dIEMWRI++xIaAhG55vq26WaM/ejA
         s1TaMgT/81b2kdk8dTBMbz+0ybZuBKpWDR35tdebbbR8WZRr97qNagDlITv5MSH7OpW9
         srGnA+MxQigfKs7m/fA4heVxKaRaXuCb3h2kVXS5JONkAxhDubfxGcRvCK1cN8dGa5ot
         zLuiUrwErPDr7DOdqx5pYNY5meHPq0F6RpMAKYq5PP2FEP5cFR6IKtkADTWTdRrv6LPo
         HEY0b2b5ZpkRWtZCCIq+/h0QxhHFwxU6qEVJm89bU+4Cb6a8eG7vm2SPhTsv2m3UKOEh
         hlxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028200; x=1798633000;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k3byobEM0AKTTdxAa5rGOIIbIxFUAXwyF/Ya4sZWAXE=;
        b=c36F+2SNifps4tejp/hAi/U6ocE7ERR5FNTWbzNSvHw4JlhD1uDymdhYHd6Cz+f+NY
         WNdG/O83e7uqi19+30UNLdflX6fZ7QLmUeOCwDFr+t4Tv+5qewMZl4dx4wasR6J0+RbY
         OPdcT+Si3NQ2XHbuCFqE3UdZRRjkXq7/fz9bpHC2Q8rDJ0uJOqahnRwdFOh78TfBHaXp
         pMQmNy0VCcz8edUTFkah0zNTFmnj7j3JMLO5hozKw0rXFRMfxFCNPjqmrU5eHrIjcV6t
         l035iDEQc90ttiF19X6+HyU0iAFsKAhd2iWNgfxZwbfqvFzFRop1d5+h3K0MtI12SFVx
         NTRA==
X-Gm-Message-State: AB4q+uFgMI8Z4b1nGxSIxmPoXWuN2h54DXqyF9xxDxfdfZIBcZhWrPhn
	hDRiPU9WXw4bZTC7OGD++8CTT8NZ6yXgXaFa+3/IMQAKcK0kP9lvxLjxsWoZatHwhZNv32PT6BE
	xFiK/t/8ICqI5wMoinhyas0po7XSCrRoF+3trjtzwmi1keI52fhsu
X-Gm-Gg: AZFdTZfW+f6/o+yle5ymmKodRMn/AJl3Rzsicie82oWMEmVgd04/MZxCH27DsLhNk/5
	tkM+37LmJJg0JvE4r9AKknE4n9vaUjDHbj6ppd8suwFCgzF7iKb27FduKHlnxaNQRHTNkvJdFws
	ljS7/uLBS0WZrOoKhRyn5t2XvPqqi8UQ7jDnP586cMAgTh780MRAPoYwz8giKViA88a06Vu1tMs
	TFJnEhTPS4b6jw2VhJeePw0v36uFVlf6VspaSORtFlJL0XwTjzQA0oUVR8Dp5SaCctuVmuv7kOM
	vtQRdzvb5aT3HtgzYo+MFWmBZ5MnmGxhCOzKd0EUTwJZ5uVk3saYKQU1OUPtyTJuClxjillRjbW
	qM7x7Ssvs0W8KEN2v1PEqgkw5jEKRTwXMebYAS+/DmlCsYwDbk8Jxy8hnVE4F93noSqg9YVqhag
	3/QCaFPQtiWHXLiaaDeecaH+yBcjEmPrWE49WGpm+86rdxdCXC8BkRZtRTHsZ4A9Qr8VFv5AEMs
	7YK5NQXWwB0NtrrMCWjDEizdQ2M
X-Received: by 2002:adf:e00d:0:20b0:4ef:e29:3977 with SMTP id
 ffacd0b85a97d-4effb7b54c3mr7800468f8f.4.1798028199820; Wed, 23 Dec 2026
 04:16:39 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261204043505.2947233-1-samuel.holland@sifive.com> <20261204043505.2947233-6-samuel.holland@sifive.com>
In-Reply-To: <20261204043505.2947233-6-samuel.holland@sifive.com>
From: Anup Patel <anup@brainfault.org>
Date: Wed, 23 Dec 2026 17:46:24 +0530
X-Gm-Features: Aa3M54p2zEFxsQiuTV8DF1KwGX9ZUm_eJiPIbTnvhLR2_Yj1D6UiFD9kOMNfJ2E
Message-ID: <CAAhSdy2xK65khWwrm6QEXm4MZUGsygfqBc8y5oujYujuE6w1iQ@mail.gmail.com>
Subject: Re: [PATCH 5/8] firmware: Explicitly provide the .htif output section
To: Samuel Holland <samuel.holland@sifive.com>
Cc: opensbi@lists.infradead.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_041641_783793_9C56BD05 
X-CRM114-Status: GOOD (  14.41  )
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
aG9sbGFuZEBzaWZpdmUuY29tPiB3cm90ZToKPgo+IEN1cnJlbnRseSB3ZSByZWx5IG9uIHRoZSBs
aW5rZXIgdG8gaW1wbGljaXRseSBhbGxvY2F0ZSBhbiBvdXRwdXQgc2VjdGlvbgo+IGZvciB0aGUg
SFRJRiBjb25kdWl0LiBNYWtlIHRoZSBsYXlvdXQgZXhwbGljaXQsIHNvIHdlIGVuc3VyZSB0aGUg
c2VjdGlvbgo+IGxhbmRzIGluIHRoZSBjb3JyZWN0IFBNUCByZWdpb24uCj4KPiBTaWduZWQtb2Zm
LWJ5OiBTYW11ZWwgSG9sbGFuZCA8c2FtdWVsLmhvbGxhbmRAc2lmaXZlLmNvbT4KCkxHVE0uCgpS
ZXZpZXdlZC1ieTogQW51cCBQYXRlbCA8YW51cEBicmFpbmZhdWx0Lm9yZz4KCkFwcGxpZWQgdGhp
cyBwYXRjaCB0byB0aGUgcmlzY3Yvb3BlbnNiaSByZXBvLgoKVGhhbmtzLApBbnVwCgoKPiAtLS0K
Pgo+ICBmaXJtd2FyZS9md19iYXNlLmxkUyB8IDUgKysrKysKPiAgMSBmaWxlIGNoYW5nZWQsIDUg
aW5zZXJ0aW9ucygrKQo+Cj4gZGlmZiAtLWdpdCBhL2Zpcm13YXJlL2Z3X2Jhc2UubGRTIGIvZmly
bXdhcmUvZndfYmFzZS5sZFMKPiBpbmRleCA0MDYzZmU1ZC4uNGRiZDk0NjYgMTAwNjQ0Cj4gLS0t
IGEvZmlybXdhcmUvZndfYmFzZS5sZFMKPiArKysgYi9maXJtd2FyZS9md19iYXNlLmxkUwo+IEBA
IC04Miw2ICs4MiwxMSBAQAo+ICAgICAgICAgICAgICAgICBQUk9WSURFKF9kYXRhX2VuZCA9IC4p
Owo+ICAgICAgICAgfQo+Cj4gKyAgICAgICAuaHRpZiA6Cj4gKyAgICAgICB7Cj4gKyAgICAgICAg
ICAgICAgICooLmh0aWYpCj4gKyAgICAgICB9Cj4gKwo+ICAgICAgICAgLiA9IEFMSUdOKDB4MTAw
MCk7IC8qIEVuc3VyZSBuZXh0IHNlY3Rpb24gaXMgcGFnZSBhbGlnbmVkICovCj4KPiAgICAgICAg
IC5ic3MgOgo+IC0tCj4gMi41Ni4xCj4KPgo+IC0tCj4gb3BlbnNiaSBtYWlsaW5nIGxpc3QKPiBv
cGVuc2JpQGxpc3RzLmluZnJhZGVhZC5vcmcKPiBodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9t
YWlsbWFuL2xpc3RpbmZvL29wZW5zYmkKCi0tIApvcGVuc2JpIG1haWxpbmcgbGlzdApvcGVuc2Jp
QGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9s
aXN0aW5mby9vcGVuc2JpCg==
