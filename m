Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 508D9606A32D
	for <opensbi@archiver.kernel.org>; Fri, 18 Dec 2026 06:49:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=V0VTHsbt;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=J1R9h3ul
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=D1e7K50GLPsawcURheEKcfMQ/wG8N2e8MDWXObZ68RY=; b=V0VTHsbtc2eoTnJ8vFwVBkvajK
	xdazyrYkPlxrsF6gNZNAHwoRbzjPkXfl5DLRG0aIzJHJmRM/P3+q2nEwmLlu3eHZhDMDwCqox4A+N
	LFgKaWCJdBaeqZSt4cDBy3mo838FguDH3SSEr7ozuH+lmLKwMyUZLHW6W+5SIqJXIZod73Uh4Almq
	1ucYgSFBK7Mvni4PrybWfUMxmbeC9vppdR7qlVmSBiQP1/47cSveCRxnoqrqp3CLbjuRhymh2S13L
	9eGGK6Ebjc+7UFQcH5Qfx5ID84kyWtUzjppBOyNAvEneDHKYF2XP9xZU31qqnyFLWxrmUS9NWaM/W
	xEOj5Pww==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeRm1-00000001NUq-0nh7;
	Fri, 18 Dec 2026 06:49:01 +0000
Received: from mail-wr1-x433.google.com ([2a00:1450:4864:20::433])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeRlF-00000001NQl-2hpQ
	for opensbi@lists.infradead.org;
	Fri, 18 Dec 2026 06:48:31 +0000
Received: by mail-wr1-x433.google.com with SMTP id ffacd0b85a97d-4ebc89fc808so1049944f8f.3
        for <opensbi@lists.infradead.org>; Thu, 17 Dec 2026 22:48:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797576492; cv=none;
        d=google.com; s=arc-20260327;
        b=QL16UZhRDo0P9PJD/Bew0NUzVZ1YuWZS/fbJEGoXkETGfLvZjwONWxayYOHV6kd0NT
         /Lo0+08cdPKUJLOqWhQBj0tMuz7aAPZYLYrS9VtoQCWzv2eNANTS5BfylVe2HmlpYeYB
         n8/2yXzsfnnN4HQeGI1WwFevsS8dT+Kezs44f55I1O0Bj4yUdSDJ1JwTCY8cKYfIrQOD
         4LNspFMbVH6rfdxQcmzmY0TNFDB2XJmqIZ/z3H0byxAtI4HSxJJPDRR9CkklALT4B6h2
         +gUpUQr1iDmWOCRn9ZwhGYslJA07ZqYPeKz0puEM3S6HF2NITYn2w+F5yLh68r6SXB1v
         19qQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=dlPYMweYOgNC1N+hGLCTiOLzvasy7oRFRjfFPhwq6P8=;
        fh=S97k7xPPT8Wr2XZix0qMquiKXmn3/ATLPda37S4LseQ=;
        b=DW5GF2iiJkb3bbIRIdJa5iAMB20+GpiHBKP7EOoJwsc9VjgmkkH9hBYaSDRoGdhyfs
         KPRNmZJmMsJLwfwZJ0GRynLx5FCew2CEruCmmYBa4QCQenhLZHDe8JVJNhnuSyk0HgJH
         YGX8GyobowViGoAuRZLJk/bTWwvcR+0FLZB6j1zqJ+IkJhccdh7Tmbgc7KquX1wMV2mV
         2CI2D0zT1PDl9N4hPnfAQf/9wrCv310S8V5pBVqZO1s/p8172Bohbnevpx60bUuIR9jW
         EG0R+H42J4PUWbdJ/5anNvAQbp+f5taf8PqWIFFIpSMVj5IrKZ+7zRxrc6jEaG5iQ7N5
         TA2Q==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1797576492; x=1798181292; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dlPYMweYOgNC1N+hGLCTiOLzvasy7oRFRjfFPhwq6P8=;
        b=J1R9h3ulYFUNPLxJjJJz9daJ5AfTF3lM7FdJiw+O9AAYbZ+r1gPRR1Avw8/w5hFxIU
         wmj2Wy1i04E2e8PflSBsYUe5LJkYeJJyzLcObRSbyG8bXs35eF7Yj5WxxlsjkC5szCzO
         TfuN9pCE9VPWJ/ILSKNr77bQxlbmat3alrgGibRDkVWRxKsldG6+OqjIrQnRh+cWipq9
         fDEQBIdYsvDypiIPHWmH9pvXAV12Sz5fSGNJyjoUwvIUt2LtfpYQSy9+VTna6Z3eLefd
         8g0CfsqZsTjJbHH3ULUktBWI87aICrXWlexVLYCFL0Wr6HA1ibb9kzUqI/ynnu1yJwQb
         PRUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797576492; x=1798181292;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dlPYMweYOgNC1N+hGLCTiOLzvasy7oRFRjfFPhwq6P8=;
        b=U9egvEFi3299ActirQKDqXZVL59mJV3tuO7pHvwUpTeX0OqTcgggyd16uUhuROPoaB
         02AwBbOADH8kXs3+LgpZdSlxtKKd6284R0YdGwSPr4prZmY5vjJzFOsl4ITR6Sl4HsKu
         H/DILYL4ebc3JlFjcv4SViSfZOkHS0Bg/nC4pCDe5mZr61uRUMXBHfodsYnRt0q2V2Yh
         b0Wu9trnmNLDgFSr1CDBwZ1QRkVJRuASVqB8DO9tUKFBF8OMKUL0pr0inpaBQ88Fm+ul
         jmtC0GlmxYZOsG4J87rlCWPV4mrBr7BvNLq+zIaPZRxiG4+62jrRV3n1S2DTXJSd3eqh
         kN7w==
X-Gm-Message-State: AB4q+uE5VcQY6xeIxaKVzl9F+Zc3rfSgOJasXcPgagFWuZ8cJyOmZ73M
	gwGEWF8OvHG4jOcl6vf+BqMDUqpvno+1Out/HsdLVvQaoHdPgkvoZ0MSRRGDwjNKZTRovN2Husu
	6OFxY+sv+NfWKR2snNPybx/W/zCiXwIgrDbQHoibShwcXYrrCZq/Zz6g=
X-Gm-Gg: AZFdTZdW4Mr7JPkKqqIB+p+5SCsRbX6aOEwDJG+z4CoC7vMBtwByLV8eZ8psCrMdMid
	sx0qflC8fQJe6BpUoAojbEnwi29ST794bvAsIJPnTswLPVvImmUci3YMwZlygPp9gJnh6qRL1XJ
	21JwQahWkAQ6u/0742/tuyuVQb9Mv9erHqJhd8oVOZK7PbMhxrN4WhQF3QI4dJXKlb+jzZQdVcC
	l7jR361GfkS4T4RMIVNIWQbInuoffXQAJVYVSXFvV7ENgn94ueitdmLbv+o2r8myqf8tAtudaX7
	AB36/uq9dCrPzR8pKrtnnQJx18qpb0m3Mia+KtXfa5BFOEKxx/2auPHbSaLnVxWd+1LCiD32i+t
	QA0Ucb0uBxwORPDlUE7DGFpiot+VR+Ydby41XW22DrsGY2uWiwzNy2nw++QURlvQj2NbjxB1gqs
	yFLslgZCyXZxHbe2Dt7s3iPQGO/We4DPW7a+pIwUfaQiLAwbemwlxXINX/510cbV0OVpKlqnI75
	HnX1G8/nxPIkQbAmSC1/TyQqQ==
X-Received: by 2002:a05:6000:26ce:b0:4a4:368:409d with SMTP id
 ffacd0b85a97d-4ec1b1250e2mr6710990f8f.3.1797576491595; Thu, 17 Dec 2026
 22:48:11 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261124124900.92404-1-mmamayka01@gmail.com>
In-Reply-To: <20261124124900.92404-1-mmamayka01@gmail.com>
From: Anup Patel <anup@brainfault.org>
Date: Fri, 18 Dec 2026 12:18:00 +0530
X-Gm-Features: Aa3M54oJfNOZg9vBzPYt53VRBlGI0DttfwIL5Yxk3zOhTvS1qIPaqDPyTOJmE6I
Message-ID: <CAAhSdy0foXhCEU2sx=sJSqHp=67O1mj9kSunC+DLRTtYJh+WHw@mail.gmail.com>
Subject: Re: [PATCH 1/2] lib: sbi: fix uninitialized return value on trap in sbi_get_insn()
To: Ilya Mamay <mmamayka01@gmail.com>
Cc: opensbi@lists.infradead.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_224818_095306_5450370A 
X-CRM114-Status: GOOD (  16.00  )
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
X-Spam-Status: No, score=-15.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVHVlLCBOb3YgMjQsIDIwMjYgYXQgNjoxOeKAr1BNIElseWEgTWFtYXkgPG1tYW1heWthMDFA
Z21haWwuY29tPiB3cm90ZToKPgo+IEluIHNiaV9nZXRfaW5zbigpLCB0aGUgYGluc25gIHZhcmlh
YmxlIGlzIGluaXRpYWxpemVkIHRvIDAsIGJ1dCBpdHMKPiBpbmxpbmUgYXNzZW1ibHkgb3V0cHV0
IGNvbnN0cmFpbnQgaXMgc3BlY2lmaWVkIGFzIHdyaXRlLW9ubHkgKCI9JnIiKS4KPiBJZiBvbmUg
b2YgdGhlIGBsaHVgIGluc3RydWN0aW9ucyBjYXVzZXMgYW4gZXhjZXB0aW9uLAo+IGBzYmlfaGFy
dF9leHBlY3RlZF90cmFwYCByZWRpcmVjdHMgZXhlY3V0aW9uIGRpcmVjdGx5IHRvIHRoZSBgMjpg
Cj4gbGFiZWwsIHNraXBwaW5nIHRoZSB3cml0ZXMgdG8gYGluc25gLiBBcyBhIHJlc3VsdCwgYHNi
aV9nZXRfaW5zbigpYAo+IHJldHVybnMgYW4gdW5pbml0aWFsaXplZCBnYXJiYWdlIHZhbHVlIGZy
b20gYSByZWdpc3RlciBvciB0aGUgc3RhY2suCj4KPiBDaGFuZ2UgdGhlIGNvbnN0cmFpbnQgZm9y
IGBpbnNuYCBmcm9tICI9JnIiIHRvICIrJnIiIHNvIHRoZSBjb21waWxlcgo+IHByZXNlcnZlcyB0
aGUgaW5pdGlhbCB6ZXJvIHZhbHVlIGFjcm9zcyB0aGUgYXNzZW1ibHkgYmxvY2suCj4KPiBTaWdu
ZWQtb2ZmLWJ5OiBJbHlhIE1hbWF5IDxtbWFtYXlrYTAxQGdtYWlsLmNvbT4KCkxHVE0uCgpSZXZp
ZXdlZC1ieTogQW51cCBQYXRlbCA8YW51cEBicmFpbmZhdWx0Lm9yZz4KCkFwcGxpZWQgdGhpcyBw
YXRjaCB0byB0aGUgcmlzY3Yvb3BlbnNiaSByZXBvLgoKVGhhbmtzLApBbnVwCgoKPiAtLS0KPiAg
bGliL3NiaS9zYmlfdW5wcml2LmMgfCAyICstCj4gIDEgZmlsZSBjaGFuZ2VkLCAxIGluc2VydGlv
bigrKSwgMSBkZWxldGlvbigtKQo+Cj4gZGlmZiAtLWdpdCBhL2xpYi9zYmkvc2JpX3VucHJpdi5j
IGIvbGliL3NiaS9zYmlfdW5wcml2LmMKPiBpbmRleCAxNTUwZDExMS4uM2ZkOWQ5ZmYgMTAwNjQ0
Cj4gLS0tIGEvbGliL3NiaS9zYmlfdW5wcml2LmMKPiArKysgYi9saWIvc2JpL3NiaV91bnByaXYu
Ywo+IEBAIC0yMjcsNyArMjI3LDcgQEAgdWxvbmcgc2JpX2dldF9pbnNuKHVsb25nIG1lcGMsIHN0
cnVjdCBzYmlfdHJhcF9pbmZvICp0cmFwKQo+ICAgICAgICAgICAgICJjc3J3ICIgU1RSKENTUl9N
VFZFQykgIiwgJVttdHZlY10iCj4gICAgICAgICAgICAgOiBbbXN0YXR1c10gIismciIobXN0YXR1
cyksIFttdHZlY10gIismciIobXR2ZWMpLAo+ICAgICAgICAgICAgICAgW3RpbmZvXSAiKyZyIih0
aW5mbyksIFt0dG1wXSAiKyZyIih0dG1wKSwKPiAtICAgICAgICAgICAgIFtpbnNuXSAiPSZyIihp
bnNuKQo+ICsgICAgICAgICAgICAgW2luc25dICIrJnIiKGluc24pCj4gICAgICAgICAgICAgOiBb
bXBydl0gInIiKE1TVEFUVVNfTVBSViB8IE1TVEFUVVNfTVhSKSwKPiAgICAgICAgICAgICAgIFt0
YWRkcl0gInIiKCh1bG9uZyl0cmFwKSwgW2FkZHJdICJyIihtZXBjKQo+ICAgICAgICAgICAgIDog
Im1lbW9yeSIpOwo+IC0tCj4gMi40My4wCj4KCi0tIApvcGVuc2JpIG1haWxpbmcgbGlzdApvcGVu
c2JpQGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1h
bi9saXN0aW5mby9vcGVuc2JpCg==
