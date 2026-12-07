Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3747606A31D
	for <opensbi@archiver.kernel.org>; Mon,  7 Dec 2026 09:03:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4gZvsOzE;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=aOfUqBaA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=//6EPCy2k6Od4ZsvjFcMxPpdrHandjEzirDT9Ea0EiU=; b=4gZvsOzExYrzc1ZzwpppIoqGgN
	FNll4kDJNTEfCzVp5pShbUXYR1UME03TQ0NZAlid49cEjciQnc82xms3z/JOhY0/C+GfyxMdm+k0I
	jHp+KjBz85A1my4d0hwHe675d58tRpUws2QOvXtbfRJtHRSijWOnoUXKni96QR2FTvjbAcvb2VJBq
	7vTVKQ63+p9RqHmVWox3DvPzSu4RESdXYl9mtAQ1hXZaniQ3nX8dCNR7MUJvj7kIGR48FLb+ckMbp
	90tlkmQyzD4mGyudnZaSP25TnA+1UmShbyO+ZCrZUr7Z3VLYPBx+z8QcRo3o6VlIgvxXS3bc1qbRf
	IgJruIwQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaUce-000000052Fk-0ENU;
	Mon, 07 Dec 2026 09:03:00 +0000
Received: from mail-oo1-xc2e.google.com ([2607:f8b0:4864:20::c2e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaUca-000000052FL-33QV
	for opensbi@lists.infradead.org;
	Mon, 07 Dec 2026 09:02:58 +0000
Received: by mail-oo1-xc2e.google.com with SMTP id 006d021491bc7-71ac9e15640so2089086eaf.3
        for <opensbi@lists.infradead.org>; Mon, 07 Dec 2026 01:02:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796634175; cv=none;
        d=google.com; s=arc-20260327;
        b=sHnlAORDlExm7Q8ubL3EbNqFciUEFELXFk0PihGwcOIwXlBeLqNV37q4L3IL3Y0cyj
         eBlk4QxAdcCiRsKPbL/KH4iElZtIkNoiU3yRJBNNrZgdq0QiYfrTaaLIx15xZobMi3Jg
         v+IAF7+bzwwPVzUPP8P1U+JoqjzlH+2fUWx3Kx+mTiipAwqhQaySZEIWkYMNE9Hai/8q
         IEQt4OJtpw7YsRD0mvCSKq0V+peqhlZsyOYhI04k6yl64fp4Aw60cbR7A5r0oIPoQ6eA
         UoYQIUxUwPbIjVfjgSI9TFvnW9ONAEvR0LWYe8Szt1wVhv3qJVIlRTBVnQK0+jjSDAsy
         RApw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=EeVTKxhofL63rluhH7Y5SUvFYLdrACXcFPYG6e7am9o=;
        fh=PLr0ieALeaVSx8EUUn/ehWXTDIevFkaxw+4brHuDMug=;
        b=YmvPbrmHnykVaTFq5iASFlyn8LJgKlQQJKEAiHpdjW1q1Nx9QoUsSQcLTldnSL9xuX
         JRMs57vTv9uwz1N9DzYSFOl3qfp/vaUoDqvoNpscPsmwwxYp2M8WZuzTYc3sWXaGUiuK
         8JudG3yjJ3E+CzdhRh+IbrHjQAA4cDdBHmDn8uxvwNCyNPJh33F5CgQRXzl4+fNUEbKz
         bnjrWxhv9KebfHL+0EfOSfSBBcpXzLLNcHH4faCVCC0SsAo7AgM7YiTvExFiEy9M9bJi
         cGz2+MiTv2iuBNMycRSHmx5ocF0F7pPGknpLTOA7Q34XIpkKCAnpzQL5FqmveZlKnbnt
         ytVA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sifive.com; s=google; t=1796634175; x=1797238975; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EeVTKxhofL63rluhH7Y5SUvFYLdrACXcFPYG6e7am9o=;
        b=aOfUqBaA6WF6tOslQ8YJ+zXN2jyviMA0OAMfGoRBsPa047B+jqOHQ77erR2I3j475M
         jNsKT2X3Mk5DQm53ySXwoA7t5gTRCmhlWNs6zR+Q5UDTydBvnlo3nwr0bwI6AN5amF4e
         CqD64rzrvxpM9uqTdvwWVA29BLINvyBNZNBZFU8zesVIRXxjSm9f2F9SaBWqMUftyG3i
         vVvpH3QwIo/PzIHvPatEOkXfrgD9Zgm9I2EhFGdXt0sQn0EV8UrZVrRrHzYDvBBunyPV
         fgU5WfpGOdws9Vd5cEAKV/i0gtk1PEv8r0CQr9G20/OozXMMxOdUxZLo/3ZTBlNC+EBV
         6qJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796634175; x=1797238975;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EeVTKxhofL63rluhH7Y5SUvFYLdrACXcFPYG6e7am9o=;
        b=hv30qldqJeQ6U94r4GdpM3V3/e7hYeDNtgV+aDUc26h4W2g3q24jzTJJd8wz65DMLF
         ApCivYtFDn/MVtKQ2aO65xiSkl4avBLcLPgj337+mekcctoWOMQn/C3r4UYMf71cILmF
         hG9BhdVTe+bJXfyQwVIlKZWyLUwYrK0wJ9XLr4ZBrvxLEw2s5O/oIr2kLqufGtwup1h5
         KkAXGWHkcofidBHqO0BIS3MAxSHOdc2zW2M4ARa33lXQVbQuUNv51Y5hueDwn0v9E96h
         zBztyufIowmUxJwf9W5u6Ot+NLo69GDdYWHHxln8pJfxBhl/CGPOs0VfJ2qMnl1JNBgu
         Wsuw==
X-Gm-Message-State: APuU4Z/T9kBnhqKr+ed12EG2ETXStuTF/gzM+XsPWdfBzSrnececcI4e
	tQTUsdzDpeqe7JJjq9yQ9Rg26z9vTEFQ2iq0WraGPKrUnE8GE/bAgcIZF+6eQG3hCQFYjBbcK52
	/kMPdNIODqeqfZ9umNpcbggZdwi2rNh6XRFaylNwF6J1nkywR50IF01ahjw==
X-Gm-Gg: AZFdTZcSSGD0gfKEvb0Abdzi+DGO7ZDbnnoyBOrt6k5+/FClDCexnsfYdvY49H7g6hl
	RHB7U/1BOTd0PdZqkO71KpAbyvM/TkGQseR1i+xbHpRsBO+md0/2iATCNfssd7+aemXVpDkxlJr
	3whifvuBWYh+HtHkJ5QGJCLIPPLHlgOl1eukVm5mHNo0dVn6O8siEOzgvedrvRD5sQS3ul0eqi6
	iPBgE08usRwz9PTA4QJQojE8dQbhw5pZb3CzAslCqkXhS0d/I5ZbjBJtOXlK8qTGGiHk+QZ6KXz
	RFJ8H8eikbJR1GqPZEfzx1Mznu0fF0ASN7NLZHUoNUivO/UGAvkXY+QO8KoyDOUMzEOA7n8Q9bn
	j7ZYhozNDNR6LWzRaeY9jQfnhXAZfjAmyD+UO5Kr4FxTUliMDJWUI7WbWZU/HdU5p1n3ZKHJ99w
	hcNFpa7ZVKRnL/zyduE+n2GM++o22yWtuHy7Rc/c39vrZZhw==
X-Received: by 2002:a05:6808:23ca:b0:568:1cc2:96ec with SMTP id
 5614622812f47-57f207f5980mr9167851b6e.46.1796634175356; Mon, 07 Dec 2026
 01:02:55 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261101-dev-nickh-msysmsi-dev-upstream-v1-0-117b2e075be0@sifive.com>
In-Reply-To: <20261101-dev-nickh-msysmsi-dev-upstream-v1-0-117b2e075be0@sifive.com>
From: Nick Hu <nick.hu@sifive.com>
Date: Mon, 7 Dec 2026 17:02:44 +0800
X-Gm-Features: Aa3M54oNniSSDn5EZ281MipwJY4Ir05mfxUVC1pXlE-ofiVLQFPvGjIu9jRCFis
Message-ID: <CAKddAkDhcnUFiUpGNmXeDHWpCryXsbHGbLGt8+yK2CQM6+B3-g@mail.gmail.com>
Subject: Re: [PATCH 0/5] Add M-mode System MSI interrupt controller
To: opensbi@lists.infradead.org
Cc: anup@brainfault.org, greentime.hu@sifive.com
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_010256_806527_62C96910 
X-CRM114-Status: GOOD (  16.91  )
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

SGkgQW51cCwKCkdlbnRsZSBwaW5nIG9uIHRoaXMgcGF0Y2hzZXQuIFBsZWFzZSBsZXQgbWUga25v
dyBpZiB5b3UgaGF2ZSBhbnkKZmVlZGJhY2sgd2hlbiB5b3UgZ2V0IGEgY2hhbmNlLgoKVGhhbmtz
IQoKT24gTW9uLCBOb3YgMiwgMjAyNiBhdCAxMTo0N+KAr0FNIE5pY2sgSHUgPG5pY2suaHVAc2lm
aXZlLmNvbT4gd3JvdGU6Cj4KPiBUaGlzIHNlcmllcyBhZGRzIGFuIGlycWNoaXAgZHJpdmVyIGZv
ciB0aGUgUlBNSSBTeXN0ZW0gTVNJIHNlcnZpY2UgZ3JvdXAuCj4gUGxhdGZvcm1zIGNhbiB0aGVu
IHJvdXRlIHN5c3RlbSBNU0lzIGZyb20gdGhlIHBsYXRmb3JtIG1pY3JvY29udHJvbGxlciB0bwo+
IHRoZSBNLW1vZGUgSU1TSUMsIHdoZXJlIHRoZSBnZW5lcmljIHNiaV9pcnFjaGlwIGZyYW1ld29y
ayBoYW5kbGVzIHRoZW0uCj4KPiBPcGVuIFF1ZXN0aW9uIGZvciBEZXZpY2V0cmVlIEJpbmRpbmc6
Cj4gSSBhbSB1bnN1cmUgaWYgcmV1c2luZyB0aGUgcmlzY3YscnBtaS1zeXN0ZW0tbXNpIGNvbXBh
dGlibGUgc3RyaW5nIGZvciB0aGUKPiBNLW1vZGUgU3lzdGVtIE1TSSBpbnRlcnJ1cHQgY29udHJv
bGxlciBpcyB0aGUgcmlnaHQgYXBwcm9hY2guIFRoZSBMaW51eAo+IGJpbmRpbmdbMV0gZXhwbGlj
aXRseSBzdGF0ZXMgaXQgaXMgImludGVuZGVkIGZvciB1c2UgYnkgdGhlIHN1cGVydmlzb3Igc29m
dHdhcmUuIgo+IFdlIGNvdWxkIGVpdGhlciBkZWZpbmUgYSBuZXcgTS1tb2RlLXNwZWNpZmljIGJp
bmRpbmcsIG9yIHJldXNlIHRoZSBleGlzdGluZyBvbmUKPiBhbmQgdXBkYXRlIHRoZSBMaW51eCBi
aW5kaW5nLiBGZWVkYmFjayBvbiB0aGlzIGlzIHdlbGNvbWUuCj4KPiBbMV0gaHR0cHM6Ly93d3cu
a2VybmVsLm9yZy9kb2MvRG9jdW1lbnRhdGlvbi9kZXZpY2V0cmVlL2JpbmRpbmdzL2ludGVycnVw
dC1jb250cm9sbGVyL3Jpc2N2JTJDcnBtaS1zeXN0ZW0tbXNpLnlhbWwKPgo+IFNpZ25lZC1vZmYt
Ynk6IE5pY2sgSHUgPG5pY2suaHVAc2lmaXZlLmNvbT4KPiAtLS0KPiBOaWNrIEh1ICg1KToKPiAg
ICAgICBsaWI6IHV0aWxzL2lycWNoaXA6IEFkZCBSUE1JIHN5c3RlbSBNU0kgaGVscGVyIGxpYnJh
cnkKPiAgICAgICBsaWI6IHV0aWxzL21haWxib3g6IFVubGluayBtYWlsYm94IGNoYW5uZWwgYmVm
b3JlIGZyZWVpbmcgaXQKPiAgICAgICBsaWI6IHV0aWxzL21haWxib3g6IFJlZmVyZW5jZSBjb3Vu
dCBtYWlsYm94IGNoYW5uZWxzCj4gICAgICAgbGliOiB1dGlscy9pcnFjaGlwL2ltc2ljOiBGYWls
IE1TSSBwcm9ncmFtbWluZyBvbiBjb21wb3NlIGVycm9yCj4gICAgICAgbGliOiB1dGlscy9pcnFj
aGlwOiBBZGQgUlBNSSBzeXN0ZW0gTVNJIGRyaXZlcgo+Cj4gIGluY2x1ZGUvc2JpL3NiaV9pcnFj
aGlwLmggICAgICAgICAgICAgICAgICAgfCAgIDEgKwo+ICBpbmNsdWRlL3NiaV91dGlscy9pcnFj
aGlwL3JwbWlfc3lzbXNpLmggICAgIHwgIDI1ICsrCj4gIGluY2x1ZGUvc2JpX3V0aWxzL21haWxi
b3gvbWFpbGJveC5oICAgICAgICAgfCAgIDUgKwo+ICBsaWIvdXRpbHMvaXJxY2hpcC9LY29uZmln
ICAgICAgICAgICAgICAgICAgIHwgIDExICsKPiAgbGliL3V0aWxzL2lycWNoaXAvZmR0X2lycWNo
aXBfcnBtaV9zeXNtc2kuYyB8IDExOSArKysrKysrKysKPiAgbGliL3V0aWxzL2lycWNoaXAvaW1z
aWMuYyAgICAgICAgICAgICAgICAgICB8ICAgMyArLQo+ICBsaWIvdXRpbHMvaXJxY2hpcC9vYmpl
Y3RzLm1rICAgICAgICAgICAgICAgIHwgICA0ICsKPiAgbGliL3V0aWxzL2lycWNoaXAvcnBtaV9z
eXNtc2kuYyAgICAgICAgICAgICB8IDM4MCArKysrKysrKysrKysrKysrKysrKysrKysrKysrCj4g
IGxpYi91dGlscy9tYWlsYm94L21haWxib3guYyAgICAgICAgICAgICAgICAgfCAgMTQgKy0KPiAg
bGliL3V0aWxzL21weHkvS2NvbmZpZyAgICAgICAgICAgICAgICAgICAgICB8ICAgMiArCj4gIGxp
Yi91dGlscy9tcHh5L2ZkdF9tcHh5X3JwbWlfc3lzbXNpLmMgICAgICAgfCAgNjEgKy0tLS0KPiAg
cGxhdGZvcm0vZ2VuZXJpYy9jb25maWdzL2RlZmNvbmZpZyAgICAgICAgICB8ICAgMSArCj4gIDEy
IGZpbGVzIGNoYW5nZWQsIDU2NyBpbnNlcnRpb25zKCspLCA1OSBkZWxldGlvbnMoLSkKPiAtLS0K
PiBiYXNlLWNvbW1pdDogNmFkMjQ2YTE0OTQ4MDdlZTkxZTM2ZmZjZjYwZTRjMzBiYjMwOWQ0NQo+
IGNoYW5nZS1pZDogMjAyNjExMDEtZGV2LW5pY2toLW1zeXNtc2ktZGV2LXVwc3RyZWFtLThkOTky
YTdjN2U1Zgo+Cj4gQmVzdCByZWdhcmRzLAo+IC0tCj4gTmljayBIdSA8bmljay5odUBzaWZpdmUu
Y29tPgo+CgotLSAKb3BlbnNiaSBtYWlsaW5nIGxpc3QKb3BlbnNiaUBsaXN0cy5pbmZyYWRlYWQu
b3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vb3BlbnNiaQo=
