Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B83E606A31A
	for <opensbi@archiver.kernel.org>; Fri, 25 Dec 2026 04:09:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sZGVxe0b;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=Ap3YN921
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Zud+Of7rkyk65rRs0czOZRC1rRZmNW2/DsPftzCDWII=; b=sZGVxe0bGpY82fb441aPTGJ+kV
	cO83hFwxEJb9uNXU1RmD1lBtjLWSjuE+UGYyJwSmv7Jy3STdVxJsO33eBFQtMpJg3qOeBWEk7LX3q
	jTvzxeEJY+POe/UmeY5Nc5XJklDT9fQEk11w8YASSU6v2TgUUDy5zaWgoAtsVIF4v5+UR/gexweJm
	uw5GxHDc2j2I+HiMDUAVSQaMEkt5vOdcWPaYxJ/NcKGnvVUfuSUSHHWry2BopD6OjYosfm/zIPkr/
	KDRfuwdEwRwMC/HEc1eYoZjZ9Bqjg63uiJkwjJ0PLVMB4JieMDqNQgE4salvWBDT+r3oopfgw9KYl
	14IPgQow==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgwc2-0000000FxjT-1OSK;
	Fri, 25 Dec 2026 04:09:02 +0000
Received: from mail-wr1-x433.google.com ([2a00:1450:4864:20::433])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgwbz-0000000FxiJ-4BsO
	for opensbi@lists.infradead.org;
	Fri, 25 Dec 2026 04:09:01 +0000
Received: by mail-wr1-x433.google.com with SMTP id ffacd0b85a97d-4f137ad46d4so1278594f8f.2
        for <opensbi@lists.infradead.org>; Thu, 24 Dec 2026 20:08:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798171738; cv=none;
        d=google.com; s=arc-20260327;
        b=fjN4OFkN/qOL2QWpp46GpcUpQqN5zbcX1gXF1u2A0lf2xBSr/2dNdQWLLiMEwsUgyR
         7Yw9R/G9Eg+jHfr41PhYCfhqOeB21pmdGOT47uVOah7x2BdhusjqgpKUOPUxIi+R7N6V
         3Mk32PXC/CNgEcCWgNwYxLyIblpiAICQiIY5q2dNHsviIkDTPum4HEZhSTRRGA4ErPuW
         WPHhM3CUmmN9903eNOFenwF1g8thmP4OHEQXRVQJa5gS+oYEtO4dGQ1crotrAfE4dT46
         yahLZpZGQLCkHO892sqyhV43OkD33mvjrnA/1Z2Oepcx/2qrW0a/R/jktXbImPVwIPsc
         3F4Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=RgCs/3kIYGpIyg6O0n5Pgf8/6oQ194wiDC4X5hQ4rCc=;
        fh=0zT0KIhzoSwcNHB1qjkFnm3a0fIlWkoMaRsX5JMO/sA=;
        b=jDrj06rLkfX7BPhTDuZy3ARHUqQ92Z8gFqNdJ1Tw9d8mOb/M/vVWxpjPTmg+1z8jGL
         mn9J6DbCmkCGQ0RNYBS/03iOMIFXeUxfXVoFS8w62En4vJYG0d88rtxOCWTG71Q7zkZY
         Qy2FzKbmJjRYb6XaBlxxvSS8kxQaGXivYZX7IK4UFb5kP4k2N9GiJgvckccI60eIhqWf
         pGOIYoBVWGJJ9NCEmrSO+S7l8NuEhaDPuevCkMM1f2sGktU8YjTFWRi3s/67JS2cuXFo
         ixZTTOdrv2qLaJZj8VEgqknLFcJ2A/eGn4juPqFSptVJH24PxWv7qXk3JXhs4NSwy0aP
         bXZQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1798171738; x=1798776538; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RgCs/3kIYGpIyg6O0n5Pgf8/6oQ194wiDC4X5hQ4rCc=;
        b=Ap3YN921lhGPUoHhAl3rTvubsZOPnioFbMN+Tmzo+sGrc2lbG8MrfNahceLzH5vR9v
         4aNz8pRoFmorADNWYRzYCj+/3qqcYdAOZXvuQ0lcmUMM7QxbKINkji+RU0MEEB2r2rj9
         rU/eJYwUOnA2zE0cU9NfeL9QWYdhjaxL9zxFgQJhSqglJRf4g4evOVCMtlwdPzSMSYBn
         4JdUt8m7tLXKckXK43zA42daaCh2VFilB8F5S4EV0KhnAQ5+vHlknWxepQylT7C8MWZA
         PyuO8uxNveR08NtIrzRYyI7bli9t0s+svnEV2Zflr3jzTH+hPR1rj8mL1C80Y0xHgcsU
         8h6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798171738; x=1798776538;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RgCs/3kIYGpIyg6O0n5Pgf8/6oQ194wiDC4X5hQ4rCc=;
        b=bsDcREwoBPb+J2qxRkxYGOGm+wYqQh97AintCfnI5Kew1j3O53vzqW3NHD3n5npQxb
         B4vFpMGbjCbhnzbltKP4rN0ecpExnpwANlcxOoY2DfUVJI1byl2KJB6L9DEkrFpzctrh
         QZmxO4GmN75F+qV+CVpOix3hRaZ5kVFCVXMZPu+NbEdArIehtdZYSJOGOh/DcHNjfDPF
         ffi1OAe/bxhsekwJTLcHtW32WfwQFUThvsdj7uAhUPIjRtAyOPGiZoJ4fsLDK8I9SPt7
         twTLNKF5oKRbaQoRoUgWKSsrIE9c9SUsZkKm3XxcKf/N80nxZNdEDF+ZjlY03AYqmLrg
         rcGQ==
X-Gm-Message-State: AB4q+uE9+fyYCZH7o96X3woeZs8R6Y+t2E5sYeZewUr2V5xQ0njmQnoR
	DksQVvQy4VieoMlwwo9Gogl9vUyVA3J/t5I6VaJBA6NjTjo6mJsHwXyE8gkF3xfLBdjduWnCkoP
	qkcO3DpSfKv7WMMI5oTak7vcuwGsKes7Y/X2A4NbIaiyuLExTXfFXSmo=
X-Gm-Gg: AZFdTZcv3YiHGCgB1FEj4Xb5LYnOyaEdieHVZmjiyy44pBD4jbjamCggu5Ij1lAa0NX
	cohnucUIY3tWfCj5qaS7RE5CUpNPc3bt4ETtKLdpBpAzAenTRxfxikUMGN2NHkFBs9pdsg+aa6F
	qWRBtVQOAlt9mb1yUKVG86LjlddruAfFkLw5cpg71ThjypiWD8tNqZDygSVhP1bZhnKv83pU4W6
	w3CaofXJe8MnrweddcKeCYLkCoJRh1X/i9l9m8O6ktAiDPisqqHxVFgH7Zoj97OWbgXemelVGHx
	/F/7MoWsxYjVd+K96j22N4to8ugtHpqmy5FfMvBqxF9A+GdynubqquEaSxGearGwQth+6Xw82uy
	pz0njkHXDIkLRTbp20wRbgAKC4zr32cpnQ+bpUiHjbXMhZMoVDYvD38N7Qld6Bo0Y2VTN2YGrtv
	Y7Sl6LyF4pnYpGSWKk18hZhMAyoUs3gRMd8viGrFFEK6MQNU/NlRpeOkrNj2Xdzvl0ja4sXyvc7
	4wi
X-Received: by 2002:a05:6000:4543:b0:4ed:fd2c:fe04 with SMTP id
 ffacd0b85a97d-4effb771378mr12862412f8f.1.1798171737699; Thu, 24 Dec 2026
 20:08:57 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261208002855.4002960-1-samuel.holland@sifive.com> <20261208002855.4002960-4-samuel.holland@sifive.com>
In-Reply-To: <20261208002855.4002960-4-samuel.holland@sifive.com>
From: Anup Patel <anup@brainfault.org>
Date: Fri, 25 Dec 2026 09:38:41 +0530
X-Gm-Features: Aa3M54pIAL7KePqfTcDWBedPRAFw0CSN04n450GmtUE6qvMLhYK2VrhYmiytVU4
Message-ID: <CAAhSdy1CfNk5MJxeO-4Fjv_YVDr4EDubrOdByapRfj272dBC2A@mail.gmail.com>
Subject: Re: [PATCH 3/5] lib: sbi_heap: Remove sbi_heap_control::base
To: Samuel Holland <samuel.holland@sifive.com>
Cc: opensbi@lists.infradead.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_200900_055214_2F3E1A7D 
X-CRM114-Status: GOOD (  13.74  )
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

T24gVHVlLCBEZWMgOCwgMjAyNiBhdCA1OjU54oCvQU0gU2FtdWVsIEhvbGxhbmQgPHNhbXVlbC5o
b2xsYW5kQHNpZml2ZS5jb20+IHdyb3RlOgo+Cj4gVGhpcyBtZW1iZXIgaXMgbmV2ZXIgcmVhZCwg
YW5kIGl0IGlzIG5vdCBtZWFuaW5nZnVsIHdoZW4gYSBoZWFwIGlzCj4gYmFja2VkIGJ5IG11bHRp
cGxlIGRpc2NvbnRpZ3VvdXMgbWVtb3J5IGFyZWFzLgo+Cj4gU2lnbmVkLW9mZi1ieTogU2FtdWVs
IEhvbGxhbmQgPHNhbXVlbC5ob2xsYW5kQHNpZml2ZS5jb20+CgpMR1RNLgoKUmV2aWV3ZWQtYnk6
IEFudXAgUGF0ZWwgPGFudXBAYnJhaW5mYXVsdC5vcmc+CgpBcHBsaWVkIHRoaXMgcGF0Y2ggdG8g
dGhlIHJpc2N2L29wZW5zYmkgcmVwby4KClRoYW5rcywKQW51cAoKCj4gLS0tCj4KPiAgbGliL3Ni
aS9zYmlfaGVhcC5jIHwgMiAtLQo+ICAxIGZpbGUgY2hhbmdlZCwgMiBkZWxldGlvbnMoLSkKPgo+
IGRpZmYgLS1naXQgYS9saWIvc2JpL3NiaV9oZWFwLmMgYi9saWIvc2JpL3NiaV9oZWFwLmMKPiBp
bmRleCA4OTI2ZjQxNi4uYTY0Yjg1OTEgMTAwNjQ0Cj4gLS0tIGEvbGliL3NiaS9zYmlfaGVhcC5j
Cj4gKysrIGIvbGliL3NiaS9zYmlfaGVhcC5jCj4gQEAgLTM1LDcgKzM1LDYgQEAgX1N0YXRpY19h
c3NlcnQoSEVBUF9OT0RFX0JBVENIX1RPVEFMX1NJWkUgJSBIRUFQX0FMTE9DX0FMSUdOID09IDAs
Cj4KPiAgc3RydWN0IHNiaV9oZWFwX2NvbnRyb2wgewo+ICAgICAgICAgc3BpbmxvY2tfdCBsb2Nr
Owo+IC0gICAgICAgdW5zaWduZWQgbG9uZyBiYXNlIEdVQVJERURfQlkoJmxvY2spOwo+ICAgICAg
ICAgdW5zaWduZWQgbG9uZyBzaXplIEdVQVJERURfQlkoJmxvY2spOwo+ICAgICAgICAgdW5zaWdu
ZWQgbG9uZyByZXN2IEdVQVJERURfQlkoJmxvY2spOwo+ICAgICAgICAgc3RydWN0IHNiaV9kbGlz
dCBmcmVlX25vZGVfbGlzdCBHVUFSREVEX0JZKCZsb2NrKTsKPiBAQCAtMjU2LDcgKzI1NSw2IEBA
IGludCBzYmlfaGVhcF9pbml0X25ldyhzdHJ1Y3Qgc2JpX2hlYXBfY29udHJvbCAqaHBjdHJsLCB1
bnNpZ25lZCBsb25nIGJhc2UsCj4KPiAgICAgICAgIC8qIEluaXRpYWxpemUgaGVhcCBjb250cm9s
ICovCj4gICAgICAgICBTUElOX0xPQ0tfSU5JVChocGN0cmwtPmxvY2spOwo+IC0gICAgICAgaHBj
dHJsLT5iYXNlID0gYmFzZTsKPiAgICAgICAgIGhwY3RybC0+c2l6ZSA9IHVuYWxpZ25lZF9zaXpl
Owo+ICAgICAgICAgaHBjdHJsLT5yZXN2ID0gdW5hbGlnbmVkX3NpemUgLSBzaXplOwo+ICAgICAg
ICAgU0JJX0lOSVRfTElTVF9IRUFEKCZocGN0cmwtPmZyZWVfbm9kZV9saXN0KTsKPiAtLQo+IDIu
NTYuMQo+Cj4KPiAtLQo+IG9wZW5zYmkgbWFpbGluZyBsaXN0Cj4gb3BlbnNiaUBsaXN0cy5pbmZy
YWRlYWQub3JnCj4gaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9v
cGVuc2JpCgotLSAKb3BlbnNiaSBtYWlsaW5nIGxpc3QKb3BlbnNiaUBsaXN0cy5pbmZyYWRlYWQu
b3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vb3BlbnNiaQo=
