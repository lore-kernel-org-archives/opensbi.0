Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDF84606A31A
	for <opensbi@archiver.kernel.org>; Wed, 23 Dec 2026 05:31:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jzqSKqK4;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=n1pNXYf5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=JqFwEPnV7ymzqiVodaSWq9nw+j1oKDIGFX6Gtjj1WDc=; b=jzqSKqK4KcxuM17CQsNJbvME10
	fwhQac3abv/P+o+k+oZEZTD/QbH7+udkqVaeNl4bZXSGGjTCZrrX+9X8MlT3/4tNesf28M7rZXFNy
	+kiQts3usZrEIL2wzfObCRrjrHxp+Mtkxydh7u7SbhPs7ySQm0CdvjPa1SVSulBUrTXJkFzOZL9kV
	psImoyMaULJjfHsZnmNO2/KgC3BiHNT+n9z4ft5bamE0P+coO7bcLCs8a9rs5UbNFHkFqwqSViVbd
	0ktLBrg40Sg/Bs7jKmmCSUYY9Q6gFeiyb1C0r5fPHAwfvppgMBQv+J3mHj9lGXENFro/sCAWEcDEn
	7XN8XWnQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgEwF-0000000CSOq-2EN9;
	Wed, 23 Dec 2026 05:30:59 +0000
Received: from mail-wr1-x431.google.com ([2a00:1450:4864:20::431])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgEwB-0000000CSMV-13sp
	for opensbi@lists.infradead.org;
	Wed, 23 Dec 2026 05:30:57 +0000
Received: by mail-wr1-x431.google.com with SMTP id ffacd0b85a97d-4f13ac1b5e1so672768f8f.2
        for <opensbi@lists.infradead.org>; Tue, 22 Dec 2026 21:30:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798003853; cv=none;
        d=google.com; s=arc-20260327;
        b=W9OYAdrB0oL93FowPG5wR3ZAFKMAfREirMPxhrCvFSk2BkCdikJTgxD6ZmC0U3IasC
         Sq1DbNObP6+2v1D/bYhG6GTDkpiAuy6TCz2yCOtr/YYGaHR+G7qmsBcCJlYmGg9TeMFP
         Bo2GhrQ/exO3vh05tzxf73nZPe9ndoVBy+4MoQIG670qdZogvS8SSnldQOfe9y9Cc22j
         uQuZbE7LE8B+T/3qYhfZuoAchDX/AeK+cNgl6V69To2eJOzD7S42am7fVOurAoYUtrOn
         G586DBzl/WmV9eQY7F2hrrmB+UnifXtvaohkef68FkJtwJEvhN3aRA20BtRfrwVsWttY
         +NVQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=dOiq2ZyVLpoxQLZTWFCaEsCbNhHa7Ab6XoYskTG0AGQ=;
        fh=krv4bImSHSaut2Y0cwJk4hjrkA52rAFbfpbX6qAlwcA=;
        b=ZErXvyHkltZ26A3hZwGgSf5njSL7AQABxnKDRDldxLZxGNkZrjeJEXWEFbwm7mRpTL
         IyvaErhrIL1PFGq+k1v89AN0j0L4uEaC89FDtPBm9EfGGOqYquPqYuJeFChSHNlOPqGW
         /ONnyuVW4x8lS6gqRMhieZRIIACU0U/nMRrIyo5izBgY/fgY6uPsVZHT/911eic2+ZcS
         msTCDDeGf5D7DQ5d8K94fOCDSMYbqnvOQXY/596uzsZUL2H+Vm+3DJUbZLCFah1tJDyp
         jf3yR8Of/ZQ6jDRDEReh+I/hoLW5qMzlLX1TB3ZRddQf1vKTHwy84BWqEJBCP96/3eUg
         3ktw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1798003853; x=1798608653; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dOiq2ZyVLpoxQLZTWFCaEsCbNhHa7Ab6XoYskTG0AGQ=;
        b=n1pNXYf5ETJoer2tnIxfOq+5ZtsYvSDf15BPlwiGkvPtnvNYAZL9GefJl/B1Cz+DFN
         GEptOinHQ8rNga2flxX3g3Pw+p4B43mF03N6gCswIIJ4r7K/Q8CDa9vTXDHC6ZmQTm8f
         yCdfOs9U7G1bgX9EwSjRB8DEAS1gVqPK0sdJUmmcsnxsj5Ra/wFsKBrmgKKSH8YqhUZj
         /XdwmoU6sgrdYJG1Q/DbJAB2GAvSA651nUnClynBmBk0ZpvaC44MGQ1Diy7KhEI0lZ/z
         gKeDy1gl+x6COu4nPF+k6/4+Ofi6x4DuqqIBsPPuMX//GRjuXf50Sd9HwelTl6v3WsuL
         TyZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798003853; x=1798608653;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dOiq2ZyVLpoxQLZTWFCaEsCbNhHa7Ab6XoYskTG0AGQ=;
        b=oIJj4No2upeSaOUe4/DDzd3GkPx/dd2SqLT2KT3feccDSY+TOvGXulOzwCBbaUPQ0u
         JGjQoJslTsP9Ac2hhUheBmE8T9kVHStVVUzqGmcFTvhmm1hXHV1syRYN7CQgnf5f4GGk
         y4HmE6rV0rPskqnNR3UP8qEabj6Bss/gJcb7ISf7VSPQnRLIKELdhEMyopsntBZvwUzt
         Jam2OhuHOB3g640kqeLAa8Q+J8a8Nad6p9++6vzVYD+mH2qx9z9jWSH+3DwjpDl24wuA
         KOdDDYHrFoSE88rt7juv0rKFg085BwX4zqA7gh2lreXWEk65xw+X8gB/Acx2wZDj8CRf
         im1w==
X-Gm-Message-State: AB4q+uFkQ/AnibBZRawhIDq8e7948XpfKXeQXwDRIaU5yvTNToCyjbHN
	xh/WIY2AdJwtPKmyK8eerIiGXDqEKPkoyKHm6uFou//xnucmRgsBStD3+jWWquZpN8JgjDd9Oh6
	BQSxnXn+X6pGwh9ZKT4azSr5d8BfHGdb/p09VZ1MKPA==
X-Gm-Gg: AZFdTZe9fNCw3EzGenIRSRovDhvH1mQXqPj/UYK+ZZ44GTYNv4/yJ9I1ykN7MdYvkta
	iAA9BeGjboBpWm52u5lViZcOxcoXSdJu9S3YWtYoUeEZ2scNsE6gWRGGV5pIr+Pqt8rMJbtf8fl
	VexCWEaUsv4nppLO91wLDny4/T132zZTPyTpSt1x9+tYdmO0hL1II/39LNoKUg4FAY96gkfjfta
	SmFQwCQsCNOwz8sbbo70Lak0GDP4Uir3aNGlG/1untRnc0VL8YWP5PdkgAouaUY/agtcEf56rHN
	N1nYCbG7F+IfQReKeixrHlrMkanyUQIfaWYxLivbWq5zS80KCP5YITNaQgLXnfJ6dRd8qm45ANk
	fSBD9ObRYD4uzr5N70czJNnrHUCo8eripcGWEkknNzRVyFbpydQ+kEUgahGXcFq4MOp4zRr4Gqy
	IDH86VFUwfIlebAj+t2hO7vVW/39CNu3iZ22zIVo8m/kfxno4E/GFY/nrm9H/2x7WB1hWL9xRB0
	m0tNg==
X-Received: by 2002:a05:6000:18a5:b0:4a7:7bec:e16d with SMTP id
 ffacd0b85a97d-4effe7c2f4amr8162523f8f.20.1798003853320; Tue, 22 Dec 2026
 21:30:53 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261101-dev-nickh-msysmsi-dev-upstream-v1-0-117b2e075be0@sifive.com>
 <20261101-dev-nickh-msysmsi-dev-upstream-v1-4-117b2e075be0@sifive.com>
In-Reply-To: <20261101-dev-nickh-msysmsi-dev-upstream-v1-4-117b2e075be0@sifive.com>
From: Anup Patel <anup@brainfault.org>
Date: Wed, 23 Dec 2026 11:00:41 +0530
X-Gm-Features: Aa3M54p-u0E_IGwJhq1ILU5TTzJQZMrPcBPo0Ce4tlrcMCcg1rvKH5eccXFfQHw
Message-ID: <CAAhSdy1wpMZgxAtUXrAmithrZ2cMVrPDz+vQOy8vz=yFrNmKsw@mail.gmail.com>
Subject: Re: [PATCH 4/5] lib: utils/irqchip/imsic: Fail MSI programming on
 compose error
To: Nick Hu <nick.hu@sifive.com>
Cc: opensbi@lists.infradead.org, greentime.hu@sifive.com
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_213056_132006_B64574F7 
X-CRM114-Status: GOOD (  20.19  )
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

T24gTW9uLCBOb3YgMiwgMjAyNiBhdCA5OjE34oCvQU0gTmljayBIdSA8bmljay5odUBzaWZpdmUu
Y29tPiB3cm90ZToKPgo+IElmIGltc2ljX2NvbXBvc2VfbXNpX21zZygpIGZhaWxzLCBpbXNpY19w
cm9ncmFtX21zaSgpIG9ubHkgcHJpbnRzCj4gYW4gZXJyb3IgYW5kIHN0aWxsIHBhc3NlcyB0aGUg
bWVzc2FnZSB0byBzYmlfaXJxY2hpcF93cml0ZV9tc2koKS4KPiBTaW5jZSB0aGUgbWVzc2FnZSBp
cyBub3QgaW5pdGlhbGl6ZWQsIHRoZSBNU0kgY29udHJvbGxlciBtYXkgYmUKPiBwcm9ncmFtbWVk
IHdpdGggdW5pbml0aWFsaXplZCBzdGFjayBkYXRhIGFuZCBlbmQgdXAgd3JpdGluZyBNU0lzCj4g
dG8gYW4gYXJiaXRyYXJ5IGFkZHJlc3MuIEV2ZW4gaWYgdGhlIGNoaWxkIGRyaXZlciBkcm9wcyB0
aGUgbWVzc2FnZSwKPiBzdWNjZXNzIGlzIHN0aWxsIHJlcG9ydGVkLCBzbyBzYmlfaXJxY2hpcF9z
ZXRfYWZmaW5pdHkoKSByZWNvcmRzIGEKPiBoYXJ0X2luZGV4IHRoYXQgZG9lcyBub3QgbWF0Y2gg
dGhlIGhhcmR3YXJlLgo+Cj4gUmV0dXJuIHRoZSBjb21wb3NlIGVycm9yIHNvIHRoYXQgdGhlIGly
cWNoaXAgZnJhbWV3b3JrIGNhbiByb2xsIGJhY2sKPiB0aGUgaGFuZGxlciByZWdpc3RyYXRpb24g
b3Iga2VlcCB0aGUgcHJldmlvdXMgYWZmaW5pdHkuIEFsc28KPiB6ZXJvLWluaXRpYWxpemUgdGhl
IG1lc3NhZ2Ugc28gaXQgaXMgbmV2ZXIgcGFzc2VkIG9uIHVuaW5pdGlhbGl6ZWQuCj4KPiBTaWdu
ZWQtb2ZmLWJ5OiBOaWNrIEh1IDxuaWNrLmh1QHNpZml2ZS5jb20+CgpBcHBsaWVkIHRoaXMgcGF0
Y2ggdG8gdGhlIHJpc2N2L29wZW5zYmkgcmVwby4KClRoYW5rcywKQW51cAoKCj4gLS0tCj4gIGxp
Yi91dGlscy9pcnFjaGlwL2ltc2ljLmMgfCAzICsrLQo+ICAxIGZpbGUgY2hhbmdlZCwgMiBpbnNl
cnRpb25zKCspLCAxIGRlbGV0aW9uKC0pCj4KPiBkaWZmIC0tZ2l0IGEvbGliL3V0aWxzL2lycWNo
aXAvaW1zaWMuYyBiL2xpYi91dGlscy9pcnFjaGlwL2ltc2ljLmMKPiBpbmRleCBmNmRhOWY3ZS4u
NzA4ZTY3NTQgMTAwNjQ0Cj4gLS0tIGEvbGliL3V0aWxzL2lycWNoaXAvaW1zaWMuYwo+ICsrKyBi
L2xpYi91dGlscy9pcnFjaGlwL2ltc2ljLmMKPiBAQCAtNDU0LDcgKzQ1NCw3IEBAIHN0YXRpYyBp
bnQgaW1zaWNfcHJvZ3JhbV9tc2koc3RydWN0IHNiaV9pcnFjaGlwX2RldmljZSAqY2hpcCwKPiAg
ICAgICAgICAgICAgICAgICAgICAgdTMyIGVpaWQsIHUzMiBoYXJ0X2luZGV4KQo+ICB7Cj4gICAg
ICAgICBzdHJ1Y3QgaW1zaWNfZGF0YSAqaW1zaWM7Cj4gLSAgICAgICBzdHJ1Y3Qgc2JpX2lycWNo
aXBfbXNpX21zZyBtc2c7Cj4gKyAgICAgICBzdHJ1Y3Qgc2JpX2lycWNoaXBfbXNpX21zZyBtc2cg
PSB7MH07Cj4gICAgICAgICBpbnQgcmM7Cj4KPiAgICAgICAgIGlmICghY2hpcCkKPiBAQCAtNDcw
LDYgKzQ3MCw3IEBAIHN0YXRpYyBpbnQgaW1zaWNfcHJvZ3JhbV9tc2koc3RydWN0IHNiaV9pcnFj
aGlwX2RldmljZSAqY2hpcCwKPiAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIF9fZnVu
Y19fLAo+ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgKHVuc2lnbmVkIGxvbmcpZWlp
ZCwKPiAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICh1bnNpZ25lZCBsb25nKWhhcnRf
aW5kZXgsIHJjKTsKPiArICAgICAgICAgICAgICAgcmV0dXJuIHJjOwo+ICAgICAgICAgfQo+Cj4g
ICAgICAgICByYyA9IHNiaV9pcnFjaGlwX3dyaXRlX21zaShjaGlwLCBlaWlkLCAmbXNnKTsKPgo+
IC0tCj4gMi40My43Cj4KCi0tIApvcGVuc2JpIG1haWxpbmcgbGlzdApvcGVuc2JpQGxpc3RzLmlu
ZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9v
cGVuc2JpCg==
