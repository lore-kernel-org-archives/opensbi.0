Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FED9606A31A
	for <opensbi@archiver.kernel.org>; Wed, 23 Dec 2026 06:25:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jvZVOMZu;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=RShxwoM2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=WA3hMJNJziLcLuGuOOL7Vv1S1bhShyVf009a97JpGQ4=; b=jvZVOMZuSmMz21ASmw48xbRgPO
	ouPKEtZ9e2Kd1Xntx+ohaxni8zpqAxb+P25n99vuQTOs9DhL+AeZSvyJWPCHXy3IEaVpR1PaHPSeh
	p+gFAG+MPeXc7xffzabKsUoL1cYQ3UKioZe7Z9a0sd5511t3/szK0kD4CNgn9cYFhfgi2caVEHaxM
	KLR41MkMsSO27ASTF1gmpsZ/BluZTmdNgNCYf9lzOMhfd4fsHlvRyHMlvpKnguMoj/wWxDItZJ2fi
	COtP4efk+yUnP/FTpt6HXfyeL0YwonAMWNf2ln5ezNUig/SrwjdEnXumnlz73s6EADjCCpjEyoIz8
	D3OqP+lw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgFmw-0000000Ca5d-2kCX;
	Wed, 23 Dec 2026 06:25:26 +0000
Received: from mail-wr1-x434.google.com ([2a00:1450:4864:20::434])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgFmu-0000000Ca4w-0dls
	for opensbi@lists.infradead.org;
	Wed, 23 Dec 2026 06:25:25 +0000
Received: by mail-wr1-x434.google.com with SMTP id ffacd0b85a97d-4ef523ef9aeso1380829f8f.1
        for <opensbi@lists.infradead.org>; Tue, 22 Dec 2026 22:25:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798007122; cv=none;
        d=google.com; s=arc-20260327;
        b=DxNmUkDmXy0PDgdcGxcgvr1VXPNWyfChGAjwyAw2746O14bU7M5M+KWYBvIPPn+se2
         L8barXwzJ64upWx4vHx02MqHYVn/Bt0HwqoCzJypZMJlkTx67VzKdUoiaK/8vOJkFHme
         ISuaSK4qjPz5U66H27rQGtANE1vU4YPGR95YL17olsNZ8A8eeYhfE0VrEFjC5jSRvRLD
         j0VYZxat0JoA/rYDIUV54H0hdtaxQhWVgvgIXLj/TOkjWdZbZJ8xHrxeUVTk8c5d8rKl
         1ik5PxW3UItYsfCUrep9Bd8iRQq2ymSQoWM114X7oF8rlccp2MqPPu6Z8jwFcxGd7d2T
         HycQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=X6qiKdhDdMKr3OEixKJhmYKNRPtz1e3llSk7QVmzTzk=;
        fh=CTb5PP/LVOD6abSfoQM2NyBGAxm8Yl5fwV56sD8hlmg=;
        b=D9yS/xrvaVQCa3DlHgA71OSY9EzRYJs/eYkSqo2cZNyh06ZimMJ7B28SfLaiV0LNzl
         DazHFDuZHjrx1te4+v3DpToMYczImdw/I5uE1mFFBLtaodLM3Fx6bw6ZfjF5OcwdZrKt
         mSrxexkC/CuiDW+r1RibhtTnfknY4/7aVd6SuUT0YkEVm2LF8DfsHDb50IqMH4igjDAQ
         mb4VsXn2sKhwDQulQPLypcP62nFicR7IucI8BozvKuVB6hUYedvjJo6y6XfqWpn8GY+0
         8PKDgZKc3UwjJgKx+Y6NNygDyVJqz0NR5DM2buv/AZHAyLxnn6/uqAHnPjfMt7SY58yA
         09Bw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1798007122; x=1798611922; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=X6qiKdhDdMKr3OEixKJhmYKNRPtz1e3llSk7QVmzTzk=;
        b=RShxwoM2ywqB70xgceYp6FWslm+thszI/xqckQp5K1whoxHWIYQqCzLvTHWW2F8v7g
         n3l8v49cdLqmyLbgboceOEZUyMWFXR6iuy8ucxrTV5O1UEtPuLjqtot7MkGvqot4fAJb
         hGxU43dSZ+lADYpyOSPesOIYvgvwmxmjgmwk8eK0AwOsVaarKbkeMr1rXh4iH1N/IEKF
         0SYCE8AFD2KBbvvsLmLoxwjFt9nOWMK5MGEMz7JA5vDi+Cq8yjS+G2GRQIE+f7qt+OGy
         doYqdYd+SWzADe4HRrbQI4a+3czspoANLdQGJze2d9J9VkqmUIyA7Xx64mMwUN9ZZaCa
         u2fA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798007122; x=1798611922;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=X6qiKdhDdMKr3OEixKJhmYKNRPtz1e3llSk7QVmzTzk=;
        b=BSoHeGTJB3uL8Iq0D1TfvZob0DXdAeAzqR2rmjp7o4c0kBXHGDmwi/Xz7rcUS1JT7K
         jz6CrJFjxWMov+3YJ7ZeTy2HVh2U78OMsM+z9Gnj/WbjaAFRCGBJ5rQjMQDzImb3l1ew
         7/uCQHaz8Tuzdo06IqQYR3iGdiYlL60inO/2or8o//Wm76FsgN25nFJOj1npsFL1V+L4
         nwVYK39/AjpaiFv14WbwxpQM7MrM3F4a/4dg4Mfan6D0k9vZY4PYUbaiXZ+fZMXFYpIe
         JpQPFnvO6SWsx/RRSu4CvNbwJebwosTwsyl38S1k8OFmuCZjIljeGpTtbfF/+OwMBrBV
         0TxA==
X-Gm-Message-State: AB4q+uEmgbpbH6y61QYhPGuEsmoL7FFTroAeT21xK4PsaHkyW+6fcT+h
	kw6LtuU1Z04AlwvUxa+ZyTmvno6xHSLhp19mlTTHSz7HLwirCVBgsdWpouKrCzmTFGSCjA3JDo1
	d4kWxZGvPeXYwuSinYQRMnA0+BlO1fMUlhCBr0cTa9Q==
X-Gm-Gg: AZFdTZdakCHYbyF3AxJurBDt7Ejdojbl8Kksh3WMrBDPfeh32OgfqqFxwHdUSOi6XZi
	7D6t6UuY8HK4mHfh9pFnqnmR8xn83o+MRU8bRPr8GH3DsYxKoKgK+LDG9B8BZ7RJWY1p+RrwQ2g
	MlqTY6IRvg3PXnYBS2B3n4yU7kdX1Et356NgH/mBdzzjoCZH2LMyk+5IS48qAu8NXVaJTnJPuKw
	4BM3pAHHqHeflCMXRVwM4kgHLtCKZo3+4JqYA9GZIbOoN6naj3nXh1Clb//wWggAqHE70DekDMO
	64s9+/hDZ7hAsjfd7ycu6WIj9g16b4sCS9MEPp9oH8AvSnf8ba9x2wFoYc1QBaRYhG7LUY5NyKJ
	kEaGEGCt85UZ33DQQhr/0+C5n4/ce6XkycuafEcPqifMiODgkpjZsXXQZhErSP3HtJeqAQBwTdo
	SC3xElKbP/ljQOLpeI8RTTFoZWCfHoJ3onNnMg2MXDmAlx5OhyeeFoWmGJOkwnoAMiPI0jbmQnH
	Jftt/iBxVisJNP+l920iwO7z0s=
X-Received: by 2002:a05:6000:41d1:b0:4ef:df7b:223e with SMTP id
 ffacd0b85a97d-4f00e1d6275mr8208929f8f.48.1798007122162; Tue, 22 Dec 2026
 22:25:22 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261222184840.1398032-1-pawandeep.oza@oss.qualcomm.com> <20261222184840.1398032-3-pawandeep.oza@oss.qualcomm.com>
In-Reply-To: <20261222184840.1398032-3-pawandeep.oza@oss.qualcomm.com>
From: Anup Patel <anup@brainfault.org>
Date: Wed, 23 Dec 2026 11:55:10 +0530
X-Gm-Features: Aa3M54oYxO6e6GW3ZpnAgBXq_mCa79KqCq0zTq6S_JnG0i-n4bqs7rwSMaA1xfg
Message-ID: <CAAhSdy0JfJWp6CYmo=hXzoeBr+ke7C+_mjdd9uScOhBb+3SqRA@mail.gmail.com>
Subject: Re: [PATCH v2 3/3] lib: utils/mpxy: Remove unused domain field and
 tidy RPMI bridge code
To: Pawandeep Oza <pawandeep.oza@oss.qualcomm.com>
Cc: opensbi@lists.infradead.org, 
	Himanshu Chauhan <himanshu.chauhan@oss.qualcomm.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_222524_222312_28D93F6F 
X-CRM114-Status: GOOD (  20.01  )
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
cGF3YW5kZWVwLm96YUBvc3MucXVhbGNvbW0uY29tPgo+Cj4gQ2xlYW4gdXAgdGhlIE1QWFkgUlBN
SSBicmlkZ2Ugd2l0aCBubyBmdW5jdGlvbmFsIGNoYW5nZS4KPgo+IFJlbW92ZSB0aGUgImRvbWFp
biIgbWVtYmVyIG9mIHN0cnVjdCBicmlkZ2VfcnBtaV9lbmRwb2ludC4gSXQgd2FzIG9ubHkKPiB3
cml0dGVuIGluIGJyaWRnZV9ycG1pX3NldHVwX2dyb3VwKCkgYW5kIG5ldmVyIHJlYWQsIGJlY2F1
c2UgdGhlIG93bmluZwo+IGRvbWFpbiBpcyBhbHJlYWR5IHRyYWNrZWQgaW4gdGhlIHNvdXJjZS9k
ZXN0aW5hdGlvbiBlbmRwb2ludAo+IChlcC5kb20pLiBEcm9wIHRoZSBzdG9yZSBhbmQgdGhlIG5v
dy11bm5lZWRlZCAiKHZvaWQpY2hhbiIgc3RhdGVtZW50Cj4gaW4gYnJpZGdlX3JwbWlfc2V0dXBf
Z3JvdXAoKS4KPgo+IEFsc28gZml4IGNvc21ldGljIGlzc3VlczogcmVtb3ZlIGEgc3RyYXkgZXh0
cmEgc2VtaWNvbG9uIGFmdGVyIHRoZQo+IGhlYWRlciBtZW1iZXIgaW4gc3RydWN0IG1weHlfYnJp
ZGdlX3NyY19jdHgsIGFuZCBub3JtYWxpemUgdGhlCj4gYWxpZ25tZW50IG9mIGFjdGl2ZV9zb3Vy
Y2UgaW4gc3RydWN0IG1weHlfYnJpZGdlX2hhcnRfc2xvdC4KPgo+IEZpeGVzOiBhZjQzMjE3MzMy
NzkgKCJzYmlfdXRpbHM6IG1weHk6IEFkZCBGRFQtYmFzZWQgTVBYWSBSUE1JIGJyaWRnZSBkcml2
ZXIiKQo+IFNpZ25lZC1vZmYtYnk6IE96YSBQYXdhbmRlZXAgPHBhd2FuZGVlcC5vemFAb3NzLnF1
YWxjb21tLmNvbT4KPiBSZXZpZXdlZC1ieTogSGltYW5zaHUgQ2hhdWhhbiA8aGltYW5zaHUuY2hh
dWhhbkBvc3MucXVhbGNvbW0uY29tPgoKTEdUTS4KClJldmlld2VkLWJ5OiBBbnVwIFBhdGVsIDxh
bnVwQGJyYWluZmF1bHQub3JnPgoKQXBwbGllZCB0aGlzIHBhdGNoIHRvIHRoZSByaXNjdi9vcGVu
c2JpIHJlcG8uCgpUaGFua3MsCkFudXAKCj4gLS0tCj4gIGluY2x1ZGUvc2JpX3V0aWxzL21weHkv
ZmR0X21weHlfYnJpZGdlLmggfCAyICstCj4gIGxpYi91dGlscy9tcHh5L2ZkdF9tcHh5X3JwbWlf
YnJpZGdlLmMgICAgfCA4ICstLS0tLS0tCj4gIDIgZmlsZXMgY2hhbmdlZCwgMiBpbnNlcnRpb25z
KCspLCA4IGRlbGV0aW9ucygtKQo+Cj4gZGlmZiAtLWdpdCBhL2luY2x1ZGUvc2JpX3V0aWxzL21w
eHkvZmR0X21weHlfYnJpZGdlLmggYi9pbmNsdWRlL3NiaV91dGlscy9tcHh5L2ZkdF9tcHh5X2Jy
aWRnZS5oCj4gaW5kZXggYzg2ZmI2YWUuLjkxY2IzMDQ1IDEwMDY0NAo+IC0tLSBhL2luY2x1ZGUv
c2JpX3V0aWxzL21weHkvZmR0X21weHlfYnJpZGdlLmgKPiArKysgYi9pbmNsdWRlL3NiaV91dGls
cy9tcHh5L2ZkdF9tcHh5X2JyaWRnZS5oCj4gQEAgLTI4LDcgKzI4LDcgQEAgc3RydWN0IG1weHlf
YnJpZGdlX2RzdF9jdHggewo+ICB9Owo+Cj4gIHN0cnVjdCBtcHh5X2JyaWRnZV9zcmNfY3R4IHsK
PiAtICAgICAgIHN0cnVjdCBycG1pX21lc3NhZ2VfaGVhZGVyIGhlYWRlcjs7Cj4gKyAgICAgICBz
dHJ1Y3QgcnBtaV9tZXNzYWdlX2hlYWRlciBoZWFkZXI7Cj4gICAgICAgICBib29sIG9jY3VwaWVk
Owo+ICAgICAgICAgYm9vbCByZXRyaWV2ZWQ7Cj4gICAgICAgICBib29sIGNvbXBsZXRlZDsKPiBk
aWZmIC0tZ2l0IGEvbGliL3V0aWxzL21weHkvZmR0X21weHlfcnBtaV9icmlkZ2UuYyBiL2xpYi91
dGlscy9tcHh5L2ZkdF9tcHh5X3JwbWlfYnJpZGdlLmMKPiBpbmRleCBhZGExODAwYS4uNWUzMTM2
ZmQgMTAwNjQ0Cj4gLS0tIGEvbGliL3V0aWxzL21weHkvZmR0X21weHlfcnBtaV9icmlkZ2UuYwo+
ICsrKyBiL2xpYi91dGlscy9tcHh5L2ZkdF9tcHh5X3JwbWlfYnJpZGdlLmMKPiBAQCAtMzIsNyAr
MzIsNyBAQCBleHRlcm4gc3RydWN0IHNiaV9ycG1pX2JyaWRnZV9zcmMgKmNvbnN0IGZkdF9tcHh5
X3JwbWlfYnJpZGdlX3NvdXJjZXNbXTsKPiAgc3RhdGljIHVpbnQzMl90IHRva2VuID0gMDsKPgo+
ICBzdHJ1Y3QgbXB4eV9icmlkZ2VfaGFydF9zbG90IHsKPiAtICAgICAgIGludCAgICAgICAgICAg
ICAgICAgICAgICAgIGFjdGl2ZV9zb3VyY2U7Cj4gKyAgICAgICBpbnQgYWN0aXZlX3NvdXJjZTsK
PiAgICAgICAgIHN0cnVjdCBtcHh5X2JyaWRnZV9zcmNfY3R4ICpzcmNfY3R4Owo+ICAgICAgICAg
c3RydWN0IG1weHlfYnJpZGdlX2RzdF9jdHggIGRzdF9yZXNwOwo+ICB9Owo+IEBAIC00NSw3ICs0
NSw2IEBAIHN0cnVjdCBtcHh5X2JyaWRnZV9zbG90X3N0b3JlIHsKPiAgc3RydWN0IGJyaWRnZV9y
cG1pX2VuZHBvaW50IHsKPiAgICAgICAgIHN0cnVjdCBtcHh5X3JwbWlfZGF0YSBycG1pX2RhdGE7
Cj4gICAgICAgICBzdHJ1Y3QgbXB4eV9icmlkZ2UgKmJyaWRnZTsKPiAtICAgICAgIHN0cnVjdCBz
YmlfZG9tYWluICpkb21haW47Cj4gICAgICAgICBzdHJ1Y3Qgc2JpX21weHlfY2hhbm5lbCAqY2hh
bm5lbDsKPiAgfTsKPgo+IEBAIC00NjcsMTQgKzQ2NiwxMCBAQCBzdGF0aWMgaW50IGJyaWRnZV9y
cG1pX3NldHVwX2dyb3VwKHZvaWQgKipjb250ZXh0LAo+ICAgICAgICAgc3RydWN0IGJyaWRnZV9y
cG1pX2VuZHBvaW50ICplcDsKPiAgICAgICAgIGludCByZXQgPSBTQklfT0s7Cj4KPiAtICAgICAg
ICh2b2lkKWNoYW47Cj4gLQo+ICAgICAgICAgaWYgKCFjb250ZXh0IHx8ICFkb20gfHwgIWRhdGEp
Cj4gICAgICAgICAgICAgICAgIHJldHVybiBTQklfRUlOVkFMOwo+Cj4gICAgICAgICBlcCA9IGNv
bnRhaW5lcl9vZihkYXRhLCBzdHJ1Y3QgYnJpZGdlX3JwbWlfZW5kcG9pbnQsIHJwbWlfZGF0YSk7
Cj4gLQo+IC0gICAgICAgZXAtPmRvbWFpbiA9IGRvbTsKPiAgICAgICAgICpjb250ZXh0ID0gZXA7
Cj4gICAgICAgICByZXR1cm4gcmV0Owo+ICB9Cj4gQEAgLTUzMCw3ICs1MjUsNiBAQCBzdGF0aWMg
aW50IGJyaWRnZV9yZWdpc3Rlcl9kZXN0aW5hdGlvbihzdHJ1Y3QgbXB4eV9icmlkZ2UgKmJyLAo+
ICAgICAgICAgZXAgICAgICAgICAgICAgPSAmYnItPmRzdC5lcC5ycG1pX2VuZHBvaW50Owo+ICAg
ICAgICAgZXAtPnJwbWlfZGF0YSAgPSBicmlkZ2VfZHN0X3JwbWlfZGF0YV90ZW1wbGF0ZTsKPiAg
ICAgICAgIGVwLT5icmlkZ2UgICAgID0gYnI7Cj4gLSAgICAgICBlcC0+ZG9tYWluICAgICA9IGRv
bTsKPgo+ICAgICAgICAgYnJpZGdlX2luaXRfaW50ZXJuYWxfY2hhbm5lbCgmYnItPmRzdC5lcC5j
aCwgZG9tLAo+ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBici0+ZHN0LmVw
LmNoYW5uZWxfaWQpOwo+IC0tCj4gMi40My4wCj4KCi0tIApvcGVuc2JpIG1haWxpbmcgbGlzdApv
cGVuc2JpQGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFp
bG1hbi9saXN0aW5mby9vcGVuc2JpCg==
