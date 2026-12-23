Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B34D606A31A
	for <opensbi@archiver.kernel.org>; Wed, 23 Dec 2026 05:30:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=EeU+A0Vv;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=r+g9ITof
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=iAQmAKrX0Ydv2x3afNuRzZ5qtMOLHW+nMYplQJewVas=; b=EeU+A0Vv02l2Y1exg7uv+HPfsz
	SgssIvGfApJQFg/GiMaln9IcAs3AhJ5yKaO7zGT5t1rg+LghsE9DGfWCpFQ8+OSFAL4TihF4PRNCd
	wDAqZz7Yl5sKUIRIPtMxJro4puL8vdN2xsR+OG8UKHNEW6F919n2b945NkkDopXUkVlQ5hPCa6vV1
	+d5tmHYUOVprs4Sdya8qStibelkzNSSfXdDMGeg/OrMwPP0zRdeudgGeNvpsYFkoi2gUrU7M2LnR4
	z10pVxzBpUUUfGqMeJ7AvoKyoLyKQPWIor5n7pmtlm+RthvtTsz1Hs3E/WwU4aRpnNC9SrfGGGam2
	DhGfdqXg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgEwD-0000000CSND-1U68;
	Wed, 23 Dec 2026 05:30:57 +0000
Received: from mail-wr1-x42c.google.com ([2a00:1450:4864:20::42c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgEw8-0000000CSLq-1c0U
	for opensbi@lists.infradead.org;
	Wed, 23 Dec 2026 05:30:53 +0000
Received: by mail-wr1-x42c.google.com with SMTP id ffacd0b85a97d-4f06b3122d6so969950f8f.1
        for <opensbi@lists.infradead.org>; Tue, 22 Dec 2026 21:30:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798003850; cv=none;
        d=google.com; s=arc-20260327;
        b=rdzEed7WCLLjlPn1huMZ0R1N9qyYvOLgOF0VvkmMZSrVyTbWQIZiUicWZ9gDNj1C1v
         kQFIcfr0XooLUgwHMi0YMau8G2KYPX21hyBEPkWYOigzN4IHOmnkrBjRal0UUfFv5wQ0
         dkDw9SuRozpftdRK3+QCRHEUy5V+VSHV/YVNP3InjJ29BbyhxHwY0oF9OwVoRms20hua
         68mO8j88CaD2yK2HLpUZwscmmCOJG6ZNrv0a1B5V+2WA97g6Hzezf5sg2qPnNQWU7Fl2
         11JZVt49S9YmmlB86G0mAcDKUnxhBHBBTUsJtfLf5g+e5oDeG9g8oT2tgOxLLIdu9gAD
         g+9w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=0DlyvPOqkB+N2p88dqoeWa2UBnEAiaiv5Ye9Z1l4JRs=;
        fh=krv4bImSHSaut2Y0cwJk4hjrkA52rAFbfpbX6qAlwcA=;
        b=nXvNVvr+PQqHio+AEhfjRRs/5wNYwnJX5fB0mfSrwvVRdF87kiMX2gAppgxwonfK+C
         G3qli2r4i/nd0K4rROcN/3vDjrYLcoZ9Lxfp+DPRee2lzsoNWL556hgi4oO7GoBqyAS1
         4K7GJdyZiYdA//ZqDtNfc1xMIZ1aJUtUSnm+NSbvp7pZGu6wtwbPzfqYOedNgrJ4r8Xe
         Pvw/36y6D9IA9VM5cxFb0hJjQ/rPwd+ndzxqnb/9018t6tvEB1GsW/ZkNxeC3GDqN5//
         PbzWiO+K/VVYWs0yuNZtsMr3A+ONP1soOkuRQzzMpepOGb8idT47aq0D83l0VElwpBjD
         uJeg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1798003850; x=1798608650; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0DlyvPOqkB+N2p88dqoeWa2UBnEAiaiv5Ye9Z1l4JRs=;
        b=r+g9ITof0b+iZpXl/sUou+ctpBNArHMi22HPp1ob9StRx1gmHIapriHY8RIRrHsBmM
         a1GeBWf1yZBP9fu9fl2PJnyTwjZrOtnCeSUwXPnu5xw77+jpSCVe5T4PNq2+P928yX4l
         vMviTtv0BKScqctMzRug+6fTWG8zk/tF4OFmdkPTcrgAqeZepGwHg39eJYSs6Pr2K4pp
         17U8KLNM7++AyDMwu1DktN/1Edak32yOgIg5bYcCuSBK80RJYQsntiHfk+URlaAFSK02
         fYKD/9lavmPbu3O/uUfoC/Stdvk1oeiON/5sav43Z3Mrrd7KeeNvyT1F3SCeb6GKf/ws
         io9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798003850; x=1798608650;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0DlyvPOqkB+N2p88dqoeWa2UBnEAiaiv5Ye9Z1l4JRs=;
        b=GtWUeMRBl/J8t4eOVWRFl4dz6VRl6gVQchErRsH1O6L++x5PbeM7yfAQr/sWOxX+9A
         3O8FQK3YF0ZDMKI7DqavYMGWlVLZAMzHaSf1/KuAR1z3NC/kU73rR8kckMg/hQBfdiLz
         tPB84ooxG8edBXGCMQSrvbW16kgxLalrgOlRKU4YZZfwQf6oTXzEVT38Kgtocxh/6UlN
         /gvyrm8vbMBLyKCrWNmTg8sTDWgcvclp1+xYAXWmculk9YrEpxaKMv1WGaqX0kh2drpj
         l/c6dhk0RFceXDBwrQTA3OENuU9XiBWIWe5YKgaHQ8gHgogagud1ACHYL44ooqcsIO4a
         lY8A==
X-Gm-Message-State: AB4q+uFUcnBrYM1/TAmihktueKoDsJT+1KHoRspppBgdl0fyKS9sh0rp
	tMJ8c6R0VvkqUYzEXNx97cCHNr0UO8b0nrrKIVDqXjLIhBtXnHGW6ocW4OWAc6OnJEGRWkuE0xL
	pCo+QbV7PrtpYnNTJkFnEMXMyyd57Z1rc/WFQMxc7vg==
X-Gm-Gg: AZFdTZe9HG4jvDV5KsJa6fn029zcp9iBtqaRV8E7BwTm3YWwoPCvfsSet8A70lbmiVW
	UF+H4/UdvzTQ2iF18OiaoQJAe08eUJ/MS8cZwgVNtYGZxkRJsxm9Btkoj4Tp3LX3HNYbpEBlHMq
	2K+7+ox/1xq6Po0J6wMf5rggfSaI1Dd9Gqct+ajUXcYo1Vc91+G5t8VRnXjHDg8RVEprqf20Nbo
	aAntyzXb8cnqGp/OGXCyLaK/T7NHLlUEM0CBRQRhtrJzEAuK2jYfhcFfXmBHrnKp2iKGyIljk98
	K3+JN68lMjl7qOCHa2NNZI25hoWnzCTw5/yW6VpvulS4z7dal74sjrnZSABWarGIx74N0TZIXif
	RjKSHXBC4/6+PdRMlRDzDPJ04B4mJ3ODBh3w0b8kn2ekZ1enXSZRGo6bF9APexL02/Sn6LKR8wL
	APDjxd/Pdzx7/5eU5ZykHR2tPBiXT3CWz2ovI5Ix6T6vF/ivGH5m4eyQVwkecQZN6/1ddmi9hHr
	8DPOw==
X-Received: by 2002:a05:6000:220e:b0:4ef:f933:e492 with SMTP id
 ffacd0b85a97d-4f00e1d5c7cmr8319543f8f.48.1798003850410; Tue, 22 Dec 2026
 21:30:50 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261101-dev-nickh-msysmsi-dev-upstream-v1-0-117b2e075be0@sifive.com>
 <20261101-dev-nickh-msysmsi-dev-upstream-v1-3-117b2e075be0@sifive.com>
In-Reply-To: <20261101-dev-nickh-msysmsi-dev-upstream-v1-3-117b2e075be0@sifive.com>
From: Anup Patel <anup@brainfault.org>
Date: Wed, 23 Dec 2026 11:00:38 +0530
X-Gm-Features: Aa3M54p59GJNBXo7P9hdEktLfHRxwq0IJsxEkaYUoYGMqlxhOHOg0xANdIBOJiA
Message-ID: <CAAhSdy2Yz8GYzRraX_4goD_fnBwTz+QK8b4h=TnsEuqHh2sARw@mail.gmail.com>
Subject: Re: [PATCH 3/5] lib: utils/mailbox: Reference count mailbox channels
To: Nick Hu <nick.hu@sifive.com>
Cc: opensbi@lists.infradead.org, greentime.hu@sifive.com
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_213052_535825_BD1942E0 
X-CRM114-Status: GOOD (  21.36  )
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
Y29tPiB3cm90ZToKPgo+IG1ib3hfY29udHJvbGxlcl9yZXF1ZXN0X2NoYW4oKSByZXR1cm5zIHRo
ZSBhbHJlYWR5IGFsbG9jYXRlZCBjaGFubmVsCj4gd2hlbiBhbm90aGVyIGNsaWVudCByZXF1ZXN0
cyB0aGUgc2FtZSBjaGFubmVsIGFyZ3VtZW50cywgc28gYSBzaW5nbGUKPiBzdHJ1Y3QgbWJveF9j
aGFuIGNhbiBiZSBzaGFyZWQgYnkgbXVsdGlwbGUgbWFpbGJveCBjbGllbnRzIChmb3IgZXhhbXBs
ZQo+IHRoZSBSUE1JIHN5c3RlbSBNU0kgaXJxY2hpcCBkcml2ZXIgYW5kIHRoZSBNUFhZIFJQTUkg
c3lzdGVtIE1TSSBkcml2ZXIKPiBib3RoIHVzaW5nIHRoZSBTWVNNU0kgc2VydmljZSBncm91cCBj
aGFubmVsKS4KPgo+IEhvd2V2ZXIsIG1ib3hfY29udHJvbGxlcl9mcmVlX2NoYW4oKSB1bmNvbmRp
dGlvbmFsbHkgcmVsZWFzZXMgdGhlCj4gY2hhbm5lbCwgc28gb25lIGNsaWVudCBmcmVlaW5nIHRo
ZSBjaGFubmVsIG9uIGl0cyBlcnJvciBwYXRoIGxlYXZlcwo+IHRoZSBvdGhlciBjbGllbnRzIHdp
dGggYSBkYW5nbGluZyBwb2ludGVyLgo+Cj4gQWRkIGEgcmVmZXJlbmNlIGNvdW50IHRvIHN0cnVj
dCBtYm94X2NoYW4gd2hpY2ggaXMgc2V0IHRvIG9uZSB3aGVuIHRoZQo+IGNoYW5uZWwgaXMgY3Jl
YXRlZCwgaW5jcmVtZW50ZWQgd2hlbmV2ZXIgYW4gZXhpc3RpbmcgY2hhbm5lbCBpcyBoYW5kZWQK
PiBvdXQgYWdhaW4sIGFuZCBkZWNyZW1lbnRlZCBieSBtYm94X2NvbnRyb2xsZXJfZnJlZV9jaGFu
KCkuIFRoZSBjaGFubmVsCj4gaXMgb25seSB1bmxpbmtlZCBhbmQgcmVsZWFzZWQgb25jZSB0aGUg
bGFzdCByZWZlcmVuY2UgaXMgZHJvcHBlZC4KPgo+IFNpZ25lZC1vZmYtYnk6IE5pY2sgSHUgPG5p
Y2suaHVAc2lmaXZlLmNvbT4KCkxHVE0uCgpSZXZpZXdlZC1ieTogQW51cCBQYXRlbCA8YW51cEBi
cmFpbmZhdWx0Lm9yZz4KCkFwcGxpZWQgdGhpcyBwYXRjaCB0byB0aGUgcmlzY3Yvb3BlbnNiaSBy
ZXBvLgoKVGhhbmtzLApBbnVwCgoKPiAtLS0KPiAgaW5jbHVkZS9zYmlfdXRpbHMvbWFpbGJveC9t
YWlsYm94LmggfCAgNSArKysrKwo+ICBsaWIvdXRpbHMvbWFpbGJveC9tYWlsYm94LmMgICAgICAg
ICB8IDEwICsrKysrKysrLS0KPiAgMiBmaWxlcyBjaGFuZ2VkLCAxMyBpbnNlcnRpb25zKCspLCAy
IGRlbGV0aW9ucygtKQo+Cj4gZGlmZiAtLWdpdCBhL2luY2x1ZGUvc2JpX3V0aWxzL21haWxib3gv
bWFpbGJveC5oIGIvaW5jbHVkZS9zYmlfdXRpbHMvbWFpbGJveC9tYWlsYm94LmgKPiBpbmRleCA0
NmZkODc3MC4uMmE5MDZhYTIgMTAwNjQ0Cj4gLS0tIGEvaW5jbHVkZS9zYmlfdXRpbHMvbWFpbGJv
eC9tYWlsYm94LmgKPiArKysgYi9pbmNsdWRlL3NiaV91dGlscy9tYWlsYm94L21haWxib3guaAo+
IEBAIC0yNiw2ICsyNiwxMSBAQCBzdHJ1Y3QgbWJveF9jaGFuIHsKPiAgICAgICAgICAqLwo+ICAj
ZGVmaW5lIE1CT1hfQ0hBTl9NQVhfQVJHUyAgICAgMgo+ICAgICAgICAgdTMyIGNoYW5fYXJnc1tN
Qk9YX0NIQU5fTUFYX0FSR1NdOwo+ICsgICAgICAgLyoqCj4gKyAgICAgICAgKiBOdW1iZXIgb2Yg
dXNlcnMgaG9sZGluZyB0aGlzIGNoYW5uZWwuIE1hbmFnZWQgYnkKPiArICAgICAgICAqIG1ib3hf
Y29udHJvbGxlcl9yZXF1ZXN0X2NoYW4oKSBhbmQgbWJveF9jb250cm9sbGVyX2ZyZWVfY2hhbigp
Lgo+ICsgICAgICAgICovCj4gKyAgICAgICB1MzIgcmVmX2NvdW50Owo+ICB9Owo+Cj4gICNkZWZp
bmUgdG9fbWJveF9jaGFuKF9fbm9kZSkgICBcCj4gZGlmZiAtLWdpdCBhL2xpYi91dGlscy9tYWls
Ym94L21haWxib3guYyBiL2xpYi91dGlscy9tYWlsYm94L21haWxib3guYwo+IGluZGV4IGE2MTdj
YzVkLi5jOGFjMWY2MiAxMDA2NDQKPiAtLS0gYS9saWIvdXRpbHMvbWFpbGJveC9tYWlsYm94LmMK
PiArKysgYi9saWIvdXRpbHMvbWFpbGJveC9tYWlsYm94LmMKPiBAQCAtNzEsOCArNzEsMTAgQEAg
c3RydWN0IG1ib3hfY2hhbiAqbWJveF9jb250cm9sbGVyX3JlcXVlc3RfY2hhbihzdHJ1Y3QgbWJv
eF9jb250cm9sbGVyICptYm94LAo+ICAgICAgICAgc2JpX2xpc3RfZm9yX2VhY2gocG9zLCAmbWJv
eC0+Y2hhbl9saXN0KSB7Cj4gICAgICAgICAgICAgICAgIHJldCA9IHRvX21ib3hfY2hhbihwb3Mp
Owo+ICAgICAgICAgICAgICAgICBpZiAoIXNiaV9tZW1jbXAocmV0LT5jaGFuX2FyZ3MsIGNoYW5f
YXJncywKPiAtICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIHNpemVvZihyZXQtPmNoYW5f
YXJncykpKQo+ICsgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgc2l6ZW9mKHJldC0+Y2hh
bl9hcmdzKSkpIHsKPiArICAgICAgICAgICAgICAgICAgICAgICByZXQtPnJlZl9jb3VudCsrOwo+
ICAgICAgICAgICAgICAgICAgICAgICAgIHJldHVybiByZXQ7Cj4gKyAgICAgICAgICAgICAgIH0K
PiAgICAgICAgIH0KPgo+ICAgICAgICAgcmV0ID0gbWJveC0+cmVxdWVzdF9jaGFuKG1ib3gsIGNo
YW5fYXJncyk7Cj4gQEAgLTgxLDEzICs4MywxNyBAQCBzdHJ1Y3QgbWJveF9jaGFuICptYm94X2Nv
bnRyb2xsZXJfcmVxdWVzdF9jaGFuKHN0cnVjdCBtYm94X2NvbnRyb2xsZXIgKm1ib3gsCj4KPiAg
ICAgICAgIHJldC0+bWJveCA9IG1ib3g7Cj4gICAgICAgICBzYmlfbWVtY3B5KHJldC0+Y2hhbl9h
cmdzLCBjaGFuX2FyZ3MsIHNpemVvZihyZXQtPmNoYW5fYXJncykpOwo+ICsgICAgICAgcmV0LT5y
ZWZfY291bnQgPSAxOwo+ICAgICAgICAgc2JpX2xpc3RfYWRkKCZyZXQtPm5vZGUsICZtYm94LT5j
aGFuX2xpc3QpOwo+ICAgICAgICAgcmV0dXJuIHJldDsKPiAgfQo+Cj4gIHZvaWQgbWJveF9jb250
cm9sbGVyX2ZyZWVfY2hhbihzdHJ1Y3QgbWJveF9jaGFuICpjaGFuKQo+ICB7Cj4gLSAgICAgICBp
ZiAoIWNoYW4gfHwgIWNoYW4tPm1ib3gpCj4gKyAgICAgICBpZiAoIWNoYW4gfHwgIWNoYW4tPm1i
b3ggfHwgIWNoYW4tPnJlZl9jb3VudCkKPiArICAgICAgICAgICAgICAgcmV0dXJuOwo+ICsKPiAr
ICAgICAgIGlmICgtLWNoYW4tPnJlZl9jb3VudCkKPiAgICAgICAgICAgICAgICAgcmV0dXJuOwo+
Cj4gICAgICAgICBzYmlfbGlzdF9kZWwoJmNoYW4tPm5vZGUpOwo+Cj4gLS0KPiAyLjQzLjcKPgoK
LS0gCm9wZW5zYmkgbWFpbGluZyBsaXN0Cm9wZW5zYmlAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRw
Oi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL29wZW5zYmkK
