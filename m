Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D59F5606A31A
	for <opensbi@archiver.kernel.org>; Wed, 23 Dec 2026 05:30:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=elvr79vo;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=Az6HerUZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=xhZ/sMTiolZXuQHq70OVu/o3zNrmRG6cxlbFcoZ6Tw4=; b=elvr79voA/eY9VAeKQuCYUeFhq
	JKRj/jFpOO/AE7IVqENwd6Ip7JcJYaLfe5B+mVTJ3IPwtNqZ2WvDUMAUVKNbmlgLbJTEdevHlZkgg
	H2h+4zfnfqG5OOz1lm1/AjMxHF+y57KTyizEECZoP0jnWa7mfL+sGUtR80G52V3X7Gs7DOC9fCqfZ
	FWpL0WdjL/MJqhpklmvSI8VcJpBwT81AOrQjkJIK23Ii+pxdDgP/Z3kfp91CipMsuRNGiCQ67Z3j0
	UFXGgZuGioJMPnhU9ljAhIZH0CkrGxRdAW3YUF0yyZCTE0+mmeOCswIQdyxapfwo97MEpa+6M1nTb
	yrQ52U6A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgEw8-0000000CSM0-0Qy5;
	Wed, 23 Dec 2026 05:30:52 +0000
Received: from mail-wr1-x42b.google.com ([2a00:1450:4864:20::42b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgEw5-0000000CSLW-3353
	for opensbi@lists.infradead.org;
	Wed, 23 Dec 2026 05:30:51 +0000
Received: by mail-wr1-x42b.google.com with SMTP id ffacd0b85a97d-4eeeb4fbd5aso876322f8f.0
        for <opensbi@lists.infradead.org>; Tue, 22 Dec 2026 21:30:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798003847; cv=none;
        d=google.com; s=arc-20260327;
        b=UyXwCgS6Q2AMB3g1FJPPovEIpvjVJ2lNrpMjQIsJSknZMUlLxt3lv+Qp/1SEVh5uUD
         ogvr8tRmMbh83P/RfblNqCItpQ49CdWmHnM0tUwSLo1ZccdQfPNnHwZo5kszqgiwUKkb
         JL+fnj9UdGPmuXCwmM5rm83h3MQTD1+6Mt7xGY2srvdLJkS9uH0AV8DO88xbt4Icz8w9
         gIUPZGcg791m//6O2kPEEaZlFf5FDxA591XC1O367pOluOq+MhlF4YfqXYP2qZHxe1h7
         OPLZhShl/hsvoGUEyqVbNrYPeYmGLOGVG/bf48kS7jYAO4JAHvjlCGx0vFZQFDMJnbl/
         yfwA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=2FIOQDxF76vpjEsG8eMdAQQ7ASHLq5kUiORQeNMvoO4=;
        fh=krv4bImSHSaut2Y0cwJk4hjrkA52rAFbfpbX6qAlwcA=;
        b=k3asPQo6/O3diMivPsZiJTvhIOBN08H3GyGJ6wrLZEWutaMtjh8/RW1Qye590nTet7
         qIQWdIZYNuINvXMhSSrdfiWzE7D/pdf8jAVAZKRcuM1776GmgwDtJ3LIlUdi5q7p+owB
         m4NrXj2qV+6ZVeQglcsgrAhzlSvqvLVrA5l/aUCyQL08SibacXWcwezcxw7Y80vQe1Pf
         r1BEle8Cwhy3jAuAX41pbIPVmiCRWHToAtbOLYqMRjLRUWKE1ZFFEft/Hh5S1THw6Tau
         sy/8ZXDgqg5PK2mxRHEAz1OR0oXCkG6a3PON8bbNtEEH3O2uEDVQVkhZUCnuu9CnmpoH
         cJgg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1798003847; x=1798608647; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2FIOQDxF76vpjEsG8eMdAQQ7ASHLq5kUiORQeNMvoO4=;
        b=Az6HerUZohpKjd35gn/UV6QrVthl2GUW9zyM9vQagmzmNy+s4bvHz2IPP5Snr87uMT
         XTdkvT6KdhnkzS5FOt60QOA9NiW4BrXO25+elkmgO3u6H4MWgJgG1UpB+9VzUxTrKUHa
         HbMPVGdNJrt0nV1aau5cUXfNgY/ELOweYgD73NzeqMYBHSzYewtFGunyIDswKUaCZo6H
         hS7x6INAjXqkNSp6ZCAPIrBuHKTQ7qs2hRkQrAfvFmYieB494UcOJcre64TvAkpr+kSX
         Y0eiIVnwKNtRTvknsCbnxmzn3WtlZxv/V62dtBdvjS90u7fgISXxFf9OxkuhmIoVYGz6
         3/ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798003847; x=1798608647;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2FIOQDxF76vpjEsG8eMdAQQ7ASHLq5kUiORQeNMvoO4=;
        b=FHvmshc9sx0UgaXKAIVEGNxpNMDyDvF2+NYtO39KMDbxC+azaFiuR1vo/WbLrV7BOy
         gLi4ClskUD0sv8E6pl0ciHjoRh19gKI6UaAranstIv4nggScs6wtJ1d2Fr8sGCM+5M8K
         PEdDWbyAk81iteCI2t5O64VAWMOXZJybsnoiuUJtodIpZcb3ZEnSdspHnkcswsKbL9N2
         SSEzKayO1AmhESdvAbc0yQNwYBrni5FPBwf+sDYjbAtOHN1vcESXZG9OpFQPm5d/KoYJ
         iG4MllAlN3jRhiP58JSB3bdL1T0gLPdaI/deeKwAv20t09c898xIBF+wEsbuLQ4QLMTp
         YGBg==
X-Gm-Message-State: AB4q+uHHUqtZ+edeCFeSlylJ+xNNmLh04DTtSzcbAUoh8vRCD8qnVqS9
	8rn5YHxnti10gnU6PiNPt4f7CozPQO8R6bzO4iB4E7q2KhU4w51DiSIg8VdFRrF3zlXBERpayls
	DyNAfeMq2UTwW7rRnnWyPpF9UjAYekaMCmPrWnn8kzA==
X-Gm-Gg: AZFdTZcfXgrV9SXJvH2qWE7pZeLUuT1K73Tx+Sd0fCkmyndu8PKD80iH/6tOyISa2MK
	uAXNAm5PYzMeZ1iuN3fjXLwNUKRiBPbwhiGVSb6Oo805BKqoADcY7d1Vfx1skSYFOj2GmwjLJid
	maYZOsAmuH/Lmi7W6Dt/pra5pvr9Ty4bPnGwKc6mrWYYfFZ9FcPN/v7nH40NBFtZAc5WDbvxOfS
	Qaz0hWq6AFgUDc66GOMHHplbeP9PFDqWglGlmBHYdTJTbdM1z2KUcL2e+hKidfnQpaDBncMMrSl
	eHb6VrCQa6HFSzjrUy8nswYvkaMJ4u80ftKEwTJUXxKZ9JnxTVRGaqbvulr+ED2S34gn/hNoOSO
	DbjhSY1/1bO6BgDtWoaALbuyr+87Sp5gZh2hKXfGlGTAquYtX76/yRlOWPqUAAQtCG2VrIgYYui
	M4lVSqec5038ZWpxMMqqDbjIq8Cxx1ZlOXGBblAhcrZ3BSwZ/pk91SzA4GjqwGUurRx/ja+ta+m
	I3upA==
X-Received: by 2002:a05:6000:2c0e:b0:4ef:f1a5:6d41 with SMTP id
 ffacd0b85a97d-4effe7bd8dcmr8983049f8f.32.1798003847117; Tue, 22 Dec 2026
 21:30:47 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261101-dev-nickh-msysmsi-dev-upstream-v1-0-117b2e075be0@sifive.com>
 <20261101-dev-nickh-msysmsi-dev-upstream-v1-2-117b2e075be0@sifive.com>
In-Reply-To: <20261101-dev-nickh-msysmsi-dev-upstream-v1-2-117b2e075be0@sifive.com>
From: Anup Patel <anup@brainfault.org>
Date: Wed, 23 Dec 2026 11:00:35 +0530
X-Gm-Features: Aa3M54o_BSqkZS7JOOLm6dRkmTpFaj_GzjRJgmCVQoqxGZxMMXoLR-n6Rh84vDY
Message-ID: <CAAhSdy3-cdjAy2Bu-mygNU1-_MBeM16FpiALa=toUo9NBEeWyA@mail.gmail.com>
Subject: Re: [PATCH 2/5] lib: utils/mailbox: Unlink mailbox channel before
 freeing it
To: Nick Hu <nick.hu@sifive.com>
Cc: opensbi@lists.infradead.org, greentime.hu@sifive.com
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_213049_787396_8CB27294 
X-CRM114-Status: GOOD (  16.57  )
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
Y29tPiB3cm90ZToKPgo+IEJvdGggbWJveF9jb250cm9sbGVyX2ZyZWVfY2hhbigpIGFuZCBtYm94
X2NvbnRyb2xsZXJfcmVtb3ZlKCkgY2FsbCB0aGUKPiBjb250cm9sbGVyJ3MgZnJlZV9jaGFuKCkg
Y2FsbGJhY2sgYmVmb3JlIHJlbW92aW5nIHRoZSBjaGFubmVsIGZyb20gdGhlCj4gY29udHJvbGxl
cidzIGNoYW5uZWwgbGlzdC4gVGhlIGNhbGxiYWNrIG1heSBmcmVlIHRoZSBtZW1vcnkgYmFja2lu
ZyB0aGUKPiBjaGFubmVsIChlLmcuIHJwbWlfc2htZW1fbWJveF9mcmVlX2NoYW4oKSBmcmVlcyB0
aGUgZW5jbG9zaW5nCj4gc3RydWN0IHJwbWlfc3J2Z3JwX2NoYW4pLCBzbyB0aGUgZm9sbG93aW5n
IHNiaV9saXN0X2RlbCgpIHRoZW4gd3JpdGVzCj4gdG8gZnJlZWQgbWVtb3J5IHRocm91Z2ggY2hh
bi0+bm9kZS4KPgo+IFJlbW92ZSB0aGUgY2hhbm5lbCBmcm9tIHRoZSBsaXN0IGZpcnN0IGFuZCBv
bmx5IHRoZW4gY2FsbCBmcmVlX2NoYW4oKS4KPgo+IEZpeGVzOiBhZDg0NmE3Y2I4Y2QgKCJsaWI6
IHV0aWxzL21haWxib3g6IEFkZCBnZW5lcmljIG1haWxib3ggbGlicmFyeSIpCj4gU2lnbmVkLW9m
Zi1ieTogTmljayBIdSA8bmljay5odUBzaWZpdmUuY29tPgoKTEdUTS4KClJldmlld2VkLWJ5OiBB
bnVwIFBhdGVsIDxhbnVwQGJyYWluZmF1bHQub3JnPgoKQXBwbGllZCB0aGlzIHBhdGNoIHRvIHRo
ZSByaXNjdi9vcGVuc2JpIHJlcG8uCgpUaGFua3MsCkFudXAKCgo+IC0tLQo+ICBsaWIvdXRpbHMv
bWFpbGJveC9tYWlsYm94LmMgfCA0ICsrLS0KPiAgMSBmaWxlIGNoYW5nZWQsIDIgaW5zZXJ0aW9u
cygrKSwgMiBkZWxldGlvbnMoLSkKPgo+IGRpZmYgLS1naXQgYS9saWIvdXRpbHMvbWFpbGJveC9t
YWlsYm94LmMgYi9saWIvdXRpbHMvbWFpbGJveC9tYWlsYm94LmMKPiBpbmRleCBiM2Y3ZThiOS4u
YTYxN2NjNWQgMTAwNjQ0Cj4gLS0tIGEvbGliL3V0aWxzL21haWxib3gvbWFpbGJveC5jCj4gKysr
IGIvbGliL3V0aWxzL21haWxib3gvbWFpbGJveC5jCj4gQEAgLTUxLDkgKzUxLDkgQEAgdm9pZCBt
Ym94X2NvbnRyb2xsZXJfcmVtb3ZlKHN0cnVjdCBtYm94X2NvbnRyb2xsZXIgKm1ib3gpCj4gICAg
ICAgICB3aGlsZSAoIXNiaV9saXN0X2VtcHR5KCZtYm94LT5jaGFuX2xpc3QpKSB7Cj4gICAgICAg
ICAgICAgICAgIGNoYW4gPSBzYmlfbGlzdF9maXJzdF9lbnRyeSgmbWJveC0+Y2hhbl9saXN0LAo+
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgc3RydWN0IG1ib3hf
Y2hhbiwgbm9kZSk7Cj4gKyAgICAgICAgICAgICAgIHNiaV9saXN0X2RlbCgmY2hhbi0+bm9kZSk7
Cj4gICAgICAgICAgICAgICAgIGlmIChtYm94LT5mcmVlX2NoYW4pCj4gICAgICAgICAgICAgICAg
ICAgICAgICAgbWJveC0+ZnJlZV9jaGFuKG1ib3gsIGNoYW4pOwo+IC0gICAgICAgICAgICAgICBz
YmlfbGlzdF9kZWwoJmNoYW4tPm5vZGUpOwo+ICAgICAgICAgfQo+Cj4gICAgICAgICBzYmlfbGlz
dF9kZWwoJm1ib3gtPm5vZGUpOwo+IEBAIC05MCw5ICs5MCw5IEBAIHZvaWQgbWJveF9jb250cm9s
bGVyX2ZyZWVfY2hhbihzdHJ1Y3QgbWJveF9jaGFuICpjaGFuKQo+ICAgICAgICAgaWYgKCFjaGFu
IHx8ICFjaGFuLT5tYm94KQo+ICAgICAgICAgICAgICAgICByZXR1cm47Cj4KPiArICAgICAgIHNi
aV9saXN0X2RlbCgmY2hhbi0+bm9kZSk7Cj4gICAgICAgICBpZiAoY2hhbi0+bWJveC0+ZnJlZV9j
aGFuKQo+ICAgICAgICAgICAgICAgICBjaGFuLT5tYm94LT5mcmVlX2NoYW4oY2hhbi0+bWJveCwg
Y2hhbik7Cj4gLSAgICAgICBzYmlfbGlzdF9kZWwoJmNoYW4tPm5vZGUpOwo+ICB9Cj4KPiAgaW50
IG1ib3hfY2hhbl94ZmVyKHN0cnVjdCBtYm94X2NoYW4gKmNoYW4sIHN0cnVjdCBtYm94X3hmZXIg
KnhmZXIpCj4KPiAtLQo+IDIuNDMuNwo+CgotLSAKb3BlbnNiaSBtYWlsaW5nIGxpc3QKb3BlbnNi
aUBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4v
bGlzdGluZm8vb3BlbnNiaQo=
