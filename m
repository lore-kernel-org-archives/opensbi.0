Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06F5A606A31F
	for <opensbi@archiver.kernel.org>; Tue, 29 Dec 2026 03:05:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JcnggtNY;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=dAYfR8O/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=hkeXXApZ1w0QTV7RziT75AlfQliqmzWv/Ql5ITUUwWY=; b=JcnggtNYJ5hf0Irhr4pgzEDrhl
	xJEnrBwub0vLO0ushaXTPaQT3asaso1pyZar75kUcJYTpyjT2sDf6MkUtrgqJP5fhrGiUvuxlIozd
	71ZO89mIHt1HAbPXtH/3nMaFbgnK6D+ORFpyGBvW656xaDo0scgQpTGTmb4aIRoPmX+/d7CxADG2A
	9p65NHhKn45QtxjcxnMcVom6q1RGORyNcaDQbXzR/PK4evOWkrZK9MEC13ljzT0RLIihe34ZKo8ug
	Wwx8c5yBIjgkgp7yLCkttGzYK+VAsJjYokkD/VHnQVp+EUSdldVfF2dN7zdnYElLpEZNddXuQdXA2
	D54LY4Uw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiNWE-00000003Kmo-2Zzc;
	Tue, 29 Dec 2026 03:04:58 +0000
Received: from mail-wm1-x335.google.com ([2a00:1450:4864:20::335])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiNWB-00000003KmA-31iB
	for opensbi@lists.infradead.org;
	Tue, 29 Dec 2026 03:04:57 +0000
Received: by mail-wm1-x335.google.com with SMTP id 5b1f17b1804b1-4bdd1aca78bso37678215e9.3
        for <opensbi@lists.infradead.org>; Mon, 28 Dec 2026 19:04:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798513493; cv=none;
        d=google.com; s=arc-20260327;
        b=gUOBnsFD1nTj3p4HuJQoFBa/AaJD8woZ2VTBgRJeApx9H3X7u02pzwIQrJIhyy6bpm
         F6NhepUMY6avD7jaYqlPMQ367PjuljW3Ztw4IkMFiGpR99J7AXxEY2XTaSmntU4MZny2
         n3bMxtDm64A34fqT0ecw7jk7rU1HIud46NF0/93wDRTAuTLH6bQlKUjaPPIIkH5soiLt
         X6ux42iTgWS6Ho/0oDcafr8U3yJXOy6VK8sMOpzY4kfL+zKPmHsqbfRWaDKatfIOVU0q
         AxWprM5IHoilOmu8Ve0nm1mJ3Ulf6u5gqlRj9pXcvtmlC/Dn61Bttdt6leu8aNnR7An4
         6LJQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Vb1QqiCZBL5voRupHptbtYBYqjygbC1xVIF3xRkw3XQ=;
        fh=0zT0KIhzoSwcNHB1qjkFnm3a0fIlWkoMaRsX5JMO/sA=;
        b=Ri92L9I48z++GFSSGR3qbrnkz65WXqnXFl/skPz9gkN9RL3nb/baKKCR56qYhoOM2V
         tQmIj86YaW4EGKSZtERYS5IVcwld6k9O99LlCZu1WRcg2NQ9f7GMzw/I4KxjTgmsVEDj
         XITuyxEIR50C51hWyJguio9TUG/kY43I46WyTG3Xjwc51Ir6UKOjcF1ieL5xtirBD5ds
         EWpx3FwTComQkQjxQGCZuqJ3hJs0sSFokH6nn3EwGQx30yBrmYXdOaevZQasMRMySWM9
         Szq42hmfrnOYd+si0HZjbUNJlnVN1ayeLeRi+ec9SvoYEDtciQbA9xCJKDYNwmHzCAfe
         plOQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1798513493; x=1799118293; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Vb1QqiCZBL5voRupHptbtYBYqjygbC1xVIF3xRkw3XQ=;
        b=dAYfR8O/Dw2jODCeh9YdOrAhQLOXop2stcgRK1lPcH3+gxjwdMOep/q9A2fLgS2V7I
         NZ0r1xll8NamUYzKeEZA76xELmLHcoA//Mdt5MykI7fRu2pB85FWg5TPOsazPE3EJKCe
         0GJHjZyLfg2iHKdKnwVX+SMQHrfP+XA+cG2YEmfSLpFIcGBBW291WvnyUOTENQuX9LON
         7tOeB1wge6zmPhOp2PFlw9gNqVexu9HpN22LEx+2iK1oVtW7JHOgU+oWrA0LRy7aGkqf
         jqfzjfSW8BpbI1XzABN2lxljDOVwZ26W0DxHyLITOl0fYhQkrPUt2bqZwx1OglC3mzRQ
         YetQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798513493; x=1799118293;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Vb1QqiCZBL5voRupHptbtYBYqjygbC1xVIF3xRkw3XQ=;
        b=SNFlOUtMx12CsGwLqCc9l8vKjU7lx9aU7Rncv4wkYq4Qqsr1G0YZTqW3GR6dd0+4OC
         ch24EuJpS2vQA2ZGxgfYHLXNItQMUyeMNfOiEu94+cSbLVgqZUi24xk+8VwhVsEX7x/T
         9/NKTuSE6deUGVHoF+Gcc8PsLfqcMIZ2JXCW/tZvsiZMcaZuNBo0MKQ9YRDNq8g5Fhgg
         4QpV9AGHfhDqgSH37o5gXkeFshor+VXbxm20GEfVaRBKE1fjNLKywbfgNJZf2if9EsVP
         VhZWA8Af1zAOl+c3SP5tsQSIaQXwEUQf24/1afKy3BrifJ0gcVALxZ+tiKlBvNloGZ/q
         /mag==
X-Gm-Message-State: AB4q+uE9sQhr9Ql1WneSnH3HpEVlp+mfOFc6KR+BESy9CuIDAxRLjawq
	/x+X9CViXr/C35wnSqSkuEkT8ikWQpk0qFR/klSMU4cNo1dQroVgkR3DnJ1CZu4Ebvae/Nksf94
	ZKDkd9vzL3P9rohpzAY6Ow02JZixbYpjG1gnoBwaeDQ==
X-Gm-Gg: AZFdTZfe+v4VLM5UBTq8e+7yM63uwas7Qsp7VACWz3G9bqm09LBFfq0Kl0oy1CEF22Z
	R0RvRX3uy3oU41ORt2O5CL6soylpzeTKlpwbepLN3F8CJQg86RJAYgj58ADF/tBmC7dViQsan8j
	oCybgM191NRdYL0k0wagqelaQqGaaCQ2aVD6E+1g1r97vynkEtu0LWZWPfTa63uANcqGxBfzhS7
	NB42cMV6LNsZcYoS0lUxbnEXNk98wREhWVfD8656VbjSWQfJuZUB7LA038ABPzzk/jp9IxyD4eA
	7iLmwINoReHOn6U+/Q7hfZ38IyM3PU52SAN1I6O7O6w11mIycxfnW/bEVRoJDK//x1UbExRhbtO
	jiFT2j5RI0Hc3zXLjUdE6c4tAyWLI1j4zZfiFOU6Zh9TvmNwQMOPLC885uOg3ROgPnpt77Yh9bA
	D5A+zL8u/d4Svcv7zg5kk0+20sfnPykTIGcZisjWxeyZxs4KEwxCDruIGGK3hg0r4ko+E6Vhz7T
	veQKKg=
X-Received: by 2002:a05:600c:4e0c:b0:4bd:d38b:41fb with SMTP id
 5b1f17b1804b1-4bdd38b448cmr347119965e9.30.1798513493124; Mon, 28 Dec 2026
 19:04:53 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261227223621.441890-1-samuel.holland@sifive.com>
In-Reply-To: <20261227223621.441890-1-samuel.holland@sifive.com>
From: Anup Patel <anup@brainfault.org>
Date: Tue, 29 Dec 2026 08:34:35 +0530
X-Gm-Features: Aa3M54pS9XKqLTUuj2naijbGQVfl8FJ4KuQbPSTI9kzeGQLdIougTC2y90J12S4
Message-ID: <CAAhSdy3svb93ea22EKTZ1irazK1VU-giTteAVy9RXcPd=dOipQ@mail.gmail.com>
Subject: Re: [PATCH] lib: sbi_hart: Enforce transition to lower privilege mode
To: Samuel Holland <samuel.holland@sifive.com>
Cc: opensbi@lists.infradead.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_190455_806296_1A15CA4C 
X-CRM114-Status: GOOD (  13.91  )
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

T24gTW9uLCBEZWMgMjgsIDIwMjYgYXQgNDowNuKAr0FNIFNhbXVlbCBIb2xsYW5kCjxzYW11ZWwu
aG9sbGFuZEBzaWZpdmUuY29tPiB3cm90ZToKPgo+IEEgbmV4dF9tb2RlIG9mIFBSVl9NIGlzIG5l
dmVyIHZhbGlkLCBhbmQgc2FuaXRpemVfZG9tYWluKCkgYWxyZWFkeQo+IGNoZWNrcyBpdCBmb3Ig
ZWFjaCBkb21haW4sIHNvIHRoZSBzd2l0Y2ggY2FzZSBzaG91bGQgbmV2ZXIgYmUgcmVhY2hlZC4K
PiBEZWZlbnNpdmVseSBoYW5nIGhlcmUgaWYgdGhlIG5leHRfbW9kZSBhcmd1bWVudCBpcyBlcnJv
bmVvdXNseSBQUlZfTS4KPgo+IFNpZ25lZC1vZmYtYnk6IFNhbXVlbCBIb2xsYW5kIDxzYW11ZWwu
aG9sbGFuZEBzaWZpdmUuY29tPgoKTEdUTS4KClJldmlld2VkLWJ5OiBBbnVwIFBhdGVsIDxhbnVw
QGJyYWluZmF1bHQub3JnPgoKQXBwbGllZCB0aGlzIHBhdGNoIHRvIHRoZSByaXNjdi9vcGVuc2Jp
IHJlcG8uCgpUaGFua3MsCkFudXAKCgo+IC0tLQo+Cj4gIGxpYi9zYmkvc2JpX2hhcnQuYyB8IDIg
LS0KPiAgMSBmaWxlIGNoYW5nZWQsIDIgZGVsZXRpb25zKC0pCj4KPiBkaWZmIC0tZ2l0IGEvbGli
L3NiaS9zYmlfaGFydC5jIGIvbGliL3NiaS9zYmlfaGFydC5jCj4gaW5kZXggYWUyNDcyMGUuLmMx
NzIzZGYxIDEwMDY0NAo+IC0tLSBhL2xpYi9zYmkvc2JpX2hhcnQuYwo+ICsrKyBiL2xpYi9zYmkv
c2JpX2hhcnQuYwo+IEBAIC04MTQsOCArODE0LDYgQEAgc2JpX2hhcnRfc3dpdGNoX21vZGUodW5z
aWduZWQgbG9uZyBhcmcwLCB1bnNpZ25lZCBsb25nIGFyZzEsCj4gICAgICAgICB1bnNpZ25lZCBs
b25nIHR2ZWM7Cj4KPiAgICAgICAgIHN3aXRjaCAobmV4dF9tb2RlKSB7Cj4gLSAgICAgICBjYXNl
IFBSVl9NOgo+IC0gICAgICAgICAgICAgICBicmVhazsKPiAgICAgICAgIGNhc2UgUFJWX1M6Cj4g
ICAgICAgICAgICAgICAgIGlmICghbWlzYV9leHRlbnNpb24oJ1MnKSkKPiAgICAgICAgICAgICAg
ICAgICAgICAgICBzYmlfaGFydF9oYW5nKCk7Cj4gLS0KPiAyLjU2LjEKPgo+IGJhc2UtY29tbWl0
OiBhNWI2NTFmYTRhMTAwYTNjNDUwNDY2OGQ2OWE2NzFkNDQ3YjQxZTgwCj4gYnJhbmNoOiB1cC9m
aXgtc3dpdGNoLW1vZGUKPgo+IC0tCj4gb3BlbnNiaSBtYWlsaW5nIGxpc3QKPiBvcGVuc2JpQGxp
c3RzLmluZnJhZGVhZC5vcmcKPiBodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xp
c3RpbmZvL29wZW5zYmkKCi0tIApvcGVuc2JpIG1haWxpbmcgbGlzdApvcGVuc2JpQGxpc3RzLmlu
ZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9v
cGVuc2JpCg==
