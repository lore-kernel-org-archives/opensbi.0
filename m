Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D102606A327
	for <opensbi@archiver.kernel.org>; Mon, 14 Dec 2026 08:13:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DRYTujO6;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=futEQkIm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=THQzDLuwAlcYUgbL3wwXG7fKIG8qmYiKKdja94mtHHI=; b=DRYTujO6V8uLrA8Lte9Y4hK0gG
	DtBXiI5Gmyuj0C+D5VClb22h2wFgbkdLR/01U23fjJlNCe10bsVMDSuP9fLL3An9pTn12mFQ21yOb
	mFmWQ3WAkB6eFddbcoQI6n4Kwdnd8tEJFbJ62oOX4e9iRYQjgOfTfPxjmyHKGhOZii3mnD253eQOv
	R3A6NqBLjboTr+mfui3cDgHbVevB5A2yKw+w2IRnznfy83T63H61E1J9mexi7Op/bEhx4i37n3Zo9
	45SOlmyymYhb/O/p10zBoDdgJlvgjP+aYPTkIA/mlRVriXR3gqpbOEwD2Fq/Ddv/XB8B4sW8t1osO
	1VivZPVg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd1C0-00000006dm1-3HeR;
	Mon, 14 Dec 2026 08:13:56 +0000
Received: from mail-wm1-x331.google.com ([2a00:1450:4864:20::331])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd1By-00000006dkD-3mdY
	for opensbi@lists.infradead.org;
	Mon, 14 Dec 2026 08:13:56 +0000
Received: by mail-wm1-x331.google.com with SMTP id 5b1f17b1804b1-4bc28257948so28239725e9.3
        for <opensbi@lists.infradead.org>; Mon, 14 Dec 2026 00:13:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797236033; cv=none;
        d=google.com; s=arc-20260327;
        b=DiVvsybGcnVRxRDPqEMiYf3l+THfYfC/2075hdY7CI19aWLLlYtcOv1Bgg0sEx6+JR
         VF9g9ElzoikqHaX+PRXpX+XWDRPtCqAZT7lM6HkyCBQA2uDlRZwtfpGtLxkW5pQ/UDNR
         rlBRWzr1A7evIgR8v6QGSpOmKXvpK1aF3nnJ1oXC53REyBracvv+npvndrG4cYqQ83C3
         uXqS/Z8lrUWnpU9WgKekTHqBel+FBsb4+SxPJFRaF17g6xqPmLXmCNqLj36uZvH/HPDo
         DNvK2zeBERroTIZMvWTytnv2GeH5Upybh49skaY20JdbWvYKSx5G/WRdGotpDYXTbmEJ
         joWA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=oS/wXYXQxBit+E/fLYtXcu3GGu2HH5gVJdatVj89X1E=;
        fh=Z5EucECUh9HWUKV3pFwUnmNaHCuDVsJ62RYQkuXhD3E=;
        b=pj8KxIB9lgpP/9Kkfzjqjy9jYMfDyJ7zNM+TDs9Umnl230C+Pp3Oz7075PLXU0oEj2
         4VW4PW/2sNokYoHC/StT8ZeiX8WVClDGuN2lARqWmjVIgwMN5mVKy4ENdeKX8NadmiM4
         7VpwCIrWnz9ZGxzhqbETNMaMXmndN8AysOpeQ02bj+XQz2MTMcK9TeocgGfI7pN2KQb1
         1pxylQGdkWiG6NLzSpLpXDSF0siuhrUFLzFMDAxvGHTbmKIF4jtnp2zWY784rC8JvFsG
         Yl6hG3vTo6dpnk4V2gjbIUaGda1BbDhGQP4iGQ59vpYgC+e1LD8WLPIb5Ii6BUKcrkmz
         Tknw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1797236033; x=1797840833; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=oS/wXYXQxBit+E/fLYtXcu3GGu2HH5gVJdatVj89X1E=;
        b=futEQkImllic+rNblOxvoI2vi95aDjjW7RPZv966KPydMSV9BOy9+AG1nmIpaAT1Eq
         14xjFZu/bATLNimfMXoE76qFYVoR5DiVu9Xd2f+1soUfBbT/nTqF30fiScj4d6Vl6EX4
         Zm4NHrD9P9HqttRPvCoN1NLcARY6IR0uojnAZ9gPcN7hSJu0S2BKPWp67JcwgEHmNgzy
         bKhdGMyvkM3np4ABZ2IH63L3G7ip7feo4wBhPxRGtTQN/yUndAne5LBQ+s38se6cKj3L
         rRka9YkgDJJDDtjz+joZNKPzV6Eji4U7xzQV8dl4ZXxgGfPCNrRv7vDYhO7Pyx5s8OQu
         LeDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797236033; x=1797840833;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oS/wXYXQxBit+E/fLYtXcu3GGu2HH5gVJdatVj89X1E=;
        b=vS6POpAwk+asCwBA1Np8At8mdeyKL1CootN9IkXE3VTs2E1nzArK50Kfn7ukOYY0AA
         xQArRWJwxyn9Bkzf/5/nYfX8ip0HwUlcs7ezCvDimQH/ud/7ndb67G346jeqsEPn+3hs
         l5OXuOIqQZRMzPw3bvEgln8DOcKDkTpwjp9r/zlaLd8Zmsz6X4jZbbZEtMCE1ATDU7Rk
         N3kkg/VMW6HPXSf8LEGwFiTVBRh3hgflTvqRJjlDX6VsQsN3qxQ8Q1Pe05J6rvoRIQft
         K1ZU0cjVd5X6aZlQQFQpuyfwK98kQaK8RW4ve007p2UFK80ZI0CmtIvfD9fQOwRK6H6K
         Q0xw==
X-Gm-Message-State: APuU4Z8lCfyWcHE6pisAgpPa+BcFS5XlDKkASoDDllk/9w//5xYEGSoS
	pC+Tw8YeVw545YMIkl7T4Oy7ZZM3tlUuVB4dF+4uWSci5GH+AHI9JpsNLh9msh70DdyNRGysB+O
	2ROvUm5q4aV+1K/73S+IAFEb1ZuB0bdnUNg/SGGMapw==
X-Gm-Gg: AZFdTZc96jDahXOq+QGbQyrKNVyUAoHGAUqDaRBA/ofVbRii+Y4WOkYoEdD9QKk2mtt
	saW57XhNUEwnYpOOnnBJFC01fotirwiyQvvmu2Ar9Sh5SBB1Gd6MOcsabmAER6YCQmNeefSyW0j
	5AvfHhUdWWcYqsd6hx8knI8FKoiM6Wt2rsxIQSfdbiyQceq6/Nu7fYNxwwQZ1ubLH9RBo8JHnxJ
	WeYqjxXUbYRSxRcCLeLyh17jWrxxmPy3/YjXe7bSGkLGregdRRLPmJPu7y+vUo7348Nd7EJnQTE
	eljPZd4G21AUwCWndjSe4jRhyJCyEfvTRXGt3GbhA9eWfC/GreJFjEAZBhRc94cI9CguZtDijjL
	wTrKIMiErIAEi3JVthLACf/1bI0iPN4wBUQcOurpalNanqtyqOKE6mNYcow+0w2tlCpu27gnK0g
	1GD8azW3mEKidlJHmlzpsLDZmb13xqhMIA2e7qDnHjN+cgaW+XFTZqqWuR
X-Received: by 2002:a05:600d:82d0:b0:4bc:29f5:f2d3 with SMTP id
 5b1f17b1804b1-4bc34d3da80mr117446085e9.11.1797236032908; Mon, 14 Dec 2026
 00:13:52 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261105013958.32686-1-liutong@iscas.ac.cn>
In-Reply-To: <20261105013958.32686-1-liutong@iscas.ac.cn>
From: Anup Patel <anup@brainfault.org>
Date: Mon, 14 Dec 2026 13:43:37 +0530
X-Gm-Features: Aa3M54r64Sh3AQKHqKyr49NBdpeZvlSEvXfYEoNIyRHdDbcrAZAa8QJ5vMYQL_4
Message-ID: <CAAhSdy16h9HspZ+HVFr3-RVnqHurOrhZqQO+zgu=p6s99XVVRQ@mail.gmail.com>
Subject: Re: [PATCH] lib: sbi: sse: fix shared memory double-fetch in sse_write_attrs
To: liutong <liutong@iscas.ac.cn>
Cc: opensbi@lists.infradead.org, cleger@rivosinc.com, 
	himanshu.chauhan@oss.qualcomm.com
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_001354_955986_88761D0E 
X-CRM114-Status: GOOD (  13.45  )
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
X-Spam-Status: No, score=-10.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVGh1LCBOb3YgNSwgMjAyNiBhdCA3OjEw4oCvQU0gbGl1dG9uZyA8bGl1dG9uZ0Bpc2Nhcy5h
Yy5jbj4gd3JvdGU6Cj4KPiBzc2Vfd3JpdGVfYXR0cnMoKSByZWFkcyB0aGUgYXR0cmlidXRlIHZh
bHVlcyBmcm9tIHRoZSBTLW1vZGUgc2hhcmVkCj4gbWVtb3J5IGluIHR3byBwYXNzZXM6IGZpcnN0
IHRvIHZhbGlkYXRlIHRoZW0sIHRoZW4gdG8gYXBwbHkgdGhlbS4KPiBTLW1vZGUgbWF5IHdyaXRl
IHRoZSBzaGFyZWQgbWVtb3J5IGJldHdlZW4gdGhlIHBhc3Nlcywgc28gYSB2YWx1ZSB0aGF0Cj4g
c3NlX2V2ZW50X3NldF9hdHRyX2NoZWNrKCkgd291bGQgaGF2ZSByZWplY3RlZCBjYW4gc3RpbGwg
YmUgYXBwbGllZC4KPiBGb3IgU0JJX1NTRV9BVFRSX1BSRUZFUlJFRF9IQVJUIHRoaXMgbGVhdmVz
IGUtPmhhcnRpbmRleCBkZXJpdmVkIGZyb20KPiBhIGhhcnQgaWQgdGhhdCBzc2VfZXZlbnRfc2V0
X2hhcnRfaWRfY2hlY2soKSByZWZ1c2VkLCB3aGljaAo+IHNiaV9zc2VfZW5hYmxlKCkgdGhlbiBy
ZXNvbHZlcyB0byBhIE5VTEwgc2NyYXRjaC4KPgo+IENvcHkgdGhlIGF0dHJpYnV0ZXMgaW50byBh
IGxvY2FsIGFycmF5LCB1bm1hcCB0aGUgc2hhcmVkIG1lbW9yeSByaWdodAo+IGF3YXksIGFuZCBy
dW4gYm90aCBwYXNzZXMgYWdhaW5zdCB0aGF0IGNvcHkuCj4KPiBUaGUgY29weSBpcyBhIGZpeGVk
IHNpemUgc3RhY2sgYXJyYXkuIEl0cyBib3VuZCBpcyBjdXJyZW50bHkgZ3VhcmFudGVlZAo+IGJ5
IHNiaV9zc2VfYXR0cl9jaGVjaygpIGluIHRoZSBvbmx5IGNhbGxlci4gQ2hlY2sgYXR0cl9jb3Vu
dCBoZXJlIGFzCj4gd2VsbCwgc28gdGhhdCB0aGUgYm91bmQgb2YgdGhlIGFycmF5IGRvZXMgbm90
IGRlcGVuZCBvbiB2YWxpZGF0aW9uIGRvbmUKPiBpbiBhbm90aGVyIGZ1bmN0aW9uLgo+Cj4gRml4
ZXM6IGM4Y2RmMDFkOGYzYSAoImxpYjogc2JpOiBBZGQgc3VwcG9ydCBmb3IgU3VwZXJ2aXNvciBT
b2Z0d2FyZSBFdmVudHMgZXh0ZW5zaW9uIikKPiBTdWdnZXN0ZWQtYnk6IEhpbWFuc2h1IENoYXVo
YW4gPGhpbWFuc2h1LmNoYXVoYW5Ab3NzLnF1YWxjb21tLmNvbT4KPiBTaWduZWQtb2ZmLWJ5OiBs
aXV0b25nIDxsaXV0b25nQGlzY2FzLmFjLmNuPgoKQXBwbGllZCB0aGlzIHBhdGNoIHRvIHRoZSBy
aXNjdi9vcGVuc2JpIHJlcG8uCgpUaGFua3MsCkFudXAKCi0tIApvcGVuc2JpIG1haWxpbmcgbGlz
dApvcGVuc2JpQGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcv
bWFpbG1hbi9saXN0aW5mby9vcGVuc2JpCg==
