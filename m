Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00868606A31A
	for <opensbi@archiver.kernel.org>; Wed, 23 Dec 2026 06:25:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wQxVSQzm;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=Wu95Vx8n
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Ku0nizIngR+6/4PoXmjX/i5mWpeO9zIx+rD/RqSaQbw=; b=wQxVSQzm0ONk3Cv9lkJzVzZHxu
	aaWc2XlDXJOoKn+MAVLiKzL+eiFRJuJ1A06C78lHwDb/WJsfj997BGNLaAi1fRIaI0kR5OMLYxGUO
	JjmdsRgT5v0d2gt7ursiHHihoA8PlMewJTN+flTuJdoF5k/NsUX5sSwB4R9P2AvIT0QP3fFl4aL5J
	9fJavOg7wKWZ+dPTOTgSjolNMZ0jjl6L2bHvS+e33m/E28wJ5KN624GNWn8dSPmJhCGpk9dXmQ1nK
	eehEWE87zcHXAQQAdPDTtA1B7SPFomRjrH7SZs7HRBWfehw2U93pddODUB9N4KWxtWC4imFgeyhPA
	Lv37J1Ig==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgFmZ-0000000Ca0o-2GWI;
	Wed, 23 Dec 2026 06:25:03 +0000
Received: from mail-wr1-x42f.google.com ([2a00:1450:4864:20::42f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgFmW-0000000CZzQ-1VI5
	for opensbi@lists.infradead.org;
	Wed, 23 Dec 2026 06:25:02 +0000
Received: by mail-wr1-x42f.google.com with SMTP id ffacd0b85a97d-4ef5f92842eso1056810f8f.3
        for <opensbi@lists.infradead.org>; Tue, 22 Dec 2026 22:24:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798007098; cv=none;
        d=google.com; s=arc-20260327;
        b=N4F4lzD3s1XST9YSko+47MGReHgY9GvOhVd2pC6BPpXtvUFYV78JX33QXg14kCJG/P
         Dt7LqI9A1qWV3eWorxcUt6bsXFD8tW1AaHCWrDW3mNjLvC0Y4dh4+gynhMXNFx+/24XM
         7704veOqafL6axYn027H/lxIEgQTqw/kyhZwmNrHEwfWGybNi7UYRqxBREIHw6Rb+f1z
         z+xLL5Ebc1OsxmUxG2fXlxzsswv4yfHXuWHPWKujhDa7d9ueZpxfj3sSn/pGOS8+yhaf
         tCoTUnZA4kgkT8pCe1Ho26ghjsLDdPaq5E24ZujIi29H0Pi0FRZV7yhLvZtEHUWGcNFJ
         X72w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=cIatrcMt5euYSoJ5WaoNVNZShMhzWk4hIqNj9rUcnpA=;
        fh=CTb5PP/LVOD6abSfoQM2NyBGAxm8Yl5fwV56sD8hlmg=;
        b=jRP9fkDmxPLymFBKHADQHNAHaqSeo1ApTfU6ymCcTM7kGI7Nau1UIbvYDC/PLlLzcY
         W/4JAuWM8yEE7JD7ck4zpZ6YtcPv2bwpLM22MGaH7Revpq7yO0gG+AendhJ02R/Ozwfs
         YmD/qLlyS91q5F5iY1zUfYDLzY4+M7QR7kto0AFkRFj8hUyCfzbt83KI3A42fEwrV4UR
         ZQ1/A70o9UmnX2xvAadPCsYdaEGR/hA49yJG+qAynOmszecxym04n+yHV+uR9dHZ9Hve
         QUGv/XCjry/Nxfkez4xBf5ChgbOdfaT7GhUrVfUn60RMhrO8ME+7RZW0T7LKM27pW2us
         oYrw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1798007098; x=1798611898; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cIatrcMt5euYSoJ5WaoNVNZShMhzWk4hIqNj9rUcnpA=;
        b=Wu95Vx8nYrwQn1f69c1fcp2RQO5VlyTp45yTdWGz0wVYO0lN4r93GGFFVzQ7WGcd/z
         b6W6Z6JcBtnp7wY7MMrYpqvZodtssRxLUp+Yc5HYxqamRcVV40ptwSL0fPoOqfh8JnWJ
         /fsHghPm2ESaHJ6cxinCsk/bLUirAHOlV4bW3EDOTnPpiz0YKqGnU1QvCGpH8apP76n2
         WfLCXi7RZ6RoOPk/rrUjAOBQWbAIyzy/YMD8DXYB1PcnjAcMQM9bwg+kl+6SE+Wuiso/
         PAsc05Fm+hAADvptfF7rdqKu53OUuYg6bZ8Na/2hv/1T4V2GQId+P/OwA47rreUbOA3Z
         DhoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798007098; x=1798611898;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cIatrcMt5euYSoJ5WaoNVNZShMhzWk4hIqNj9rUcnpA=;
        b=TZe9dv6nhPXeXfeuHmiaHwf1cSIEwwdkCCb5rdUvyMZ90Q8pXALKVutWbI2pjJPd4N
         ZdcGIkfz/+klAv/Jzuq4HX+XR3RHbh+uYgyDgiy+nK8SRnQx0itI2j9v8lqhEu3+E9iu
         88MiKszWIhcBd178ZtqRsKVJZ6aw+8PVaRQ5UA9fkN0Ft/yN9Qp7wFLW9rWQ9JTP/gRP
         bTBuRtARPB8/JoEkg8fRNPbys/0FkbincgZHai6JXUL6PLYZ/bG4ToXH0HqAhIYhO2nb
         3x7af5g2jDVZ3LAhei9cjDVs2RKSRBcagZ9v6xIDF4aKi8sObqbLjTjca0fG/nvvkQEK
         TKJw==
X-Gm-Message-State: AB4q+uEggPirovEIclsPKGJS7EHv8vqedG8xpggIMANp9yO07cBwnLXE
	Ig+FnEYdj2PP5oCDes5WY1OPjapHKsS4pUW76BjJI01W5GNRA6ojiNa+ZzU1Fgs2nzoIKLRCxah
	OrrTTM/Y6LbVCrWyfPZ0x8ZS0L2L+ZFRcu/9VdxatCg==
X-Gm-Gg: AZFdTZdND1vF8GiEcGQIYj+EStT/Q3WToIGvk9Q3Vg690R8iNbm+7e1Sl6ksPadkYQp
	Er9UFGGQVzLUqwFuTWY31ImxhwoNNp7S9uy3eLSJp6bsoL9Th38v4bPYotWv3IDeNQNah9OzksV
	RAnJ4PMlWU6XqYOr8jbdiNma3Ev1wtjucUkuerdWTY4ZDTBb62l6yJXYR9CU1DiMMqgvdS0ant9
	zH5rwWZOp4fBvebkOLby6UI4YX8eGFsdYQUIoIGb3Z2Rh1rVYNGFMh9TpNm1Ub/82m9DKvDloXC
	Ov4+KvdDc0EgJiXRzgSAezgDRrR56qpbUOQyxXdn6qawivGwxCNJ3FveQ6zRe64EnKs1p1mhemX
	oTYrTP1c9USUuPxq4XQ4hPvT1fJq0nUzfSNkaT98FOtmN9J8KPtXC+jiBzrOLYQ0YSZhnpRilZ7
	z5NbAHApqGf6E7ahHxPb/nruWML0Z+w+mBUmNYSf9nGle8xEoe5fGcJM62jLhldfcnQGg1pjnxE
	eIALHn8ZOUYrqXBvJ1OrssAbKU=
X-Received: by 2002:a05:6000:471c:b0:4aa:874c:a1c7 with SMTP id
 ffacd0b85a97d-4f00def177emr9048151f8f.43.1798007098496; Tue, 22 Dec 2026
 22:24:58 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261222184840.1398032-1-pawandeep.oza@oss.qualcomm.com> <20261222184840.1398032-2-pawandeep.oza@oss.qualcomm.com>
In-Reply-To: <20261222184840.1398032-2-pawandeep.oza@oss.qualcomm.com>
From: Anup Patel <anup@brainfault.org>
Date: Wed, 23 Dec 2026 11:54:47 +0530
X-Gm-Features: Aa3M54q3JygRiZp3s8pW0VVywvVHeeTcjFHy8np4J5rCWIO9dFWNnEN77fIiOfA
Message-ID: <CAAhSdy3a4VxrgvdYFcFQgbRUjkY8Ew1T1wWx2k8uMUo+xot0_A@mail.gmail.com>
Subject: Re: [PATCH v2 2/3] lib: utils/mpxy: Make RPMI bridge message token
 increment atomic
To: Pawandeep Oza <pawandeep.oza@oss.qualcomm.com>
Cc: opensbi@lists.infradead.org, 
	Himanshu Chauhan <himanshu.chauhan@oss.qualcomm.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_222500_419386_7099B4F6 
X-CRM114-Status: GOOD (  17.61  )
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

T24gV2VkLCBEZWMgMjMsIDIwMjYgYXQgMTI6MTjigK9BTSBQYXdhbmRlZXAgT3phCjxwYXdhbmRl
ZXAub3phQG9zcy5xdWFsY29tbS5jb20+IHdyb3RlOgo+Cj4gRnJvbTogT3phIFBhd2FuZGVlcCA8
cGF3YW5kZWVwLm96YUBvc3MucXVhbGNvbW0uY29tPgo+Cj4gVGhlIE1QWFkgUlBNSSBicmlkZ2Ug
YXNzaWducyBhIHRva2VuIHRvIGV2ZXJ5IG1lc3NhZ2UgYSBzb3VyY2Ugc2VuZHMsCj4gdXNpbmcg
YSBmaWxlLXNjb3BlIGNvdW50ZXIgdGhhdCBpcyBpbmNyZW1lbnRlZCB3aXRoICIrK3Rva2VuIi4g
VGhlCj4gYnJpZGdlIGNhbiBiZSBlbnRlcmVkIGZyb20gc2V2ZXJhbCBoYXJ0cyBhdCB0aGUgc2Ft
ZSB0aW1lLCBhbmQgIisrdG9rZW4iCj4gaXMgYSBwbGFpbiBsb2FkL2FkZC9zdG9yZS4gVHdvIGhh
cnRzIGNhbiByZWFkIHRoZSBzYW1lIHZhbHVlLCBzbyB0d28KPiBtZXNzYWdlcyBjYW4gZ2V0IHRo
ZSBzYW1lIHRva2VuIGFuZCBvbmUgaW5jcmVtZW50IGlzIGxvc3QuCj4KPiBVc2UgYXRvbWljX3Jh
d19hZGRfcmV0dXJuIHNvIGVhY2ggY2FsbGVyIGdldHMgYSB1bmlxdWUgdmFsdWUgZnJvbSB0aGUK
PiBpbmNyZW1lbnQuCj4KPiBGaXhlczogYWY0MzIxNzMzMjc5ICgic2JpX3V0aWxzOiBtcHh5OiBB
ZGQgRkRULWJhc2VkIE1QWFkgUlBNSSBicmlkZ2UgZHJpdmVyIikKPiBTaWduZWQtb2ZmLWJ5OiBP
emEgUGF3YW5kZWVwIDxwYXdhbmRlZXAub3phQG9zcy5xdWFsY29tbS5jb20+Cj4gUmV2aWV3ZWQt
Ynk6IEhpbWFuc2h1IENoYXVoYW4gPGhpbWFuc2h1LmNoYXVoYW5Ab3NzLnF1YWxjb21tLmNvbT4K
CkxHVE0uCgpSZXZpZXdlZC1ieTogQW51cCBQYXRlbCA8YW51cEBicmFpbmZhdWx0Lm9yZz4KCkFw
cGxpZWQgdGhpcyBwYXRjaCB0byB0aGUgcmlzY3Yvb3BlbnNiaSByZXBvLgoKVGhhbmtzLApBbnVw
Cgo+IC0tLQo+ICBsaWIvdXRpbHMvbXB4eS9mZHRfbXB4eV9ycG1pX2JyaWRnZS5jIHwgNCArKy0t
Cj4gIDEgZmlsZSBjaGFuZ2VkLCAyIGluc2VydGlvbnMoKyksIDIgZGVsZXRpb25zKC0pCj4KPiBk
aWZmIC0tZ2l0IGEvbGliL3V0aWxzL21weHkvZmR0X21weHlfcnBtaV9icmlkZ2UuYyBiL2xpYi91
dGlscy9tcHh5L2ZkdF9tcHh5X3JwbWlfYnJpZGdlLmMKPiBpbmRleCA3MTdiYzA4Mi4uYWRhMTgw
MGEgMTAwNjQ0Cj4gLS0tIGEvbGliL3V0aWxzL21weHkvZmR0X21weHlfcnBtaV9icmlkZ2UuYwo+
ICsrKyBiL2xpYi91dGlscy9tcHh5L2ZkdF9tcHh5X3JwbWlfYnJpZGdlLmMKPiBAQCAtMjksNyAr
MjksNyBAQAo+ICAjZGVmaW5lIFNCSV9NUFhZX0JSSURHRV9QUk9QX0NIQU4gInJpc2N2LHNiaS1t
cHh5LWNoYW5uZWwtaWQiCj4KPiAgZXh0ZXJuIHN0cnVjdCBzYmlfcnBtaV9icmlkZ2Vfc3JjICpj
b25zdCBmZHRfbXB4eV9ycG1pX2JyaWRnZV9zb3VyY2VzW107Cj4gLXN0YXRpYyB1aW50MTZfdCB0
b2tlbiA9IDA7Cj4gK3N0YXRpYyB1aW50MzJfdCB0b2tlbiA9IDA7Cj4KPiAgc3RydWN0IG1weHlf
YnJpZGdlX2hhcnRfc2xvdCB7Cj4gICAgICAgICBpbnQgICAgICAgICAgICAgICAgICAgICAgICBh
Y3RpdmVfc291cmNlOwo+IEBAIC0zNjQsNyArMzY0LDcgQEAgc3RhdGljIGludCBicmlkZ2Vfc2Vu
ZF9tZXNzYWdlX3dpdGhfcmVzcG9uc2Uoc3RydWN0IHNiaV9tcHh5X2NoYW5uZWwgKmNoYW5uZWws
Cj4gICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIHNyYy0+aGVhZGVyLmRh
dGFsZW4gPQo+ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
IGNwdV90b19sZTE2KHNpemVvZihzcmMtPmhlYWRlcikpICsKPiAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICBtc2dfbGVuOwo+IC0gICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICBzcmMtPmhlYWRlci50b2tlbiA9IGNwdV90b19sZTE2KCsr
dG9rZW4pOwo+ICsgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBzcmMtPmhl
YWRlci50b2tlbiA9IGNwdV90b19sZTE2KCh1aW50MTZfdClhdG9taWNfcmF3X2FkZF9yZXR1cm4o
JnRva2VuLCAxKSk7Cj4KPiAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
YnJpZGdlX3NyY19jdHhfc2V0KHNyYywgbXNnYnVmLCBtc2dfbGVuLAo+ICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgcmVzcGJ1ZiwgcmVz
cF9idWZzaXplLAo+IC0tCj4gMi40My4wCj4KCi0tIApvcGVuc2JpIG1haWxpbmcgbGlzdApvcGVu
c2JpQGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1h
bi9saXN0aW5mby9vcGVuc2JpCg==
