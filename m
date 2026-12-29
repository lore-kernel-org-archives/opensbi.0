Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4C17606A31F
	for <opensbi@archiver.kernel.org>; Tue, 29 Dec 2026 03:05:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LFPMTEKi;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=TtNnlDqg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=dZFl7fHnwa+TFGWeojv5GId6Po3dPupyxRwuL5GMZqY=; b=LFPMTEKi/f7UUSeYwcy4OHOgdm
	ER5IqVvVbyOPPPp09eiQ3kiPmHUQPfExGraoOt0oiOiLrM47cIvMAug3XTS62oV54sV1y8eC5xDRs
	MOzczKr/lEVnLqTeYOsyOHwCChhBw9T8YoCAv2y1EGLSsFvE6r/rsffI+1Ibss1znejT7ArXxHr7A
	tFMct2QlcmmrsFvJJkfn6miehly03ZThehrRmVJPUJa9QyndPyB/NoG0eiOm4oHiNvrchElOIAZnr
	nefLO8rtwFCf5sX7Bx4q0fFMBwMapStPPNyCDJBcNQA9r40Sb2AvRepGL+ZEDUPlTErIJu8x+iug8
	YJRf78yQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiNWR-00000003KuJ-1hOb;
	Tue, 29 Dec 2026 03:05:11 +0000
Received: from mail-wr1-x429.google.com ([2a00:1450:4864:20::429])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiNWO-00000003KrE-1jaI
	for opensbi@lists.infradead.org;
	Tue, 29 Dec 2026 03:05:09 +0000
Received: by mail-wr1-x429.google.com with SMTP id ffacd0b85a97d-4f13ac1b76bso2615102f8f.1
        for <opensbi@lists.infradead.org>; Mon, 28 Dec 2026 19:05:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798513506; cv=none;
        d=google.com; s=arc-20260327;
        b=dXxwfRuic5stDGfcJbJ/+IZgLrhyAGD/LqXDhluQHL8V1M0hTMjhtbOSNwnKrNmSRl
         a503phbqg+1mBmIGKOy6p2p23eDKpZJaMAlLsKCGFOFsmroIAWlvKRN0ZsdgHl71saNW
         EOc+ZWlS8r9XWR/HtAuAckNuttFmWfJR2GZ6wzvZz5JuEStyWBKLjBwTx2x3D283TGP3
         u0s0ZfUNOLYCUfY5Aysn0Myd9568cbZmXRnI7pVSDb5aKEZeV3wb1OOLrrG0qjVQpDYU
         LkekF3U+EX3wIIEiqwRcAIz0tm6Gc0X+8tN1bAq3FYujGhOd3AZjDKk+08I6RzXLCsgY
         FDDw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=cojifUZO3PDqzp2b2GlBlugQiRFPMnyMaFY5myU3bBA=;
        fh=0zT0KIhzoSwcNHB1qjkFnm3a0fIlWkoMaRsX5JMO/sA=;
        b=F3mB0vlRmO1Z8P2r1LiI9jEhJfK8xoaD8a8iM8zB+U7uy/7krkmh3l8VxWlIhxDT8m
         SKiLO88wmzKJIS+S9YBeH66t7NUq61mdcmJx0lCZsvstVnKEuETQBWaDmFRqOqaL4eD3
         gE3lAXZ1jM+JOxccKeiS8C0espz0DEfjkGGGOdxZwI+VAhv5Nbexpbt6B6TqViLLGhUf
         6RmbUYImL241kBhPSbj6mG+ateboaY2ru+isBLi3evXR0xU4ikSl8svfQrL6KMwBLpbP
         vTsqz77uc4stJltauCyFClstAB1c2AVGts+5yB5bNagv/Op6z7SURn1Tbt2fNyCbmB8D
         WkTg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1798513506; x=1799118306; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cojifUZO3PDqzp2b2GlBlugQiRFPMnyMaFY5myU3bBA=;
        b=TtNnlDqgpv5KXoXB6FvR95gyZHvj1fJ9lo24ctdQv1+jeSpwS4Fz4mSs2gB55F6/7r
         9XOjZRw/0oux0L5HkXKCLPZpcc/Bfu1Li+rXiyQdT0bsYZIso5RpbyKDADTwJcZUUvvN
         5dKOsFy/nmxcY2HoPfS1PX4riiLtDLql0gcRop6/dGBzKklEeILKog2Gc4M+z/mog+2Q
         vMajwfy8pc7Oddr9d1b08u//AQPJqEzYacd5dRVbHX7eo++mt7tUwaNo9GTkF2jc0YMm
         BSPdOZNpAPZLxrmE+uXOBq4/5d5jN9ups487SjqopU2FIXznZ5i4vzyEXsIyjGzYW+X4
         /+Yg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798513506; x=1799118306;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cojifUZO3PDqzp2b2GlBlugQiRFPMnyMaFY5myU3bBA=;
        b=ZO1F4zQLaJKC1WCV5Z+XkWeTuIND/38ZjXTquzIJ7xsW5GjEtMeKjaPLXtUzk9aej5
         DsXfaVd8lXJnfjwunlcrO99QwHTz/zbKldq8OWcW2wayZLUMVH4jFSAc4SjILc7c/yXv
         0ItuzpSshqVqeWC/sC5DY2AdC/MUZdY0oxbfymgbl4ksett8OTj4RWRNBELhzRHpsbAG
         gtdNLI8E7GBhlyQHGI79K9WsTWfOmxwf5fjztGSWZC0YqBpcCUHH1vI/gFsovei082bZ
         RYwUSqXdh8Txgju+cP5pU0uj5sX9TJPQU1Q+R8IsZ8mbYI/TL5Oo3TU83fZqbZT35AXw
         t8Qw==
X-Gm-Message-State: AB4q+uEtpAWhvSE8uuL/upc6PVWc4Yc9gdKzQTQgHXyt7wpmMYWQ03gH
	5vJzlTImarMqt/mKP4LWuH9YtkPdxbvX0aG+DBCSPNOTlFxWHDcds0XpwFhnrPC9a2dIWYOgOH0
	f0Y/xdYt4O6i5affSU5mxhCm7l6Iy/F0n+j1GiSIf4pUhvVmZnMDu
X-Gm-Gg: AZFdTZcfsRzfFGQbJaeKOoIERAhf9VqGAIoS/5Nt7PsJZb8RK5bNbcowJeBCb1mMreo
	cNFy7fwP7LuhAB0RW/6s9YZXiFBhzy9xMHN1D2h6e4eg8pIE6H6VuTW00LyQoW3dxeUYC3SLNnl
	mckNYKA3+2VoBVwtW3rFeWbQBTG02oEKPcXa1g2B8fBt6kmOm+WviDFqmopdoNMWMrQapgvPimH
	FgNswoGPIF1+vwvnRhWya+iZw9Vq5KqGdqS5UdWWd+uEm+HZQQTsR9//u0GIipt+LQXivw00wuF
	d0lHP9tRU+zd4ulqfFZG0MHtG8x2tEUrXmoSyz6qlTaNESc2cg9AnGDYOOG50kexteV7eHyt4ck
	Oavkct5w+X6HYQrGLdoTNFPCfMltpDayW9g2vaPPIuu6dv2Zv80NmaGeDzNK69fiUuDkMWPXky5
	B4zN/tH7YKJzk5oGt9RBHQy6bT+B7G5c45bIWx5liBwsCopxRqssmj/A9Ovgls+a14MNoG+lJxo
	0RH7w==
X-Received: by 2002:a05:6000:4304:b0:4ef:e672:a1b8 with SMTP id
 ffacd0b85a97d-4effe7bd6f1mr34615176f8f.23.1798513506566; Mon, 28 Dec 2026
 19:05:06 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261228011934.536758-1-samuel.holland@sifive.com>
In-Reply-To: <20261228011934.536758-1-samuel.holland@sifive.com>
From: Anup Patel <anup@brainfault.org>
Date: Tue, 29 Dec 2026 08:34:51 +0530
X-Gm-Features: Aa3M54psov5HYgzK-UsiRMDhw-AiXtsik4wtAh-yatSWv-9j3av22vnExAZbWfk
Message-ID: <CAAhSdy1w-iMQU2+bptaxb5Y7Vnw-kEk3rugM_iFpBbydBs6NVA@mail.gmail.com>
Subject: Re: [PATCH] platform: generic: Move T-HEAD PMU registration to .pmu_init
To: Samuel Holland <samuel.holland@sifive.com>
Cc: opensbi@lists.infradead.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_190508_493691_71DCDE4E 
X-CRM114-Status: GOOD (  22.38  )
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
X-Spam-Status: No, score=-15.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gTW9uLCBEZWMgMjgsIDIwMjYgYXQgNjo0OeKAr0FNIFNhbXVlbCBIb2xsYW5kCjxzYW11ZWwu
aG9sbGFuZEBzaWZpdmUuY29tPiB3cm90ZToKPgo+IFRoZSBULUhFQUQgUE1VIGRldmljZSB3YXMg
YmVpbmcgcmVnaXN0ZXJlZCBpbiAuZXh0ZW5zaW9uc19pbml0IGJlY2F1c2UKPiB0aGF0IHdhcyB0
aGUgY2xvc2VzdCBob29rIGF2YWlsYWJsZSB3aGVuIHRoZSBkcml2ZXIgd2FzIGFkZGVkLiBOb3cg
dGhhdAo+IC5wbXVfaW5pdCBjYW4gYmUgZXh0ZW5kZWQsIGl0IGlzIHRoZSByaWdodCBwbGFjZSB0
byByZWdpc3RlciB0aGUgZGV2aWNlLgo+IFRoaXMgYWxsb3dzIGEgYml0IG1vcmUgY29kZSB0byBi
ZSBzaGFyZWQgYmV0d2VlbiB0aGUgcGxhdGZvcm0gb3ZlcnJpZGVzLgo+Cj4gU2lnbmVkLW9mZi1i
eTogU2FtdWVsIEhvbGxhbmQgPHNhbXVlbC5ob2xsYW5kQHNpZml2ZS5jb20+CgpMR1RNLgoKUmV2
aWV3ZWQtYnk6IEFudXAgUGF0ZWwgPGFudXBAYnJhaW5mYXVsdC5vcmc+CgpBcHBsaWVkIHRoaXMg
cGF0Y2ggdG8gdGhlIHJpc2N2L29wZW5zYmkgcmVwby4KClRoYW5rcywKQW51cAoKCj4gLS0tCj4K
PiAgcGxhdGZvcm0vZ2VuZXJpYy9hbGx3aW5uZXIvc3VuMjBpLWQxLmMgICAgfCAgMyArLS0KPiAg
cGxhdGZvcm0vZ2VuZXJpYy9pbmNsdWRlL3RoZWFkL2M5eHhfcG11LmggfCAgMiArLQo+ICBwbGF0
Zm9ybS9nZW5lcmljL3NvcGhnby9zZzIwNDIuYyAgICAgICAgICB8ICAyICstCj4gIHBsYXRmb3Jt
L2dlbmVyaWMvdGhlYWQvdGhlYWQtZ2VuZXJpYy5jICAgIHwgMTUgKy0tLS0tLS0tLS0tLS0tCj4g
IHBsYXRmb3JtL2dlbmVyaWMvdGhlYWQvdGhlYWRfYzl4eF9wbXUuYyAgIHwgIDUgKysrKy0KPiAg
NSBmaWxlcyBjaGFuZ2VkLCA4IGluc2VydGlvbnMoKyksIDE5IGRlbGV0aW9ucygtKQo+Cj4gZGlm
ZiAtLWdpdCBhL3BsYXRmb3JtL2dlbmVyaWMvYWxsd2lubmVyL3N1bjIwaS1kMS5jIGIvcGxhdGZv
cm0vZ2VuZXJpYy9hbGx3aW5uZXIvc3VuMjBpLWQxLmMKPiBpbmRleCBhZWVjMDc4ZS4uNDYzYTgz
ZTQgMTAwNjQ0Cj4gLS0tIGEvcGxhdGZvcm0vZ2VuZXJpYy9hbGx3aW5uZXIvc3VuMjBpLWQxLmMK
PiArKysgYi9wbGF0Zm9ybS9nZW5lcmljL2FsbHdpbm5lci9zdW4yMGktZDEuYwo+IEBAIC0yMDcs
OCArMjA3LDYgQEAgc3RhdGljIGludCBzdW4yMGlfZDFfZXh0ZW5zaW9uc19pbml0KGJvb2wgY29s
ZF9ib290KQo+ICAgICAgICAgaWYgKHJjKQo+ICAgICAgICAgICAgICAgICByZXR1cm4gcmM7Cj4K
PiAtICAgICAgIHRoZWFkX2M5eHhfcmVnaXN0ZXJfcG11X2RldmljZSgpOwo+IC0KPiAgICAgICAg
IC8qIGF1dG8tZGV0ZWN0aW9uIGRvZXNuJ3Qgd29yayBvbiB0LWhlYWQgYzl4eCBjb3JlcyAqLwo+
ICAgICAgICAgLyogRDEgaGFzIDI5IG1ocG1ldmVudCBjc3JzLCBidXQgb25seSAzLTksMTMtMTcg
aGF2ZSB2YWxpZCB2YWx1ZSAqLwo+ICAgICAgICAgaGZlYXR1cmVzID0gc2JpX2hhcnRfZmVhdHVy
ZXNfcHRyKHNiaV9zY3JhdGNoX3RoaXNoYXJ0X3B0cigpKTsKPiBAQCAtMjIzLDYgKzIyMSw3IEBA
IHN0YXRpYyBpbnQgc3VuMjBpX2QxX3BsYXRmb3JtX2luaXQoY29uc3Qgdm9pZCAqZmR0LCBpbnQg
bm9kZW9mZiwKPiAgewo+ICAgICAgICAgZ2VuZXJpY19wbGF0Zm9ybV9vcHMuZmluYWxfaW5pdCA9
IHN1bjIwaV9kMV9maW5hbF9pbml0Owo+ICAgICAgICAgZ2VuZXJpY19wbGF0Zm9ybV9vcHMuZXh0
ZW5zaW9uc19pbml0ID0gc3VuMjBpX2QxX2V4dGVuc2lvbnNfaW5pdDsKPiArICAgICAgIGdlbmVy
aWNfcGxhdGZvcm1fb3BzLnBtdV9pbml0ID0gdGhlYWRfYzl4eF9wbXVfaW5pdDsKPgo+ICAgICAg
ICAgcmV0dXJuIDA7Cj4gIH0KPiBkaWZmIC0tZ2l0IGEvcGxhdGZvcm0vZ2VuZXJpYy9pbmNsdWRl
L3RoZWFkL2M5eHhfcG11LmggYi9wbGF0Zm9ybS9nZW5lcmljL2luY2x1ZGUvdGhlYWQvYzl4eF9w
bXUuaAo+IGluZGV4IGJiMWQ4MzFhLi4xOTIxYzM4ZSAxMDA2NDQKPiAtLS0gYS9wbGF0Zm9ybS9n
ZW5lcmljL2luY2x1ZGUvdGhlYWQvYzl4eF9wbXUuaAo+ICsrKyBiL3BsYXRmb3JtL2dlbmVyaWMv
aW5jbHVkZS90aGVhZC9jOXh4X3BtdS5oCj4gQEAgLTIsNiArMiw2IEBACj4gICNpZm5kZWYgX19S
SVNDVl9USEVBRF9DOVhYX1BNVV9IX19fXwo+ICAjZGVmaW5lIF9fUklTQ1ZfVEhFQURfQzlYWF9Q
TVVfSF9fX18KPgo+IC12b2lkIHRoZWFkX2M5eHhfcmVnaXN0ZXJfcG11X2RldmljZSh2b2lkKTsK
PiAraW50IHRoZWFkX2M5eHhfcG11X2luaXQodm9pZCk7Cj4KPiAgI2VuZGlmIC8vIF9fUklTQ1Zf
VEhFQURfQzlYWF9QTVVfSF9fX18KPiBkaWZmIC0tZ2l0IGEvcGxhdGZvcm0vZ2VuZXJpYy9zb3Bo
Z28vc2cyMDQyLmMgYi9wbGF0Zm9ybS9nZW5lcmljL3NvcGhnby9zZzIwNDIuYwo+IGluZGV4IDgx
YjI4Mzc2Li41ZmRmN2I1OCAxMDA2NDQKPiAtLS0gYS9wbGF0Zm9ybS9nZW5lcmljL3NvcGhnby9z
ZzIwNDIuYwo+ICsrKyBiL3BsYXRmb3JtL2dlbmVyaWMvc29waGdvL3NnMjA0Mi5jCj4gQEAgLTU5
LDcgKzU5LDYgQEAgc3RhdGljIGludCBzb3BoZ29fc2cyMDQyX2V4dGVuc2lvbnNfaW5pdChib29s
IGNvbGRfYm9vdCkKPiAgICAgICAgICAgICAgICAgICAgICAgICByZXR1cm4gcmM7Cj4gICAgICAg
ICB9Cj4KPiAtICAgICAgIHRoZWFkX2M5eHhfcmVnaXN0ZXJfcG11X2RldmljZSgpOwo+ICAgICAg
ICAgcmV0dXJuIDA7Cj4gIH0KPgo+IEBAIC02Nyw2ICs2Niw3IEBAIHN0YXRpYyBpbnQgc29waGdv
X3NnMjA0Ml9wbGF0Zm9ybV9pbml0KGNvbnN0IHZvaWQgKmZkdCwgaW50IG5vZGVvZmYsIGNvbnN0
IHN0cnVjCj4gIHsKPiAgICAgICAgIGdlbmVyaWNfcGxhdGZvcm1fb3BzLmVhcmx5X2luaXQgPSBz
b3BoZ29fc2cyMDQyX2Vhcmx5X2luaXQ7Cj4gICAgICAgICBnZW5lcmljX3BsYXRmb3JtX29wcy5l
eHRlbnNpb25zX2luaXQgPSBzb3BoZ29fc2cyMDQyX2V4dGVuc2lvbnNfaW5pdDsKPiArICAgICAg
IGdlbmVyaWNfcGxhdGZvcm1fb3BzLnBtdV9pbml0ID0gdGhlYWRfYzl4eF9wbXVfaW5pdDsKPgo+
ICAgICAgICAgcmV0dXJuIDA7Cj4gIH0KPiBkaWZmIC0tZ2l0IGEvcGxhdGZvcm0vZ2VuZXJpYy90
aGVhZC90aGVhZC1nZW5lcmljLmMgYi9wbGF0Zm9ybS9nZW5lcmljL3RoZWFkL3RoZWFkLWdlbmVy
aWMuYwo+IGluZGV4IGM4M2ViNTVjLi41MzkxZmJlZCAxMDA2NDQKPiAtLS0gYS9wbGF0Zm9ybS9n
ZW5lcmljL3RoZWFkL3RoZWFkLWdlbmVyaWMuYwo+ICsrKyBiL3BsYXRmb3JtL2dlbmVyaWMvdGhl
YWQvdGhlYWQtZ2VuZXJpYy5jCj4gQEAgLTI4LDE5ICsyOCw2IEBAIHN0YXRpYyBpbnQgdGhlYWRf
dGxiX2ZsdXNoX2Vhcmx5X2luaXQoYm9vbCBjb2xkX2Jvb3QpCj4gICAgICAgICByZXR1cm4gZ2Vu
ZXJpY19lYXJseV9pbml0KGNvbGRfYm9vdCk7Cj4gIH0KPgo+IC1zdGF0aWMgaW50IHRoZWFkX3Bt
dV9leHRlbnNpb25zX2luaXQoYm9vbCBjb2xkX2Jvb3QpCj4gLXsKPiAtICAgICAgIGludCByYzsK
PiAtCj4gLSAgICAgICByYyA9IGdlbmVyaWNfZXh0ZW5zaW9uc19pbml0KGNvbGRfYm9vdCk7Cj4g
LSAgICAgICBpZiAocmMpCj4gLSAgICAgICAgICAgICAgIHJldHVybiByYzsKPiAtCj4gLSAgICAg
ICB0aGVhZF9jOXh4X3JlZ2lzdGVyX3BtdV9kZXZpY2UoKTsKPiAtCj4gLSAgICAgICByZXR1cm4g
MDsKPiAtfQo+IC0KPiAgc3RhdGljIHZvaWQgdGhlYWRfanRsYl9sb2NhbF9zZmVuY2Vfdm1hKHN0
cnVjdCBzYmlfdGxiX2luZm8gKnRpbmZvKQo+ICB7Cj4gICAgICAgICBzYmlfcG11X2N0cl9pbmNy
X2Z3KFNCSV9QTVVfRldfU0ZFTkNFX1ZNQV9SQ1ZEKTsKPiBAQCAtNjYsNyArNTMsNyBAQCBzdGF0
aWMgaW50IHRoZWFkX2dlbmVyaWNfcGxhdGZvcm1faW5pdChjb25zdCB2b2lkICpmZHQsIGludCBu
b2Rlb2ZmLAo+ICAgICAgICAgaWYgKHF1aXJrcy0+ZXJyYXRhICYgVEhFQURfUVVJUktfRVJSQVRB
X1RMQl9GTFVTSCkKPiAgICAgICAgICAgICAgICAgZ2VuZXJpY19wbGF0Zm9ybV9vcHMuZWFybHlf
aW5pdCA9IHRoZWFkX3RsYl9mbHVzaF9lYXJseV9pbml0Owo+ICAgICAgICAgaWYgKHF1aXJrcy0+
ZXJyYXRhICYgVEhFQURfUVVJUktfRVJSQVRBX1RIRUFEX1BNVSkKPiAtICAgICAgICAgICAgICAg
Z2VuZXJpY19wbGF0Zm9ybV9vcHMuZXh0ZW5zaW9uc19pbml0ID0gdGhlYWRfcG11X2V4dGVuc2lv
bnNfaW5pdDsKPiArICAgICAgICAgICAgICAgZ2VuZXJpY19wbGF0Zm9ybV9vcHMucG11X2luaXQg
PSB0aGVhZF9jOXh4X3BtdV9pbml0Owo+ICAgICAgICAgaWYgKHF1aXJrcy0+ZXJyYXRhICZUSEVB
RF9RVUlSS19FUlJBVEFfSlRMQikgewo+ICAgICAgICAgICAgICAgICBzYmlfbWVtY3B5KCZ0bGJf
bG9jYWxfb3BzLCBzYmlfdGxiX2dldF9sb2NhbF9vcGVyYXRpb25zKCksIHNpemVvZih0bGJfbG9j
YWxfb3BzKSk7Cj4gICAgICAgICAgICAgICAgIHRsYl9sb2NhbF9vcHMubG9jYWxfc2ZlbmNlX3Zt
YSA9IHRoZWFkX2p0bGJfbG9jYWxfc2ZlbmNlX3ZtYTsKPiBkaWZmIC0tZ2l0IGEvcGxhdGZvcm0v
Z2VuZXJpYy90aGVhZC90aGVhZF9jOXh4X3BtdS5jIGIvcGxhdGZvcm0vZ2VuZXJpYy90aGVhZC90
aGVhZF9jOXh4X3BtdS5jCj4gaW5kZXggMGI2MWU5MmEuLmJkZDYxMTIyIDEwMDY0NAo+IC0tLSBh
L3BsYXRmb3JtL2dlbmVyaWMvdGhlYWQvdGhlYWRfYzl4eF9wbXUuYwo+ICsrKyBiL3BsYXRmb3Jt
L2dlbmVyaWMvdGhlYWQvdGhlYWRfYzl4eF9wbXUuYwo+IEBAIC0xMyw2ICsxMyw3IEBACj4gICNp
bmNsdWRlIDxzYmkvc2JpX2JpdG9wcy5oPgo+ICAjaW5jbHVkZSA8c2JpL3NiaV9lY2FsbF9pbnRl
cmZhY2UuaD4KPiAgI2luY2x1ZGUgPHNiaS9zYmlfcG11Lmg+Cj4gKyNpbmNsdWRlIDxwbGF0Zm9y
bV9vdmVycmlkZS5oPgo+Cj4gIHN0YXRpYyB2b2lkIHRoZWFkX2M5eHhfcG11X2N0cl9lbmFibGVf
aXJxKHVpbnQzMl90IGN0cl9pZHgpCj4gIHsKPiBAQCAtNjMsNyArNjQsOSBAQCBzdGF0aWMgY29u
c3Qgc3RydWN0IHNiaV9wbXVfZGV2aWNlIHRoZWFkX2M5eHhfcG11X2RldmljZSA9IHsKPiAgICAg
ICAgIC5od19jb3VudGVyX2lycV9iaXQgPSB0aGVhZF9jOXh4X3BtdV9pcnFfYml0LAo+ICB9Owo+
Cj4gLXZvaWQgdGhlYWRfYzl4eF9yZWdpc3Rlcl9wbXVfZGV2aWNlKHZvaWQpCj4gK2ludCB0aGVh
ZF9jOXh4X3BtdV9pbml0KHZvaWQpCj4gIHsKPiAgICAgICAgIHNiaV9wbXVfc2V0X2RldmljZSgm
dGhlYWRfYzl4eF9wbXVfZGV2aWNlKTsKPiArCj4gKyAgICAgICByZXR1cm4gZ2VuZXJpY19wbXVf
aW5pdCgpOwo+ICB9Cj4gLS0KPiAyLjU2LjEKPgo+IGJhc2UtY29tbWl0OiBhNWI2NTFmYTRhMTAw
YTNjNDUwNDY2OGQ2OWE2NzFkNDQ3YjQxZTgwCj4gYnJhbmNoOiB1cC90aGVhZC1wbXUtaW5pdAo+
Cj4gLS0KPiBvcGVuc2JpIG1haWxpbmcgbGlzdAo+IG9wZW5zYmlAbGlzdHMuaW5mcmFkZWFkLm9y
Zwo+IGh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vb3BlbnNiaQoK
LS0gCm9wZW5zYmkgbWFpbGluZyBsaXN0Cm9wZW5zYmlAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRw
Oi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL29wZW5zYmkK
