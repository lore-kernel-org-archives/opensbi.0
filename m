Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FCB3606A335
	for <opensbi@archiver.kernel.org>; Mon, 21 Dec 2026 08:35:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=P+qYbuj+;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=IdUssol3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=5NT2vceqKKkp6A4H0MeabCqlJxeyys0S7nvXMazVRTE=; b=P+qYbuj+rYyXG4q6FFvJISprPu
	9E++HQ+P37vJY16x06bf+z7A400bSeF4LZIW1zugLDK0s02WUgsrzicbmhw9gM0T8O/bdKEdrXFZz
	6KbtIn4eBr+OaH7Bh13uChQ/6MYjgUI/DXwLIA69lawT8fzeegyYwZwc880nLWggG57tr34iQCTF1
	3gDKfgc80H0cp/0qeLRiHM1JQnkVg2tN8BbFNF2sptAGay/JrN4Nt3MsUIGXHS4VjI4c1/3ukdk0A
	JVIdFgrqEmPgi95s6dQDQw3surXKDsB2vPlwrk1gSaaZvW+Sn95az3uAPpw3s1+YGxn6btJNoRTrW
	KYF9PM0Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfYrH-00000007Ttt-1LO2;
	Mon, 21 Dec 2026 08:35:03 +0000
Received: from mail-wr1-x42b.google.com ([2a00:1450:4864:20::42b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfYrE-00000007TsS-0tK1
	for opensbi@lists.infradead.org;
	Mon, 21 Dec 2026 08:35:01 +0000
Received: by mail-wr1-x42b.google.com with SMTP id ffacd0b85a97d-4efb90d8790so488257f8f.0
        for <opensbi@lists.infradead.org>; Mon, 21 Dec 2026 00:34:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797842098; cv=none;
        d=google.com; s=arc-20260327;
        b=UvB7AmCqhzpxVEHok8FEBV8RPp7nFMiLKddY0PgHQ3+srqSNEYvTpy/uVA63dDDddR
         Qu88DeCZM1zMn2dPDdXpQwUfFoKqa6SlNC6PIPUFgtMOAuvnqHrkOhNN67pzRkzSUome
         ECt7HJMFjJF3gNuOnpprn0vE/fPf3g4Se/N7aPQkaK7gtUfSkr9NxTzz+DiaVSw13SWc
         +knQru++XVIVIkAR98fPjzO+0maxa0Rmm6pFjSagHFSDldRymFTL39wadFxBtEAV7kC6
         GKuEX+1Uv4PQevN9OVcroobhn+hBQUbKz8DfDV/Fo436zcJ868dGpEXcnzOEd4Jg+KrN
         wjAA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=sB/13oV4VlfVjAyXL77T+xvc3tCTtgAAchLjux8eA9U=;
        fh=KfPxP0TJ8UqzcQNYGF3XA89VfDpAigQ0UzD4uVkqe3o=;
        b=Gd3SCmBa9vxeg+cU7wrpPC6xhxip05V/Ie2dUYtzafQ+x9BXO+xNyif835Ir69alkT
         S+77i2vJ55t7W9a6BAYhnZH5DOcrOiE4R0ISt/da2mhcmKIbgZo9a22dax2eAQrbp8N4
         5Km+MNeefIPGD2fxKvN6T0nUx/0z9QxTsiCxW9MLwyQuiW+OTSHMlgxMd0TLpsZgvFJV
         kYUY/oe5GUGDDeIiyhkSO7uf8tMvwny6VXqMAENBgDIh54dEuvZgkgfUf4uDCw5Zf88m
         /Qz0gm+wUNIHo25lH91DZLOGzQJDNKl1QsEV98QvunmC1/BiJso0D4+6Y7oODwz07DxZ
         4Cjw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1797842098; x=1798446898; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sB/13oV4VlfVjAyXL77T+xvc3tCTtgAAchLjux8eA9U=;
        b=IdUssol323uCyuKGT47LN0eUhep3vYhvBEiLr3oxhQujbD015oG/mICpEhiBtROTtk
         /7lu/ac0sUOlIqY069y1yQrbsWe7zgDQpxJnXqQErMsEUlnNEtQmgt51dWq+0hPmKoDR
         CFErqHqb2aeDZFvOFU+evxaIv3zW4a3wY9VzxZCeFQACAOtpntA2A1tfeNtCGgcLDhrG
         LN83uodEiJKZ5OY30ruWooFIjs4rStul9Id9pJkt/OsqiALriZqs8hUSHYcONoL0gTnZ
         tVG3HiQiQue1EWKb2OMbGuzlQ0r6cfnHOIMqxAv1ScaN/ztzkURkIV9fQnmf07Vzv+SG
         MLGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797842098; x=1798446898;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sB/13oV4VlfVjAyXL77T+xvc3tCTtgAAchLjux8eA9U=;
        b=qeW7F2p4tHyedxnRmJYHHx6Bp5/IlZqZwGTtfeU67dI6epaLssZkirDcyiYV1qKWLM
         b15DueD8kShESBwKHWD2c28/Y7AbvejCcxyT104lCoVwzZxLav9rvRWYdXLmJYplVFuN
         D4BXUnPDdtleM1KDELLQu7e0UkCE6Bh5ahmyg20Pwx5Yo71jrWj49r250PWtp3mKHVF2
         eK8bj183vydb03khK5cLWEe8/UDkMMTsc2qdtacCuUhIG2LwvTSA8Au3kCrZBtHfvFh6
         OfMKoLhHw63pZUE8lgQJNyzwYz15A6zVre1SZFWj3cJymVbIv7DP/icVWdUUOpwoElOY
         OA9Q==
X-Gm-Message-State: AB4q+uGa8mNRYOcwT/Ckx11VMSDXIhqgz6oKHxvgZw/i+BGl7VrqhYl3
	QkVjfyPNDSFHZlPjOvH3+GSrTo4bw0N6drvqT7grIRilHAXTK1DCm8L05Ap7LSFHRNnFim0TuD8
	bSzfGZiODyQbmR4FhsRC5RPAOU420yNJIcM1x0fL9UQ==
X-Gm-Gg: AZFdTZfnlizIWjrfzI16wXqbiCmGxilO1QlQcS8xmstsuLoiHxhjbXIoCPwjqfo0sUK
	n3AkZOtnAHdgO4D3H318IIozd6chDM5uj16R+VIozQltsNv1QqE1NFV107YvOuakhRpoyAwdzH3
	weVQ/mn+ZFm4HvY+EWhJ7DkQFq7WTNMRFlwaPUKt1ZeoH+yg2rciSQtr/MRe/8PSp8IoxtoF11b
	TndOEOGGH2uuqpc6TyepG26us2XXqn6sO9saBxYAw0FAZfe3DT5PgGc3hoz3M3dicyVgwsrWMXS
	Odksv0C+7Gc9+Bxy6tRzpmOYyahF7VCoLWnB5ql3t5A8zFZqq5LzKOY0BaeZ8Et2zNkX3+WppmW
	/lJ3Vhv6skbk7vbfPLXCez6ooiXVMhg4E/4HB+1F4R/Koioqns27tqRPWuhw8UY52znXi5Nq+77
	/OL+wvo0waRSmHFrTFpfoqjQRqdcjr701zAoPbS1QELOkPizvDroI+akWRdN/nRhQZbhghDJh07
	I4BAA==
X-Received: by 2002:adf:e003:0:10b0:4e8:34e2:b2d7 with SMTP id
 ffacd0b85a97d-4eee13223c5mr7736194f8f.20.1797842097752; Mon, 21 Dec 2026
 00:34:57 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261203064920.1318111-1-ascodeasice@gmail.com>
In-Reply-To: <20261203064920.1318111-1-ascodeasice@gmail.com>
From: Anup Patel <anup@brainfault.org>
Date: Mon, 21 Dec 2026 14:04:44 +0530
X-Gm-Features: Aa3M54ou0_Kzc-3QFtwc1XXvj_kFrV9_lP66KfPCT8h0b2aQbB7FtnrONQ1Edp4
Message-ID: <CAAhSdy2bFkPTyQCxF_LV-HLNT=Rds425NdtzTk4=tjzGsbfTcw@mail.gmail.com>
Subject: Re: [PATCH] firmware: fw_base: access mstatush only on harts that
 have it
To: Po-Kai Wang <ascodeasice@gmail.com>
Cc: opensbi@lists.infradead.org, cleger@rivosinc.com
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_003500_302541_03CA5A5C 
X-CRM114-Status: GOOD (  20.71  )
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
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVGh1LCBEZWMgMywgMjAyNiBhdCAxMjoyMOKAr1BNIFBvLUthaSBXYW5nIDxhc2NvZGVhc2lj
ZUBnbWFpbC5jb20+IHdyb3RlOgo+Cj4gQ0xFQVJfTURUIHdyaXRlcyBtc3RhdHVzaCBvbiBSVjMy
LCBidXQgbXN0YXR1c2ggb25seSBleGlzdHMgc2luY2UKPiBwcml2aWxlZ2VkIHNwZWMgdjEuMTIu
IE9uIEFsbHdpbm5lciBWODIxIChBbmRlcyBBMjcsIFJWMzIpIHRoZSB3cml0ZQo+IHJhaXNlcyBh
biBpbGxlZ2FsIGluc3RydWN0aW9uIGV4Y2VwdGlvbiBhbmQgdGhlIGJvb3QgaGFuZ3MgYmVmb3Jl
IHRoZQo+IGNvbnNvbGUgaXMgdXAuCj4KPiBNRFQgcmVzZXRzIHRvIDEgd2l0aCBTbWRibHRycCwg
c28gdGhlIHdyaXRlIGNhbm5vdCBzaW1wbHkgYmUgcmVtb3ZlZC4KPiBJbnN0ZWFkLCBwcm9iZSBt
c3RhdHVzaCBvbmNlIG9uIHRoZSBib290IGhhcnQgYW5kIHNraXAgQ0xFQVJfTURUIG9uIGFsbAo+
IGhhcnRzIHdoZW4gaXQgaXMgbWlzc2luZy4gQSBoYXJ0IHdpdGhvdXQgbXN0YXR1c2ggaGFzIG5l
aXRoZXIgU21kYmx0cnAKPiBub3IgU21ybm1pLCBzbyB0aGUgcHJvYmUgaXMgc2FmZSBmcm9tIHRo
ZSBpc3N1ZSB0aGF0IG1hZGUgY29tbWl0Cj4gMGNmZDZjMGI1ZWMwICgibGliOiBzYmk6IE1vdmUg
WmtyIGVudHJvcHkgaW5pdGlhbGl6YXRpb24gZnJvbSBmd19iYXNlLlMKPiB0byBpbml0X2NvbGRi
b290IikgYXZvaWQgdHJhcC1iYXNlZCBkZXRlY3Rpb24gaGVyZS4KPgo+IE9uIFJWMzIgZWFjaCBD
TEVBUl9NRFQsIGluY2x1ZGluZyB0aGUgb25lIG9uIGV2ZXJ5IE0tbW9kZSB0cmFwLCBjb3N0cyAz
Cj4gbW9yZSBpbnN0cnVjdGlvbnMuIFJWNjQgaXMgdW5jaGFuZ2VkLgo+Cj4gRml4ZXM6IGM0NmE5
MzdmZDkwNyAoImxpYjogc2JpOiBhZGQgU21kYmx0cnAgSVNBIGV4dGVuc2lvbiBzdXBwb3J0IikK
PiBTaWduZWQtb2ZmLWJ5OiBQby1LYWkgV2FuZyA8YXNjb2RlYXNpY2VAZ21haWwuY29tPgo+IC0t
LQoKTEdUTS4KClJldmlld2VkLWJ5OiBBbnVwIFBhdGVsIDxhbnVwQGJyYWluZmF1bHQub3JnPgoK
QXBwbGllZCB0aGlzIHBhdGNoIHRvIHRoZSByaXNjdi9vcGVuc2JpIHJlcG8uCgpUaGFua3MsCkFu
dXAKCgo+IFRlc3RlZCBvbiBRRU1VIHZpcnQgKHJ2MzIgd2l0aCBzbWRibHRycD10cnVlLCBhbmQg
cnY2NCkgYW5kIG9uIGFuCj4gQWxsd2lubmVyIFY4MjEgYm9hcmQuIE9uIHRoZSBib2FyZCwgT3Bl
blNCSSBwcmludHMgbm90aGluZyB3aXRob3V0IHRoZQo+IHBhdGNoLCBhbmQgTGludXggYm9vdHMg
dG8gYSBzaGVsbCB3aXRoIGl0LiBJIGhhdmUgbm8KPiBoYXJkd2FyZSB0aGF0IGltcGxlbWVudHMg
bXN0YXR1c2gsIHNvIHRoYXQgcGF0aCBpcyBvbmx5IHRlc3RlZCBvbiBRRU1VLgo+Cj4gVGhpcyBs
b29rcyBsaWtlIHRoZSBzYW1lIGhhbmcgYXMgR2l0SHViIGlzc3VlICM0MDQ6Cj4gaHR0cHM6Ly9n
aXRodWIuY29tL3Jpc2N2LXNvZnR3YXJlLXNyYy9vcGVuc2JpL2lzc3Vlcy80MDQKPgo+ICBmaXJt
d2FyZS9md19iYXNlLlMgfCAyNSArKysrKysrKysrKysrKysrKysrKysrKysrCj4gIDEgZmlsZSBj
aGFuZ2VkLCAyNSBpbnNlcnRpb25zKCspCj4KPiBkaWZmIC0tZ2l0IGEvZmlybXdhcmUvZndfYmFz
ZS5TIGIvZmlybXdhcmUvZndfYmFzZS5TCj4gaW5kZXggZDJjMDhhNWEuLjQxODc4OTY5IDEwMDY0
NAo+IC0tLSBhL2Zpcm13YXJlL2Z3X2Jhc2UuUwo+ICsrKyBiL2Zpcm13YXJlL2Z3X2Jhc2UuUwo+
IEBAIC00Miw4ICs0MiwxMSBAQAo+Cj4gIC5tYWNybyBDTEVBUl9NRFQgdG1wCj4gICNpZiBfX3Jp
c2N2X3hsZW4gPT0gMzIKPiArICAgICAgIGx3ICAgICAgXHRtcCwgX21zdGF0dXNoX3ByZXNlbnQK
PiArICAgICAgIGJlcXogICAgXHRtcCwgLkxza2lwX21kdF9cQAo+ICAgICAgICAgbGkgICAgICBc
dG1wLCBNU1RBVFVTSF9NRFQKPiAgICAgICAgIGNzcmMgICAgQ1NSX01TVEFUVVNILCBcdG1wCj4g
Ky5Mc2tpcF9tZHRfXEA6Cj4gICNlbHNlCj4gICAgICAgICBsaSAgICAgIFx0bXAsIE1TVEFUVVNf
TURUCj4gICAgICAgICBjc3JjICAgIENTUl9NU1RBVFVTLCBcdG1wCj4gQEAgLTIwMSw2ICsyMDQs
MjQgQEAgX2Jzc196ZXJvOgo+ICAgICAgICAgYWRkICAgICBzNCwgczQsIF9fU0laRU9GX1BPSU5U
RVJfXwo+ICAgICAgICAgYmx0ICAgICBzNCwgczUsIF9ic3NfemVybwo+Cj4gKyNpZiBfX3Jpc2N2
X3hsZW4gPT0gMzIKPiArICAgICAgIC8qCj4gKyAgICAgICAgKiBtc3RhdHVzaCBvbmx5IGV4aXN0
cyBzaW5jZSBwcml2aWxlZ2VkIHNwZWMgdjEuMTIuIFdpdGhvdXQgaXQgdGhlCj4gKyAgICAgICAg
KiBjc3JjIHRyYXBzIHRvIDE6IGFuZCBfbXN0YXR1c2hfcHJlc2VudCBzdGF5cyB6ZXJvLiBTdWNo
IGEgaGFydAo+ICsgICAgICAgICogaGFzIG5vIFNtZGJsdHJwIChNRFQgbGl2ZXMgaW4gbXN0YXR1
c2ggb24gUlYzMiksIHNvIHRoZXJlIGlzIG5vCj4gKyAgICAgICAgKiBNRFQgdG8gY2xlYXIuCj4g
KyAgICAgICAgKi8KPiArICAgICAgIGxsYSAgICAgczQsIDFmCj4gKyAgICAgICBjc3J3ICAgIENT
Ul9NVFZFQywgczQKPiArICAgICAgIGxpICAgICAgdDAsIE1TVEFUVVNIX01EVAo+ICsgICAgICAg
Y3NyYyAgICBDU1JfTVNUQVRVU0gsIHQwCj4gKyAgICAgICBsbGEgICAgIHQwLCBfbXN0YXR1c2hf
cHJlc2VudAo+ICsgICAgICAgbGkgICAgICBzNCwgMQo+ICsgICAgICAgc3cgICAgICBzNCwgKHQw
KQo+ICsgICAgICAgLmFsaWduICAzCj4gKzE6Cj4gKyNlbmRpZgo+ICsKPiAgICAgICAgIC8qIFNl
dHVwIHRlbXBvcmFyeSB0cmFwIGhhbmRsZXIgKi8KPiAgICAgICAgIGxsYSAgICAgczQsIF9zdGFy
dF9oYW5nCj4gICAgICAgICBjc3J3ICAgIENTUl9NVFZFQywgczQKPiBAQCAtNTAxLDYgKzUyMiwx
MCBAQCBfYm9vdF9sb3R0ZXJ5Ogo+ICAgICAgICAgUklTQ1ZfUFRSICAgICAgIDAKPiAgX2Jvb3Rf
c3RhdHVzOgo+ICAgICAgICAgUklTQ1ZfUFRSICAgICAgIDAKPiArI2lmIF9fcmlzY3ZfeGxlbiA9
PSAzMgo+ICtfbXN0YXR1c2hfcHJlc2VudDoKPiArICAgICAgIC53b3JkICAgMAo+ICsjZW5kaWYK
Pgo+ICAgICAgICAgLnNlY3Rpb24gLmVudHJ5LCAiYXgiLCAlcHJvZ2JpdHMKPiAgICAgICAgIC5h
bGlnbiAzCj4KPiBiYXNlLWNvbW1pdDogZDAxMzllZGYzMTY4YmI2M2RmOWIyYTQ5OWU5MDMxYTFh
OGVkZDY1ZQo+IC0tCj4gMi41Ni4xCj4KCi0tIApvcGVuc2JpIG1haWxpbmcgbGlzdApvcGVuc2Jp
QGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9s
aXN0aW5mby9vcGVuc2JpCg==
