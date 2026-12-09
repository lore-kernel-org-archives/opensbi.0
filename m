Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0D0F606A330
	for <opensbi@archiver.kernel.org>; Wed,  9 Dec 2026 16:01:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZKTMIeGx;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=WfEA6tHE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=jH3kwfcNiYd1SI0r1gYKhoipQYG1QELAxCThnNjDzIE=; b=ZKTMIeGx4K8087KeosZwD9fzsZ
	awCRVHeSNbEDpwADjf82feTdGSQp3HiJsp/THRWXfjM44teApY3nqUZQXJ6mpHE00JgaG1k5ajyaD
	0OTaH9gmuOFW1S+aayqLI+hpkTrYIPQuqvBKKPPcA7Aof3Hni6zZq6rSRbxh2K8FKN1mbA6mmy420
	OZ1LtJAIGSrYmg4bNO490YJ4kc3iSAQ4jPa/QNhKV3DDeEpUuNjAC9RUwSl29qPvyo+b5JqwSzhS0
	giI7qIQhgUbKNvzl3rxDbYyX6y737snuRmznlarrqiZEkdrD2D7qDV/n8Lv16wQ6yhuo7LOgW4s/O
	IM8tsC0g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbK6j-0000000CZ55-0MvB;
	Wed, 09 Dec 2026 16:01:29 +0000
Received: from mail-lj1-x229.google.com ([2a00:1450:4864:20::229])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbK6g-0000000CZ2p-2guP
	for opensbi@lists.infradead.org;
	Wed, 09 Dec 2026 16:01:27 +0000
Received: by mail-lj1-x229.google.com with SMTP id 38308e7fff4ca-3b03fc6c85aso5785401fa.3
        for <opensbi@lists.infradead.org>; Wed, 09 Dec 2026 08:01:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796832084; cv=none;
        d=google.com; s=arc-20260327;
        b=UC6NQp4DbWHiSMh5Ee+xZLtybkxfK1906G1klBYORtWEWo2LQDktynmaASZ3/S01lc
         giPNbqICkLOk2sJwvI9oCyfSNIr1RJ2lBBRJS5Qs+Q4+DWDUjz1SzI59AbfGjjHKEcwe
         ebOIgXbVPCunRIrBBDzN+2ZJiucd+pFcNXACyd8UOe+Fg4GoANJbX9zwZZ1XoBynns3o
         PONhbBB3sXcgVQtEBqmNQpA1xh4/Y23AK5Qreu/9oJWFw5tPzKeLOvCtRq6idUqjMWtb
         DtuCyt5Pt8p7DcgjgpJhcQZ/C9S07iNWZ55kJGOLdLMdwCgpacIaJU3Gmzk/JCihZPXc
         D3/w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=X4NllATn8GMmilAYTHamUaqjRzsqknXIcgaGRRPB4CA=;
        fh=0zT0KIhzoSwcNHB1qjkFnm3a0fIlWkoMaRsX5JMO/sA=;
        b=gByb2Uh+GvBqm92GpNEGzaj96Cniu+HNK48J/y3Y86MWnk3THcxzzjEmnyUcczPadg
         fsL6WEu481g5x8EQELOf2VhFkmuo/Y4lWBU1b7D91xrAeXYEAAvH9PaHjc5QwLKINnRh
         8vE7vZrfUrpjrqmeoK5vc+wygoQlX7Ie3vqOVCJ9zT7TPmaOE5bCf4lGxz7Jz509pG5z
         SGbghfA/spKwXdcc/S15OUEZjdUZ41hRJBQPCegeDO5GXngLvfmjLfipqrHe/I/bGIT6
         y1RHydhQehQHDVhoiJPVVghk9Kvz/kY2mkA7buHU/T7vn+G4nP1hTSXbWdBo7gtiB+A9
         Jkug==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1796832084; x=1797436884; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=X4NllATn8GMmilAYTHamUaqjRzsqknXIcgaGRRPB4CA=;
        b=WfEA6tHElvOiCerELwcXxktEBVliksvdxA5olOWDyRPcSPWf/HC5N3TcOVslzfxEeG
         H0+KVQKQQzuBOpSnlXXiIolL+2L4XItIVnv3de0Ne1ifSTu8oVIfyCyhzqhfeuNYNE5B
         1pKfvF0FmLqfEmv0zaV3kqDa6kawqfJkL121wCDAKdjGhmybFG+0nIxWYqiRuZU0rhm5
         fXG2phlY+HEBD06xerF4WqLK+D9NiabcyfQsyPlwpZQ4PT7zokEdNrqzZFMLhh8bSM98
         UCH/RMSMWrp2hOOzsvabIq6s6098wlEpkirkyHntXy3/HHEXxn3/kVlzEOneoACdy6mY
         u5xQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796832084; x=1797436884;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=X4NllATn8GMmilAYTHamUaqjRzsqknXIcgaGRRPB4CA=;
        b=Q9V1GgS0rmGmAmxxduuY9emIDgALRdAVDGtEbE9yalw+I7yswDIxWHQUW/F8K9HKh8
         OROlNWPGkip8ON3ut8Wh/CIiLwzn8RcwLGfS0/ZJSczKoRi0FmEd6kWdZGSUTZOKBVG/
         g2vSvb/JUOW9OsXDXqvrc6Tq5TohmMntS8Cd40jZbmlKjbYrVXHCgUtVkN7RaR+ITYMg
         VhD5uK2crpKC1QIsqC9s89bYbv58tfo1Xaf9NsZYxSsxBcOnsTcn+YWhE4unRG+vwniG
         3b7x7FLv3z3X8azZrbqskKV7zDRaP6ayWrg3LzRUQUerJam4TstaumEHIQJAwHroN/5D
         0UHg==
X-Gm-Message-State: AB4q+uG6haW0JICRpM1Lqkmh8F6wNCaddyRs5uKRP4+ANd65J4S6eckE
	G9TiQ78nlcKZGb1YWlVEosxOg5CTJk7VoOsfKN5QEIcjYHlmsQwxQs7VT6OaimV+yE9sGQ2mE+3
	KFQI8OTFjJNTkkTtwF1PXhOg/ZOUsra+U3WWm+swf5Q==
X-Gm-Gg: AZFdTZfhgRlE6d3rITzpFLFIlU0OA/TdqRArHmoXxpiPB9RwjG9UdiV6lguTOxkNl9y
	DKzev9PBpyLDI6SuZyhOLN+eghZP9Vz2zIDlbUHeyuGNbMSe7dC37CcdvaEudcoqBq223K4QuK1
	C531RFyHhEL66UPJGwBjlPbyEjIcRBvgzsdaS1TEy/jSRn74q2uhsqDAQppEYOTvVMMzAds65Op
	Wa8ZDYivRKZkpJ9aaRMxLXKMgfigTu43GLTjRO8e1IyRENwcvfUslFV3f/lSKbrq1jp9tzSSyB5
	dW1Ed+5AX1XwBW9r0WG9L3hDXW3viZ00ObW/oa7+M8l+9Uj2tKmvlMkWEimP3xXjg+u9vuEkzI0
	wue5Uf62GJkax86r51CaNaLUfXRuohWoDtangLOQog/rPtZzUdoI6kFoAINwEZ6WQwPhzDc2GFd
	/wO/6ChoPqsB5HYE+EFmh8mRwKtFLxY/iItCbkzhxRwD+ZbK3ZEzStLcQ=
X-Received: by 2002:a2e:a54f:0:b0:3ac:e304:65 with SMTP id 38308e7fff4ca-3b044810b4emr9363121fa.29.1796832084051;
 Wed, 09 Dec 2026 08:01:24 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261014113100.2192229-1-samuel.holland@sifive.com> <20261014113100.2192229-8-samuel.holland@sifive.com>
In-Reply-To: <20261014113100.2192229-8-samuel.holland@sifive.com>
From: Anup Patel <anup@brainfault.org>
Date: Wed, 9 Dec 2026 21:31:07 +0530
X-Gm-Features: Aa3M54p1pw1Rmu86IR-H4RNnJgyhfkc5O3zEc6tn7LCAdiMtYP7Q3Wcxyvl4Gt4
Message-ID: <CAAhSdy0b+fYV3=tnj7H=c75mc2sZ8uQ6P_msmek7kS7b=UZcQQ@mail.gmail.com>
Subject: Re: [PATCH v3 7/7] lib: utils: Use fdt_cpu_get_timebase_frequency()
To: Samuel Holland <samuel.holland@sifive.com>
Cc: opensbi@lists.infradead.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_080126_734813_7C748739 
X-CRM114-Status: GOOD (  21.47  )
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

T24gV2VkLCBPY3QgMTQsIDIwMjYgYXQgNTowMeKAr1BNIFNhbXVlbCBIb2xsYW5kCjxzYW11ZWwu
aG9sbGFuZEBzaWZpdmUuY29tPiB3cm90ZToKPgo+IFNpbmNlIGZkdF9jcHVfaW5pdCgpIGFscmVh
ZHkgZXh0cmFjdGVkIC9jcHVzL3RpbWViYXNlLWZyZXF1ZW5jeSBmcm9tIHRoZQo+IERULCB1c2Ug
dGhlIGNhY2hlZCB2YWx1ZSBpbnN0ZWFkIG9mIHBhcnNpbmcgdGhlIERUIGFnYWluLgo+Cj4gVGhl
IGxvZ2ljIHNob3VsZCBvdGhlcndpc2UgYmUgZXF1aXZhbGVudC4KPgo+IFNpZ25lZC1vZmYtYnk6
IFNhbXVlbCBIb2xsYW5kIDxzYW11ZWwuaG9sbGFuZEBzaWZpdmUuY29tPgoKTEdUTS4KClJldmll
d2VkLWJ5OiBBbnVwIFBhdGVsIDxhbnVwQGJyYWluZmF1bHQub3JnPgoKUmVnYXJkcywKQW51cAoK
Cj4gLS0tCj4KPiBDaGFuZ2VzIGluIHYzOgo+ICAtIEFsc28gdXBkYXRlIHBsYXRmb3JtL2dlbmVy
aWMvb3Blbmh3Z3JvdXAvYXJpYW5lLmMKPgo+ICBpbmNsdWRlL3NiaV91dGlscy9mZHQvZmR0X2hl
bHBlci5oICAgICAgIHwgIDIgLS0KPiAgbGliL3V0aWxzL2ZkdC9mZHRfaGVscGVyLmMgICAgICAg
ICAgICAgICB8IDIxIC0tLS0tLS0tLS0tLS0tLS0tLS0tLQo+ICBsaWIvdXRpbHMvdGltZXIvZmR0
X3RpbWVyX210aW1lci5jICAgICAgIHwgIDcgKysrKy0tLQo+ICBsaWIvdXRpbHMvdGltZXIvZmR0
X3RpbWVyX3BsbXQuYyAgICAgICAgIHwgIDggKysrKystLS0KPiAgcGxhdGZvcm0vZ2VuZXJpYy9v
cGVuaHdncm91cC9hcmlhbmUuYyAgICB8ICA3ICsrKystLS0KPiAgcGxhdGZvcm0vZ2VuZXJpYy9v
cGVuaHdncm91cC9vcGVucGl0b24uYyB8ICA3ICsrKystLS0KPiAgNiBmaWxlcyBjaGFuZ2VkLCAx
NyBpbnNlcnRpb25zKCspLCAzNSBkZWxldGlvbnMoLSkKPgo+IGRpZmYgLS1naXQgYS9pbmNsdWRl
L3NiaV91dGlscy9mZHQvZmR0X2hlbHBlci5oIGIvaW5jbHVkZS9zYmlfdXRpbHMvZmR0L2ZkdF9o
ZWxwZXIuaAo+IGluZGV4IDI2M2UwN2M3Li5kNjZjNWZlOSAxMDA2NDQKPiAtLS0gYS9pbmNsdWRl
L3NiaV91dGlscy9mZHQvZmR0X2hlbHBlci5oCj4gKysrIGIvaW5jbHVkZS9zYmlfdXRpbHMvZmR0
L2ZkdF9oZWxwZXIuaAo+IEBAIC00OSw4ICs0OSw2IEBAIGludCBmZHRfcGFyc2VfaGFydF9pZChj
b25zdCB2b2lkICpmZHQsIGludCBjcHVfb2Zmc2V0LCB1MzIgKmhhcnRpZCk7Cj4KPiAgaW50IGZk
dF9wYXJzZV9jYm9tX2Jsb2NrX3NpemUoY29uc3Qgdm9pZCAqZmR0LCBpbnQgY3B1X29mZnNldCwg
dW5zaWduZWQgbG9uZyAgKmNib21fYmxvY2tfc2l6ZSk7Cj4KPiAtaW50IGZkdF9wYXJzZV90aW1l
YmFzZV9mcmVxdWVuY3koY29uc3Qgdm9pZCAqZmR0LCB1bnNpZ25lZCBsb25nICpmcmVxKTsKPiAt
Cj4gIGludCBmZHRfcGFyc2VfaXNhX2V4dGVuc2lvbnNfYWxsX2hhcnRzKGNvbnN0IHZvaWQgKmZk
dCk7Cj4KPiAgaW50IGZkdF9wYXJzZV9nYWlzbGVyX3VhcnRfbm9kZShjb25zdCB2b2lkICpmZHQs
IGludCBub2Rlb2Zmc2V0LAo+IGRpZmYgLS1naXQgYS9saWIvdXRpbHMvZmR0L2ZkdF9oZWxwZXIu
YyBiL2xpYi91dGlscy9mZHQvZmR0X2hlbHBlci5jCj4gaW5kZXggOWRjMWM4NjMuLjU0NWI4ODA0
IDEwMDY0NAo+IC0tLSBhL2xpYi91dGlscy9mZHQvZmR0X2hlbHBlci5jCj4gKysrIGIvbGliL3V0
aWxzL2ZkdC9mZHRfaGVscGVyLmMKPiBAQCAtMjk0LDI3ICsyOTQsNiBAQCBpbnQgZmR0X3BhcnNl
X2Nib21fYmxvY2tfc2l6ZShjb25zdCB2b2lkICpmZHQsIGludCBjcHVfb2Zmc2V0LCB1bnNpZ25l
ZCBsb25nICpjYgo+ICAgICAgICAgcmV0dXJuIDA7Cj4gIH0KPgo+IC1pbnQgZmR0X3BhcnNlX3Rp
bWViYXNlX2ZyZXF1ZW5jeShjb25zdCB2b2lkICpmZHQsIHVuc2lnbmVkIGxvbmcgKmZyZXEpCj4g
LXsKPiAtICAgICAgIGNvbnN0IGZkdDMyX3QgKnZhbDsKPiAtICAgICAgIGludCBsZW4sIGNwdXNf
b2Zmc2V0Owo+IC0KPiAtICAgICAgIGlmICghZmR0IHx8ICFmcmVxKQo+IC0gICAgICAgICAgICAg
ICByZXR1cm4gU0JJX0VJTlZBTDsKPiAtCj4gLSAgICAgICBjcHVzX29mZnNldCA9IGZkdF9wYXRo
X29mZnNldChmZHQsICIvY3B1cyIpOwo+IC0gICAgICAgaWYgKGNwdXNfb2Zmc2V0IDwgMCkKPiAt
ICAgICAgICAgICAgICAgcmV0dXJuIGNwdXNfb2Zmc2V0Owo+IC0KPiAtICAgICAgIHZhbCA9IGZk
dF9nZXRwcm9wKGZkdCwgY3B1c19vZmZzZXQsICJ0aW1lYmFzZS1mcmVxdWVuY3kiLCAmbGVuKTsK
PiAtICAgICAgIGlmIChsZW4gPiAwICYmIHZhbCkKPiAtICAgICAgICAgICAgICAgKmZyZXEgPSBm
ZHQzMl90b19jcHUoKnZhbCk7Cj4gLSAgICAgICBlbHNlCj4gLSAgICAgICAgICAgICAgIHJldHVy
biBTQklfRU5PRU5UOwo+IC0KPiAtICAgICAgIHJldHVybiAwOwo+IC19Cj4gLQo+ICAjZGVmaW5l
IFJJU0NWX0lTQV9FWFRfTkFNRV9MRU5fTUFYICAgICAzMgo+Cj4gIHN0YXRpYyBpbnQgZmR0X3Bh
cnNlX2lzYV9vbmVfaGFydChjb25zdCBjaGFyICppc2EsIHVuc2lnbmVkIGxvbmcgKmV4dGVuc2lv
bnMpCj4gZGlmZiAtLWdpdCBhL2xpYi91dGlscy90aW1lci9mZHRfdGltZXJfbXRpbWVyLmMgYi9s
aWIvdXRpbHMvdGltZXIvZmR0X3RpbWVyX210aW1lci5jCj4gaW5kZXggZDU1MjBmYWQuLjk3YjFl
ZDFmIDEwMDY0NAo+IC0tLSBhL2xpYi91dGlscy90aW1lci9mZHRfdGltZXJfbXRpbWVyLmMKPiAr
KysgYi9saWIvdXRpbHMvdGltZXIvZmR0X3RpbWVyX210aW1lci5jCj4gQEAgLTExLDYgKzExLDcg
QEAKPiAgI2luY2x1ZGUgPHNiaS9zYmlfZXJyb3IuaD4KPiAgI2luY2x1ZGUgPHNiaS9zYmlfaGVh
cC5oPgo+ICAjaW5jbHVkZSA8c2JpL3NiaV9saXN0Lmg+Cj4gKyNpbmNsdWRlIDxzYmlfdXRpbHMv
ZmR0L2ZkdF9jcHUuaD4KPiAgI2luY2x1ZGUgPHNiaV91dGlscy9mZHQvZmR0X2hlbHBlci5oPgo+
ICAjaW5jbHVkZSA8c2JpX3V0aWxzL3RpbWVyL2ZkdF90aW1lci5oPgo+ICAjaW5jbHVkZSA8c2Jp
X3V0aWxzL3RpbWVyL2FjbGludF9tdGltZXIuaD4KPiBAQCAtNTYsMTAgKzU3LDEwIEBAIHN0YXRp
YyBpbnQgdGltZXJfbXRpbWVyX2NvbGRfaW5pdChjb25zdCB2b2lkICpmZHQsIGludCBub2Rlb2Zm
LAo+ICAgICAgICAgbXQtPmhhc182NGJpdF9tbWlvID0gdHJ1ZTsKPiAgICAgICAgIG10LT5oYXNf
c2hhcmVkX210aW1lID0gZmFsc2U7Cj4KPiAtICAgICAgIHJjID0gZmR0X3BhcnNlX3RpbWViYXNl
X2ZyZXF1ZW5jeShmZHQsICZtdC0+bXRpbWVfZnJlcSk7Cj4gLSAgICAgICBpZiAocmMpIHsKPiAr
ICAgICAgIG10LT5tdGltZV9mcmVxID0gZmR0X2NwdV9nZXRfdGltZWJhc2VfZnJlcXVlbmN5KCk7
Cj4gKyAgICAgICBpZiAoIW10LT5tdGltZV9mcmVxKSB7Cj4gICAgICAgICAgICAgICAgIHNiaV9m
cmVlKG10bik7Cj4gLSAgICAgICAgICAgICAgIHJldHVybiByYzsKPiArICAgICAgICAgICAgICAg
cmV0dXJuIFNCSV9FTk9FTlQ7Cj4gICAgICAgICB9Cj4KPiAgICAgICAgIGlmIChpc19jbGludCkg
eyAvKiBTaUZpdmUgQ0xJTlQgKi8KPiBkaWZmIC0tZ2l0IGEvbGliL3V0aWxzL3RpbWVyL2ZkdF90
aW1lcl9wbG10LmMgYi9saWIvdXRpbHMvdGltZXIvZmR0X3RpbWVyX3BsbXQuYwo+IGluZGV4IDFl
MTQ2Njg5Li4yM2NhOGYzZCAxMDA2NDQKPiAtLS0gYS9saWIvdXRpbHMvdGltZXIvZmR0X3RpbWVy
X3BsbXQuYwo+ICsrKyBiL2xpYi91dGlscy90aW1lci9mZHRfdGltZXJfcGxtdC5jCj4gQEAgLTcs
NiArNyw4IEBACj4gICAqICAgWXUgQ2hpZW4gUGV0ZXIgTGluIDxwZXRlcmxpbkBhbmRlc3RlY2gu
Y29tPgo+ICAgKi8KPgo+ICsjaW5jbHVkZSA8c2JpL3NiaV9lcnJvci5oPgo+ICsjaW5jbHVkZSA8
c2JpX3V0aWxzL2ZkdC9mZHRfY3B1Lmg+Cj4gICNpbmNsdWRlIDxzYmlfdXRpbHMvZmR0L2ZkdF9o
ZWxwZXIuaD4KPiAgI2luY2x1ZGUgPHNiaV91dGlscy90aW1lci9mZHRfdGltZXIuaD4KPiAgI2lu
Y2x1ZGUgPHNiaV91dGlscy90aW1lci9hbmRlc19wbG10Lmg+Cj4gQEAgLTI3LDkgKzI5LDkgQEAg
c3RhdGljIGludCBmZHRfcGxtdF9jb2xkX3RpbWVyX2luaXQoY29uc3Qgdm9pZCAqZmR0LCBpbnQg
bm9kZW9mZiwKPiAgICAgICAgIHBsbXQudGltZV92YWwgPSAodTY0ICopcGxtdF9iYXNlOwo+ICAg
ICAgICAgcGxtdC50aW1lX2NtcCA9ICh1NjQgKikocGxtdF9iYXNlICsgMHg4KTsKPgo+IC0gICAg
ICAgcmMgPSBmZHRfcGFyc2VfdGltZWJhc2VfZnJlcXVlbmN5KGZkdCwgJnBsbXQudGltZXJfZnJl
cSk7Cj4gLSAgICAgICBpZiAocmMpCj4gLSAgICAgICAgICAgICAgIHJldHVybiByYzsKPiArICAg
ICAgIHBsbXQudGltZXJfZnJlcSA9IGZkdF9jcHVfZ2V0X3RpbWViYXNlX2ZyZXF1ZW5jeSgpOwo+
ICsgICAgICAgaWYgKCFwbG10LnRpbWVyX2ZyZXEpCj4gKyAgICAgICAgICAgICAgIHJldHVybiBT
QklfRU5PRU5UOwo+Cj4gICAgICAgICByYyA9IHBsbXRfY29sZF90aW1lcl9pbml0KCZwbG10KTsK
PiAgICAgICAgIGlmIChyYykKPiBkaWZmIC0tZ2l0IGEvcGxhdGZvcm0vZ2VuZXJpYy9vcGVuaHdn
cm91cC9hcmlhbmUuYyBiL3BsYXRmb3JtL2dlbmVyaWMvb3Blbmh3Z3JvdXAvYXJpYW5lLmMKPiBp
bmRleCBjZTJmNTUxMi4uNmRhNGExNzEgMTAwNjQ0Cj4gLS0tIGEvcGxhdGZvcm0vZ2VuZXJpYy9v
cGVuaHdncm91cC9hcmlhbmUuYwo+ICsrKyBiL3BsYXRmb3JtL2dlbmVyaWMvb3Blbmh3Z3JvdXAv
YXJpYW5lLmMKPiBAQCAtNSw2ICs1LDcgQEAKPiAgICovCj4KPiAgI2luY2x1ZGUgPHBsYXRmb3Jt
X292ZXJyaWRlLmg+Cj4gKyNpbmNsdWRlIDxzYmlfdXRpbHMvZmR0L2ZkdF9jcHUuaD4KPiAgI2lu
Y2x1ZGUgPHNiaV91dGlscy9mZHQvZmR0X2hlbHBlci5oPgo+ICAjaW5jbHVkZSA8c2JpX3V0aWxz
L2ZkdC9mZHRfZml4dXAuaD4KPiAgI2luY2x1ZGUgPHNiaV91dGlscy9pcGkvYWNsaW50X21zd2ku
aD4KPiBAQCAtNjEsOCArNjIsOCBAQCBzdGF0aWMgaW50IGFyaWFuZV9lYXJseV9pbml0KGJvb2wg
Y29sZF9ib290KQo+ICB7Cj4gICAgICAgICBjb25zdCB2b2lkICpmZHQ7Cj4gICAgICAgICBzdHJ1
Y3QgcGxpY19kYXRhIHBsaWNfZGF0YSA9IHBsaWM7Cj4gLSAgICAgICB1bnNpZ25lZCBsb25nIGFj
bGludF9mcmVxOwo+ICAgICAgICAgdWludDY0X3QgY2xpbnRfYWRkcjsKPiArICAgICAgIHUzMiBh
Y2xpbnRfZnJlcTsKPiAgICAgICAgIGludCByYzsKPgo+ICAgICAgICAgaWYgKCFjb2xkX2Jvb3Qp
Cj4gQEAgLTc0LDggKzc1LDggQEAgc3RhdGljIGludCBhcmlhbmVfZWFybHlfaW5pdChib29sIGNv
bGRfYm9vdCkKPgo+ICAgICAgICAgZmR0ID0gZmR0X2dldF9hZGRyZXNzKCk7Cj4KPiAtICAgICAg
IHJjID0gZmR0X3BhcnNlX3RpbWViYXNlX2ZyZXF1ZW5jeShmZHQsICZhY2xpbnRfZnJlcSk7Cj4g
LSAgICAgICBpZiAoIXJjKQo+ICsgICAgICAgYWNsaW50X2ZyZXEgPSBmZHRfY3B1X2dldF90aW1l
YmFzZV9mcmVxdWVuY3koKTsKPiArICAgICAgIGlmIChhY2xpbnRfZnJlcSkKPiAgICAgICAgICAg
ICAgICAgbXRpbWVyLm10aW1lX2ZyZXEgPSBhY2xpbnRfZnJlcTsKPgo+ICAgICAgICAgcmMgPSBm
ZHRfcGFyc2VfY29tcGF0X2FkZHIoZmR0LCAmY2xpbnRfYWRkciwgInJpc2N2LGNsaW50MCIpOwo+
IGRpZmYgLS1naXQgYS9wbGF0Zm9ybS9nZW5lcmljL29wZW5od2dyb3VwL29wZW5waXRvbi5jIGIv
cGxhdGZvcm0vZ2VuZXJpYy9vcGVuaHdncm91cC9vcGVucGl0b24uYwo+IGluZGV4IDFkMDk4ZGE3
Li4yMWJkYjA3NiAxMDA2NDQKPiAtLS0gYS9wbGF0Zm9ybS9nZW5lcmljL29wZW5od2dyb3VwL29w
ZW5waXRvbi5jCj4gKysrIGIvcGxhdGZvcm0vZ2VuZXJpYy9vcGVuaHdncm91cC9vcGVucGl0b24u
Ywo+IEBAIC00LDYgKzQsNyBAQAo+ICAgKi8KPgo+ICAjaW5jbHVkZSA8cGxhdGZvcm1fb3ZlcnJp
ZGUuaD4KPiArI2luY2x1ZGUgPHNiaV91dGlscy9mZHQvZmR0X2NwdS5oPgo+ICAjaW5jbHVkZSA8
c2JpX3V0aWxzL2ZkdC9mZHRfaGVscGVyLmg+Cj4gICNpbmNsdWRlIDxzYmlfdXRpbHMvZmR0L2Zk
dF9maXh1cC5oPgo+ICAjaW5jbHVkZSA8c2JpX3V0aWxzL2lwaS9hY2xpbnRfbXN3aS5oPgo+IEBA
IC02Miw4ICs2Myw4IEBAIHN0YXRpYyBpbnQgb3BlbnBpdG9uX2Vhcmx5X2luaXQoYm9vbCBjb2xk
X2Jvb3QpCj4gIHsKPiAgICAgICAgIGNvbnN0IHZvaWQgKmZkdDsKPiAgICAgICAgIHN0cnVjdCBw
bGljX2RhdGEgcGxpY19kYXRhID0gcGxpYzsKPiAtICAgICAgIHVuc2lnbmVkIGxvbmcgYWNsaW50
X2ZyZXE7Cj4gICAgICAgICB1aW50NjRfdCBjbGludF9hZGRyOwo+ICsgICAgICAgdTMyIGFjbGlu
dF9mcmVxOwo+ICAgICAgICAgaW50IHJjOwo+Cj4gICAgICAgICBpZiAoIWNvbGRfYm9vdCkKPiBA
QCAtNzgsOCArNzksOCBAQCBzdGF0aWMgaW50IG9wZW5waXRvbl9lYXJseV9pbml0KGJvb2wgY29s
ZF9ib290KQo+ICAgICAgICAgaWYgKCFyYykKPiAgICAgICAgICAgICAgICAgcGxpYyA9IHBsaWNf
ZGF0YTsKPgo+IC0gICAgICAgcmMgPSBmZHRfcGFyc2VfdGltZWJhc2VfZnJlcXVlbmN5KGZkdCwg
JmFjbGludF9mcmVxKTsKPiAtICAgICAgIGlmICghcmMpCj4gKyAgICAgICBhY2xpbnRfZnJlcSA9
IGZkdF9jcHVfZ2V0X3RpbWViYXNlX2ZyZXF1ZW5jeSgpOwo+ICsgICAgICAgaWYgKGFjbGludF9m
cmVxKQo+ICAgICAgICAgICAgICAgICBtdGltZXIubXRpbWVfZnJlcSA9IGFjbGludF9mcmVxOwo+
Cj4gICAgICAgICByYyA9IGZkdF9wYXJzZV9jb21wYXRfYWRkcihmZHQsICZjbGludF9hZGRyLCAi
cmlzY3YsY2xpbnQwIik7Cj4gLS0KPiAyLjUyLjAKPgo+Cj4gLS0KPiBvcGVuc2JpIG1haWxpbmcg
bGlzdAo+IG9wZW5zYmlAbGlzdHMuaW5mcmFkZWFkLm9yZwo+IGh0dHA6Ly9saXN0cy5pbmZyYWRl
YWQub3JnL21haWxtYW4vbGlzdGluZm8vb3BlbnNiaQoKLS0gCm9wZW5zYmkgbWFpbGluZyBsaXN0
Cm9wZW5zYmlAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9t
YWlsbWFuL2xpc3RpbmZvL29wZW5zYmkK
