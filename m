Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C81A606A31A
	for <opensbi@archiver.kernel.org>; Tue, 22 Dec 2026 12:03:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Hv6dDdji;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=FGI7ZE9a
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=irPJ0JS5Tc0XWwYlVNm5c+bKVCeBzEZQpJVHnr5KnYY=; b=Hv6dDdjiCb/8wSFQRfk31Uj4sX
	0V4uNy3sdTFBI2Dcnpy8LZ8ctba1pGp5lvr+8W1dBszVoKXwIPdM5aR87pTL9Ak2hN32zUxSozNWY
	R1p5YO2L5RHDSuAQ7Pqqis4reOgqWin0y03nwHiJupju751MKECey++P9et44AAAmKc89zYnkF9i7
	Y9DXgYMY40PNu6hmH0QZHY2X+4wx9706QXoI8jmBBrvsc6E3QOxiI/eVdoIsY5a79auUXQmOGTHm/
	8t25KEA6a+Kk2cjVu2TDWueosLGBaGOACeYHNLZ0PTC4ernszD5oEGm4zcd+ZdtBqLG3iF3dJvkA6
	kWi3qvhw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfyaK-0000000AaxY-0NOH;
	Tue, 22 Dec 2026 12:03:16 +0000
Received: from mail-wr1-x435.google.com ([2a00:1450:4864:20::435])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfyaH-0000000AawT-1TxX
	for opensbi@lists.infradead.org;
	Tue, 22 Dec 2026 12:03:14 +0000
Received: by mail-wr1-x435.google.com with SMTP id ffacd0b85a97d-4ef23c94113so742222f8f.1
        for <opensbi@lists.infradead.org>; Tue, 22 Dec 2026 04:03:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797940991; cv=none;
        d=google.com; s=arc-20260327;
        b=iJj4Imr93wlAd+jaZ3612EydoqaixN2jp1nSbXwh2vSCT6hAE8aDjSxrSre+uRn9JZ
         QCKi5vxxQMTbPrudgz+rnST67sUQi9zauIEIFp5g03GVPBUvefrC9Y6JTGcEkyRBeYg6
         yYf1HotcCUzFP5Rr2gJlgReJAcAt0cCCQnwrZBcs8jqgDnrEupWnsLRUReZpZj5KOHOy
         4jXmkQTQHJNScx7+ZnC9FOf/qhYJV8nwUSb4xnAOw1N8+Sx9GjxtVI2y8+NrvJQ500zl
         p6lHx7nkNRWLFTtl8T4H9ooqiXRcgk54ZCmhdjgmqk2udxYkF22tbjh+xB9ApMboubCe
         3oIw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=mVpb8umPjQSoroYbF0x4QNFKq18wfrdNlf3XJt3kOHA=;
        fh=KrYJhzZvIgXYjgi9IqeDq7QDVTAAX0EvLn/l70df43w=;
        b=EViDvvVMHP+w83r4am/WmlGnyGoxUnwJu98hSewp0dLbuJq/vM6N8dUs2d7PLzoAjG
         NIGtEzEWb/EhXQp9xAq5OakksTm+c8Wg82p+/8ivHNxFMbR2En84khumgPK6jCgLkelq
         1v9IPvFcMlZfVx95cagj5F43hXIXRG8rBl8JorpYW8wNlD5zF4QzabkuSE8u/TA7JCJ4
         kZXDxNEq92K+qPyybspmygYWDwNKrr59Zvm+igNa/3oUEkFNatoca1eXOrnvvpNw4EIk
         NPZvpuZ8FRQVi+5RTuHdTmDxlpRsTMLIM6jK3WNAMXY3Espgs98iYktzwRru3oiVtAW/
         qjug==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1797940991; x=1798545791; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mVpb8umPjQSoroYbF0x4QNFKq18wfrdNlf3XJt3kOHA=;
        b=FGI7ZE9ah+qtavDezIX2Cnp7k7+qWfDGrs2wyAoAfv0Dq03pSJhN8ShO5qlmFHau8i
         8hn0FSjykKgVGn9al3gBty+Z4uZgEyxNa/4qSf2IULIAz6O8IeZeFfw4RlSo+Ptwu9pp
         9qk9CklE8wGYRTC6ZHGpq9oDvcSgppHT28JptTYdGzSP6n9g/HfntKF2mabF62pYTIj4
         v51UfbpDUBvazGXVbxYdZU83ZyzimkarT4WQb1NsudkMFD0nI4CzyzUlm/6IBDxQFMH0
         CgGdPT93OyzLg2ekMlx3c+nbxutciJZrymGA2GAmMyIu1Eu6y6TQK6NPzgFGcX1RonLT
         494w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797940991; x=1798545791;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mVpb8umPjQSoroYbF0x4QNFKq18wfrdNlf3XJt3kOHA=;
        b=cZX2NYhR6ArFCVAclhF8FjI+ZO3jTyNWw4NnvPUDjsSR7K3heR4GhNmESRI+QO5CXB
         T+tbaAwG0/cgrpfffmfsDRcRHd0BoA5VsAA5eAimICM5BqCLhrl7ZF1ZtfsoNlP4pPNs
         5VvJ6rcJUkg/k3h9MfYV7YrLSlswrqhYlVS6aZexrjkDmG4yu6/THo3sSUOCCS9W/uPV
         UCwozI1GoyEgpeDA/llCGU1sVBZ1I77Q6XgCAYSxIXhGnPppWziixbi02pECq+IO36Vg
         RCvplQNSb1OI/+4Rpv8u64OlmocI3HPUbGJQnqMy2UEYI57DiRO25Ox+FPL/rRG2sRdJ
         gHkg==
X-Gm-Message-State: AB4q+uFZBfoGJYzYduTkAvAQE8drB0MICeLTCr0b6pFYs9Je+Tt62JMd
	3K4rtGJTveo+rXQG5geh8dbOy0qs9POyquMR7Op8EHppRfH0Z0B1ukeSxv2pmMhbezLGtAULgO1
	eIVa49irXoXwpUWd5/KK+BNrryv6ifoBf2acZP3LLRkLTXh0Lnq75bMs=
X-Gm-Gg: AZFdTZcqEFs5XAql3dEuoOfstilMjRt1tic8a7eOOtlBMRhs+OTKx3MDa6lQtlj3kV2
	eN7plYRjEXWoOGveryTEna/4iQ4by/3uVJgTq3BPzSLez6I4xCjelkJdpeXmlJUsYlBP1OHfxz6
	/d2kcRLFHvCwcMidgCmJVyPNadrsjJbPtMB8b4m3Ygv9Kths6Q8Accd3mlEib8bdfq5ZlJPoeAU
	CHaGUetq4a5nlvKdddPOqQ8sKTno6WANOinfmkz35XBkjTY/zuai5efBQS+ym8SXXCpI+ZP3QlH
	00FAwiCRPt8tMcr/V3VtzkbubW3gzDhGRp1rDTo8aEUUXlcHlUwduwceV7cU93arKYVZv6bpOHn
	QeOUJWKEGbGkAFKlTA9EJxlE+AsZ03+IfFU4PUUCgzjJxGp5xgusXNMZzFBqmmsPTJhZfPwFc/F
	hmUrVmQz5hxcLeTnJ9BXrGwBzuuWSsATLT2tfPVjoSxP3uFhDvCYM0lfOWEWFgl9qfa9quAObA2
	d3g
X-Received: by 2002:a05:600c:4349:b0:4bc:231a:e655 with SMTP id
 5b1f17b1804b1-4bdcce55d84mr41948055e9.5.1797940990943; Tue, 22 Dec 2026
 04:03:10 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261222001222.466434-1-pawandeep.oza@oss.qualcomm.com>
In-Reply-To: <20261222001222.466434-1-pawandeep.oza@oss.qualcomm.com>
From: Anup Patel <anup@brainfault.org>
Date: Tue, 22 Dec 2026 17:32:59 +0530
X-Gm-Features: Aa3M54r9u8wzPZE5YxeilAUGrd4MRdFzWyesUB_jCasBBnMDFhNBkhMyOtZ22g4
Message-ID: <CAAhSdy0Fs_emY1yf5Wtgw454UDG2rfO8A_BRX8FWbdfVyL7QFw@mail.gmail.com>
Subject: Re: [PATCH 1/2] lib: utils/mpxy: Make RPMI bridge message token
 increment atomic
To: Pawandeep Oza <pawandeep.oza@oss.qualcomm.com>
Cc: opensbi@lists.infradead.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_040313_417749_EF45EDD8 
X-CRM114-Status: GOOD (  17.84  )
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
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVHVlLCBEZWMgMjIsIDIwMjYgYXQgNTo0MuKAr0FNIFBhd2FuZGVlcCBPemEKPHBhd2FuZGVl
cC5vemFAb3NzLnF1YWxjb21tLmNvbT4gd3JvdGU6Cj4KPiBGcm9tOiBPemEgUGF3YW5kZWVwIDxw
YXdhbmRlZXAub3phQG9zcy5xdWFsY29tbS5jb20+Cj4KPiBUaGUgTVBYWSBSUE1JIGJyaWRnZSBh
c3NpZ25zIGEgdG9rZW4gdG8gZXZlcnkgbWVzc2FnZSBhIHNvdXJjZSBzZW5kcywKPiB1c2luZyBh
IGZpbGUtc2NvcGUgY291bnRlciB0aGF0IGlzIGluY3JlbWVudGVkIHdpdGggIisrdG9rZW4iLiBU
aGUKPiBicmlkZ2UgY2FuIGJlIGVudGVyZWQgZnJvbSBzZXZlcmFsIGhhcnRzIGF0IHRoZSBzYW1l
IHRpbWUsIGFuZCAiKyt0b2tlbiIKPiBpcyBhIHBsYWluIGxvYWQvYWRkL3N0b3JlLiBUd28gaGFy
dHMgY2FuIHJlYWQgdGhlIHNhbWUgdmFsdWUsIHNvIHR3bwo+IG1lc3NhZ2VzIGNhbiBnZXQgdGhl
IHNhbWUgdG9rZW4gYW5kIG9uZSBpbmNyZW1lbnQgaXMgbG9zdC4KPgo+IFVzZSBfX2F0b21pY19h
ZGRfZmV0Y2goKSBzbyBlYWNoIGNhbGxlciBnZXRzIGEgdW5pcXVlIHZhbHVlIGZyb20gdGhlCgpJ
bnRyb2R1Y2UgYXRvbWljX3Jhd19hZGRfcmV0dXJuKCkgaW4gcmlzY3ZfYXRvbWljLmggYW5kIHVz
ZSBpdCBvdmVyIGhlcmUuCgo+IGluY3JlbWVudC4gUmVsYXhlZCBvcmRlcmluZyBpcyBlbm91Z2gg
YmVjYXVzZSBvbmx5IHVuaXF1ZW5lc3MgaXMgbmVlZGVkLAo+IG5vdCBvcmRlcmluZyBhZ2FpbnN0
IG90aGVyIG1lbW9yeSBhY2Nlc3Nlcy4KPgoKTWlzc2luZyBGaXhlcyB0YWcgb3ZlciBoZXJlLgoK
PiBTaWduZWQtb2ZmLWJ5OiBPemEgUGF3YW5kZWVwIDxwYXdhbmRlZXAub3phQG9zcy5xdWFsY29t
bS5jb20+Cj4gLS0tCj4gIGxpYi91dGlscy9tcHh5L2ZkdF9tcHh5X3JwbWlfYnJpZGdlLmMgfCA1
ICsrKy0tCj4gIDEgZmlsZSBjaGFuZ2VkLCAzIGluc2VydGlvbnMoKyksIDIgZGVsZXRpb25zKC0p
Cj4KPiBkaWZmIC0tZ2l0IGEvbGliL3V0aWxzL21weHkvZmR0X21weHlfcnBtaV9icmlkZ2UuYyBi
L2xpYi91dGlscy9tcHh5L2ZkdF9tcHh5X3JwbWlfYnJpZGdlLmMKPiBpbmRleCA3MTdiYzA4Mi4u
ODM2ZDg1OGEgMTAwNjQ0Cj4gLS0tIGEvbGliL3V0aWxzL21weHkvZmR0X21weHlfcnBtaV9icmlk
Z2UuYwo+ICsrKyBiL2xpYi91dGlscy9tcHh5L2ZkdF9tcHh5X3JwbWlfYnJpZGdlLmMKPiBAQCAt
MjksNyArMjksNyBAQAo+ICAjZGVmaW5lIFNCSV9NUFhZX0JSSURHRV9QUk9QX0NIQU4gInJpc2N2
LHNiaS1tcHh5LWNoYW5uZWwtaWQiCj4KPiAgZXh0ZXJuIHN0cnVjdCBzYmlfcnBtaV9icmlkZ2Vf
c3JjICpjb25zdCBmZHRfbXB4eV9ycG1pX2JyaWRnZV9zb3VyY2VzW107Cj4gLXN0YXRpYyB1aW50
MTZfdCB0b2tlbiA9IDA7Cj4gK3N0YXRpYyB1aW50MzJfdCB0b2tlbiA9IDA7Cj4KPiAgc3RydWN0
IG1weHlfYnJpZGdlX2hhcnRfc2xvdCB7Cj4gICAgICAgICBpbnQgICAgICAgICAgICAgICAgICAg
ICAgICBhY3RpdmVfc291cmNlOwo+IEBAIC0zNjQsNyArMzY0LDggQEAgc3RhdGljIGludCBicmlk
Z2Vfc2VuZF9tZXNzYWdlX3dpdGhfcmVzcG9uc2Uoc3RydWN0IHNiaV9tcHh5X2NoYW5uZWwgKmNo
YW5uZWwsCj4gICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIHNyYy0+aGVh
ZGVyLmRhdGFsZW4gPQo+ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgIGNwdV90b19sZTE2KHNpemVvZihzcmMtPmhlYWRlcikpICsKPiAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBtc2dfbGVuOwo+IC0gICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICBzcmMtPmhlYWRlci50b2tlbiA9IGNwdV90b19s
ZTE2KCsrdG9rZW4pOwo+ICsgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBz
cmMtPmhlYWRlci50b2tlbiA9IGNwdV90b19sZTE2KCh1aW50MTZfdCkKPiArICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIChfX2F0b21pY19hZGRf
ZmV0Y2goJnRva2VuLCAxLCBfX0FUT01JQ19SRUxBWEVEKSkpOwo+Cj4gICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgIGJyaWRnZV9zcmNfY3R4X3NldChzcmMsIG1zZ2J1Ziwg
bXNnX2xlbiwKPiAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgIHJlc3BidWYsIHJlc3BfYnVmc2l6ZSwKPiAtLQo+IDIuNDMuMAo+CgpSZWdh
cmRzLApBbnVwCgotLSAKb3BlbnNiaSBtYWlsaW5nIGxpc3QKb3BlbnNiaUBsaXN0cy5pbmZyYWRl
YWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vb3BlbnNi
aQo=
