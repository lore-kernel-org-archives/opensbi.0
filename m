Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C746B606A684
	for <opensbi@archiver.kernel.org>; Fri, 25 Dec 2026 11:09:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YK7vHHmi;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=bMjBCX3w
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=CMXFBBSfkFoYMfYyjCOQ1VLORleXOVIxpFVdQnK3C54=; b=YK7vHHmic9lUKHr2eqazMNzl8e
	t7luZluydfxgC8gvxJCtI5vxiKeTJDxmK/M7nk7x9BcUpPqts0ZXn+gcYDEoCfY60dG+LqJQKKwBJ
	LpIC+MggvohXWsrjMn3K3xBHA7tYY2ubDSCBGEfo236vPXt1f+C6BRtUu4hdywzZdty5/oSymPMXN
	wEJOGoUOIISXRNa4mgDVALfqflp1ie2ceZRBQDFisJqCHCROUmgo61c90BMqqq5dhNXQOXuyvsp0x
	+mEntxskRvGtJE0d10ujZH17k+bcqBzKLB9LM2tzCiTGtV56jEua2jySFYq47gpq7y4qaqwZ1MNF6
	ciJT5IBw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xh3B8-0000000GH3Q-1Zqk;
	Fri, 25 Dec 2026 11:09:42 +0000
Received: from mail-wr1-x42e.google.com ([2a00:1450:4864:20::42e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xh3B3-0000000GH2g-02IJ
	for opensbi@lists.infradead.org;
	Fri, 25 Dec 2026 11:09:40 +0000
Received: by mail-wr1-x42e.google.com with SMTP id ffacd0b85a97d-4f13ac1b76bso1475511f8f.1
        for <opensbi@lists.infradead.org>; Fri, 25 Dec 2026 03:09:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798196975; cv=none;
        d=google.com; s=arc-20260327;
        b=rKettV5OzN0F4z3KPjbJDhO5U85agorqEYyodcJy2llxhcH2hZGgcKfkl+TfyvVsc/
         lkRZOv0H4UoBwKzW1qOsmgdiAcf6+V4xsfZ9IEunhb8TzwF5U+YU1fNf9TTKkReCZL5z
         7ah3AoIbh4U2FXAAEKD0AmnIiNw026ZQvGUrfrYCDODSr/4/keg2tJH3YxytS11fc83p
         EfMZWYjDhzwvEHpjFNMVuc5WgIgh3PQxDjelyLjWY25cmUbIC02Gpm7+Xl4aRPnpuCxX
         flwQkxuxmwsqofRuFIvyT2rIevqdBE3YYbFmzIaGjn7IwDpfKU8zbTOTSjjC2uJ9yOhX
         QLjQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ekQjxfTD2Z8PRFiUhKqXmizZt9+DHb1dkV8+D3e58OI=;
        fh=v+pJtCwJNi25dvCTaWP6Ht3jLwkygL1HTn59hwIJBb8=;
        b=lFMItX7ZzkdU9GsodyfGc8gLhGml4XuWNJeTsaehTG+UR86jIeEqbbOiRnXzS57fFM
         Hl5AU0okc7pjYqCyTt7Z/v+aBP5lCg9dLts0uZXvx8VBQKaTGf2ncS/XMO6pSJ3JtRQ/
         Vk+PSxVgutvMDq4LN7GYjGPrCLAZERPqMBDVQzkz+15smguLBKtD7PsBFe6E7S4Z+Uqz
         z2Es/F28xHwMssG5URzUn0J3leGbWfA1vv479y6SsBSxJk/492u5oG3Nrv7z3K1bPHaW
         SqPvSwz6LQdA9xKXRIowEuumlDaI2I+MwGsFGKbfF1eGvigw0HGOaDKgraKE5zQ1xPyF
         1b5A==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1798196975; x=1798801775; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ekQjxfTD2Z8PRFiUhKqXmizZt9+DHb1dkV8+D3e58OI=;
        b=bMjBCX3wDGyuupQPDuP1OyBaqk+Qmoo6IGKPgKB6Y0wni/9COFFJLQ5ngAmEV6H7NX
         1srUVvPYnNQ8+elvNmb19aeSsFfTOm66hJ8Dg0FQ9ACqqlvelBCpKFViaQ6GywnjEP6I
         Fxxf+PucAhjDlhqAbDVHtwOX1AKAl4BuQSM5aQRzdHM6HlwpvUWoCHt762WMGmxzFJ9I
         l/3aoWHYglZDzF+qcFqRQQExKa87hGIaTmXQpOnMudlcAPs2WFDh6FQbSha7LIpyRW8O
         QTkXDL5NsVzI/vmyxBvw0o4BfHOIi5AU/mfL7OUwt0kasp5T9+g+7ruiqn7TpoVRG405
         BuxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798196975; x=1798801775;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ekQjxfTD2Z8PRFiUhKqXmizZt9+DHb1dkV8+D3e58OI=;
        b=OZflHtBohX4DcugXcP9ZyauBdqACI5XdPCW1nULgJ3EYXov+t7SWvl1xQxW2Jp6DJx
         n9r5yknHRhiriDHyXOSYPzeoYX9WjSjHVf75RUEQDQnGaqAJNXl5+OwEq32367CKMx2y
         T4LSgc8WWBLE7ahsAQECK14GzFFKe1ehkg3J/JbitWc5TVmJFiM7vaLirg2oZgoji32Q
         3sH57c12rMIFnNRCdleHdSfyOY6NEAsVmSPPEVsQFHf+Uw6R0CdTT9F0clIwlayHkRht
         XSMHfUE0hC950CJmaCUmFA1SQMfmD7n7ZrHbu647CuLwwriNPuQEuEMVhrYGxt4FBqpj
         QSkQ==
X-Gm-Message-State: AB4q+uGqBnZ5/VLK+dtuL/41Q6j8sIEyET0KV5bHxxob7P12zQGdG5/o
	zAATiBp31m9QVlACKhjkpAVf/JlJiwt3nFVFFq3zHKhqeUbjqrzrR6+sgvy53xqinmI99p2IP2h
	wZcYoikuv0dk+ktPq5aZS1jQa/q/J7ONU3g7aV0DOVw==
X-Gm-Gg: AZFdTZcOm3EZFxqM535JIWfeXAHuDzNO8ssjIyOm1HVWFw1SkIrN1nyr76FFxFqCzoc
	kDJu+X0ir/AZYm6AzZXjUWyODPSd4Ong8chHtBdiYD0nCUHuBHSjRdmQY2Q5rmTfC8FAuEw4kbv
	V8hGH1QwFhJkDrWtVkTQ4IYBkeRei6TbHtIIyMK0Y290xIxWZTj4tG0jL8eOFmbY4anng8W3SXg
	efVvEyxrbFt5642oGqeT2AQS5Qx5OQt8isYuT+3/lIH0xPjbjrrgVpLmwSgMR7qt9FZ3120TG7p
	PVahIcgzbKqMvbHD1HnuNGix/X8JYS4/o9NtA+eSPEgkX8nnfpWFJoNfLNDpaLnmCoCpUuMcucb
	hn+Ib8ayli8xcXENgKloeVQb33r4dNtxplkueFZ7mk/v1+J0aKU76b21ifcXMPsyicWfv1kn6kA
	fs5RtX5bUlMCk1rNy1CPp2N6loY7GCFOg6LH5rZfsuYYsBGrWaQBC4ate7P8S0Nk24l/FdGXShm
	WlTqzgP+gbKiSGbZeVovJUBsFI=
X-Received: by 2002:a05:6000:2083:b0:4f1:4658:d8bd with SMTP id
 ffacd0b85a97d-4f14658d9c9mr12470662f8f.11.1798196974907; Fri, 25 Dec 2026
 03:09:34 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261213-dr1v90-non-cacheable-wip-v2-0-76fa0bb1b4b7@zohomail.com> <20261213-dr1v90-non-cacheable-wip-v2-1-76fa0bb1b4b7@zohomail.com>
In-Reply-To: <20261213-dr1v90-non-cacheable-wip-v2-1-76fa0bb1b4b7@zohomail.com>
From: Anup Patel <anup@brainfault.org>
Date: Fri, 25 Dec 2026 16:39:21 +0530
X-Gm-Features: Aa3M54o4441a_60xgb-cVoXi6bq1VkNp_n0qCTqUcR-qwsiIRFM1BMr1LK94bDk
Message-ID: <CAAhSdy23fuPCv6OyYuNr4+RfyS1Jriz5_YyVjyF4RScgmz4u6g@mail.gmail.com>
Subject: Re: [PATCH v2 1/5] lib: utils/ipi: mswi: add Nuclei UX900 compatible
To: Zhuxu Ran <zhuxu_ran@zohomail.com>
Cc: opensbi@lists.infradead.org, Junhui Liu <junhui.liu@pigmoral.tech>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261225_030937_865986_3E859DCF 
X-CRM114-Status: GOOD (  14.13  )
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

T24gU3VuLCBEZWMgMTMsIDIwMjYgYXQgMTI6MDnigK9QTSBaaHV4dSBSYW4gPHpodXh1X3JhbkB6
b2hvbWFpbC5jb20+IHdyb3RlOgo+Cj4gVGhlIHRpbWVyIHVuaXQgaW4gdGhlIE51Y2xlaSBVWDkw
MCBpcyBjb21wbGlhbnQgd2l0aCB0aGUgQUNMSU5UCj4gc3BlY2lmaWNhdGlvbi4gQWRkIHRoZSBj
b21wYXRpYmxlIHN0cmluZyBmb3IgaXRzIE1TV0kgcGFydC4KPgo+IFNpZ25lZC1vZmYtYnk6IFpo
dXh1IFJhbiA8emh1eHVfcmFuQHpvaG9tYWlsLmNvbT4KCkxHVE0uCgpSZXZpZXdlZC1ieTogQW51
cCBQYXRlbCA8YW51cEBicmFpbmZhdWx0Lm9yZz4KClJlZ2FyZHMsCkFudXAKCgo+IC0tLQo+ICBs
aWIvdXRpbHMvaXBpL2ZkdF9pcGlfbXN3aS5jIHwgMSArCj4gIDEgZmlsZSBjaGFuZ2VkLCAxIGlu
c2VydGlvbigrKQo+Cj4gZGlmZiAtLWdpdCBhL2xpYi91dGlscy9pcGkvZmR0X2lwaV9tc3dpLmMg
Yi9saWIvdXRpbHMvaXBpL2ZkdF9pcGlfbXN3aS5jCj4gaW5kZXggNmQ4ZjZiZjMuLmYwY2UwNGFm
IDEwMDY0NAo+IC0tLSBhL2xpYi91dGlscy9pcGkvZmR0X2lwaV9tc3dpLmMKPiArKysgYi9saWIv
dXRpbHMvaXBpL2ZkdF9pcGlfbXN3aS5jCj4gQEAgLTU4LDYgKzU4LDcgQEAgc3RhdGljIGNvbnN0
IHN0cnVjdCBmZHRfbWF0Y2ggaXBpX21zd2lfbWF0Y2hbXSA9IHsKPiAgICAgICAgIHsgLmNvbXBh
dGlibGUgPSAidGhlYWQsYzkwMC1jbGludCIsIC5kYXRhID0gJmNsaW50X29mZnNldCB9LAo+ICAg
ICAgICAgeyAuY29tcGF0aWJsZSA9ICJ0aGVhZCxjOTAwLWFjbGludC1tc3dpIiB9LAo+ICAgICAg
ICAgeyAuY29tcGF0aWJsZSA9ICJtaXBzLHA4NzAwLWFjbGludC1tc3dpIiB9LAo+ICsgICAgICAg
eyAuY29tcGF0aWJsZSA9ICJudWNsZWksdXg5MDAtYWNsaW50LW1zd2kiIH0sCj4gICAgICAgICB7
IC5jb21wYXRpYmxlID0gInJpc2N2LGFjbGludC1tc3dpIiB9LAo+ICAgICAgICAgeyB9LAo+ICB9
Owo+Cj4gLS0KPiAyLjU2LjEKPgo+Cj4gLS0KPiBvcGVuc2JpIG1haWxpbmcgbGlzdAo+IG9wZW5z
YmlAbGlzdHMuaW5mcmFkZWFkLm9yZwo+IGh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxt
YW4vbGlzdGluZm8vb3BlbnNiaQoKLS0gCm9wZW5zYmkgbWFpbGluZyBsaXN0Cm9wZW5zYmlAbGlz
dHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3Rp
bmZvL29wZW5zYmkK
