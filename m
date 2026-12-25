Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 392CF606A691
	for <opensbi@archiver.kernel.org>; Fri, 25 Dec 2026 11:10:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UDCfjEMN;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=SoatDmFT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=uzOGxe1bQhLv/LHDQSlQBCmp9IvXlHN/HZe+X6G1tIo=; b=UDCfjEMNxtL6f6XCHhLITky9Je
	A9OOcwfmuPPLScKx9xREu5yxYTLeDqoFQ8r8dPUeC62ODtvGs8tg1ansArkTSKN4+eMxoKDgaApqf
	ee95W+WXJaOB1/iWUNnbR4gI1+Z/vcUNW+/lbynjaoQ7TpwsXo5YSp4JJ47+oVTN1SuepMIgJJaxQ
	JcIIkl9UxnjbVdjUh9h9lxtFm5Tn4hDiv+3COQMPKVpz9U0OxZXzs8npLJTvKlu2zF3hUMFod9u2z
	pU84SowmYqLYCH0e/xaF80TWUZHvY3jI5zpZ9lvZnmDvwq1PJPHZuwoo4L8RExKUUHNTTexiYA5qj
	HOiNNFew==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xh3BO-0000000GHAT-3mrj;
	Fri, 25 Dec 2026 11:09:58 +0000
Received: from mail-wr1-x42d.google.com ([2a00:1450:4864:20::42d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xh3BL-0000000GH80-10iP
	for opensbi@lists.infradead.org;
	Fri, 25 Dec 2026 11:09:56 +0000
Received: by mail-wr1-x42d.google.com with SMTP id ffacd0b85a97d-4efc9afdbe8so2182459f8f.1
        for <opensbi@lists.infradead.org>; Fri, 25 Dec 2026 03:09:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798196993; cv=none;
        d=google.com; s=arc-20260327;
        b=coQa4sNsuK8s7kfzrSbO9g9xOxy0SDMnyYKDWkFkPxGC+QDf1WOMgRN7kmTf1x/QWX
         CJS/DKyTyA/pfX8o6lGyqS4iqU57S7CYCyY1ZnCsELTWM8NWfoQuyPLRraE6W8nlCsPu
         JIbHVBkW4JTCdzELktixgbvZRVadMkB53B4+dXzKKnzLMeedNR801ELwVonTpEhvMveF
         egX6NbJcGAcNE0c4J5ww64ETruFws4/99iZOYXYRc+ZIrypLZ75AxxgUQvw/bUOMFDaS
         s4eAZ+ywp5ceiVMsgvfLaIe/0+ZgeIHtUGom/LywTzHAJkZc77ychfZQbbPE11dPW1ok
         QLuA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=5C1oZjC9rFLC6BjnkPqt1ypokpVkgF5QZwISF8xcJ8M=;
        fh=v+pJtCwJNi25dvCTaWP6Ht3jLwkygL1HTn59hwIJBb8=;
        b=jDiNcc+vSQLkQG8hwjGlrlG+BcduD53ov1Qipx8WLxSbwgZfRz3cBbioPnRAiFqBTI
         PpzupA+hJpfTnhL7kqOmuJLybvtk3hIL6+kSap4cf4CW5/ZJOmiwo29g6dpOHUyq7I0o
         PgPgd6Dx39gXxuZMLd/E8WZxtJ+yIBymw5kq2Oz5bCVZd5nFzJKXOTjpv61xluw+RS3/
         bnfXPr6W2H1iyLgWuHbA0wJxJ0izQTaIaL5HYSckK10IFKpG15YPdOEL4LDdNyO5d0Zf
         0vmz731qvy3kjQkTc7POy5MpwNF4XZNGNSxIOZ2JRHYAGIzqweD4BQ+2hp0Fqf4dsBFk
         WIHA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1798196993; x=1798801793; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5C1oZjC9rFLC6BjnkPqt1ypokpVkgF5QZwISF8xcJ8M=;
        b=SoatDmFTKDuoijT8Rf26yvhHSfnEpgdo8ivs1fpLcKn4BK4UCvcqtfluuIXl+co1Dl
         2wFTk8/TqQDkNU70cpBYhwPjXo1Xy9cEooNKSpw73E5812qTiFYDGOo1R1IMMFiFaqUV
         RKnuWOCQK9MA9fzOo2Yyzn2DQpk/BJQyRS+u3HYFN+hZl9phDGmiWdCuOoAWIkAcjAEW
         gLkIYnfTgwpW7pv/445cEC94ckGF70xFnRVf/A6mj0sr3Ce8cjWv0tpWJ6EDabEr7mw3
         QWJhLvyyXGnzllU8+Vk9ZJ81p6sk68EVFkQJQcmySUzR6r6eV2jo8Wty0rBnIqdFTai7
         6qDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798196993; x=1798801793;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5C1oZjC9rFLC6BjnkPqt1ypokpVkgF5QZwISF8xcJ8M=;
        b=POUi49+mMXWEC+Y40tkV0AF9rfjqHyjUBSMYOTyXIjK6lZiyJHrT+zjGlHcc73xFVt
         zIWxBgU2vwBS/BgVkSoq4NROQCVfB64WunuQjCCBd5B+cVcOaZq2VccwayznDg8eOpfc
         0CsRa9hq20Pmzwz0aaLGzF0c2wBYFm4RrIb0cnm3SRBTv9xYmXrfj5atcwXREuDVVdnY
         zwi9svPN1luVF167AzXPa3mLZhqmSNuK7A0o34CKpXqmxgotf9poAdVXTcsmDFuvua4R
         cbzlJ29klh8bszG6cOhIXhrBYPYhqEdYIIXD0nQ5GA7kPWb+31GLR9FavHKuvnsJGP1b
         /DHg==
X-Gm-Message-State: AB4q+uFc8dq1acASy67Gr3qyKIhX4EUQf+RbaFmGqt8xpOHJjEyGFXHC
	XmjZAU48r19li7K8hWyS4XKBburWoKRA+q0FHL7WPxoD9L3R0k2unw8r2zzoiB8tGmXkpONZqNE
	O30xfIHcJqBWuEf3t1yGSx79ThuSa0LhxRzd8X90gSKgv5JrB5Pwc4yI=
X-Gm-Gg: AZFdTZdYKsiMt0+QnsFOa4ithnCi4B3KD9Ooi+yefqVAvoSXVpL5uXdDN3v3XjcCjUK
	NZrkzUIxXrMHIx2KL+p9duMgHoe/RgBz1fM9SvEOfJ1FrVHYlSo1MgeShoiQOaIfZG64vwNEJGP
	zIv5VD6Hus3mehzm8I3L9nsLSqtFhSQq9Djosx1/i422vT/shKH1joNct8s378w4+eWR97tUhlf
	0L2JpBriKd5lLnBQ1V6kUi6tKfz03Gfuac+VOuOX3Ifdn+kjWYLTua1oJKJsy7hFkddR5qmM8Bp
	HrxOXlXeIiPKOyxRnsyHiTOFVJwVv36g1IZWpyFNib4aTyNINGD+YRwVZ37+ADrUK1/8+oVt6t0
	ql33o5EMw6ipuEsL/cOQ+gkETrl28uQFi5Da9byc/mnTzEfTqeW2yvBsvvU1BeF1ytjBIyNWefO
	/r6O9ygPFnl9mTInPXA/w1d7Oc71L5l9Tk0DnzGO6J/fuw5rGgM5qBse9Vx4m7B/AHiCNrFopgS
	3KKMjaeC14824cmLdN5kipiHQ==
X-Received: by 2002:a05:6000:601:b0:4f1:57c9:5b59 with SMTP id
 ffacd0b85a97d-4f157c95e1fmr2547905f8f.51.1798196993342; Fri, 25 Dec 2026
 03:09:53 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261213-dr1v90-non-cacheable-wip-v2-0-76fa0bb1b4b7@zohomail.com> <20261213-dr1v90-non-cacheable-wip-v2-5-76fa0bb1b4b7@zohomail.com>
In-Reply-To: <20261213-dr1v90-non-cacheable-wip-v2-5-76fa0bb1b4b7@zohomail.com>
From: Anup Patel <anup@brainfault.org>
Date: Fri, 25 Dec 2026 16:39:40 +0530
X-Gm-Features: Aa3M54r-duYMEfbg84CZVLvIrGMiJrX1QwLWZOSDJ5vsz3O22Ac0x3xQhXHbfxE
Message-ID: <CAAhSdy1FhozQRvuGbngRScdusO2fLkeqULVRorrRZHTcAt2hSA@mail.gmail.com>
Subject: Re: [PATCH v2 5/5] platform: generic: anlogic: Add DR1V90 support
To: Zhuxu Ran <zhuxu_ran@zohomail.com>
Cc: opensbi@lists.infradead.org, Junhui Liu <junhui.liu@pigmoral.tech>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261225_030955_343673_18C08D24 
X-CRM114-Status: GOOD (  22.18  )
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

T24gU3VuLCBEZWMgMTMsIDIwMjYgYXQgMTI6MTDigK9QTSBaaHV4dSBSYW4gPHpodXh1X3JhbkB6
b2hvbWFpbC5jb20+IHdyb3RlOgo+Cj4gU2VsZWN0IHRoZSBBQ0xJTlQgY2xvY2sgc291cmNlIGFu
ZCBsaW1pdCBQTVAgdXNhZ2UgdG8gZWlnaHQgZW50cmllcy4KPiBDb25maWd1cmUgbm9uLWNhY2hl
YWJsZSBETUEgcG9vbHMsIGVuYWJsZSBjYWNoZXMsIGFuZCBhbGxvdyBTLW1vZGUKPiBjYWNoZSBt
YWludGVuYW5jZS4KPgo+IFNpZ25lZC1vZmYtYnk6IFpodXh1IFJhbiA8emh1eHVfcmFuQHpvaG9t
YWlsLmNvbT4KCkxHVE0uCgpSZXZpZXdlZC1ieTogQW51cCBQYXRlbCA8YW51cEBicmFpbmZhdWx0
Lm9yZz4KClJlZ2FyZHMsCkFudXAKCgo+IC0tLQo+ICBwbGF0Zm9ybS9nZW5lcmljL0tjb25maWcg
ICAgICAgICAgICB8ICA1ICsrCj4gIHBsYXRmb3JtL2dlbmVyaWMvYW5sb2dpYy9kcjF2OTAuYyAg
IHwgOTcgKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKwo+ICBwbGF0Zm9ybS9n
ZW5lcmljL2FubG9naWMvb2JqZWN0cy5tayB8ICA4ICsrKwo+ICBwbGF0Zm9ybS9nZW5lcmljL2Nv
bmZpZ3MvZGVmY29uZmlnICB8ICAxICsKPiAgNCBmaWxlcyBjaGFuZ2VkLCAxMTEgaW5zZXJ0aW9u
cygrKQo+Cj4gZGlmZiAtLWdpdCBhL3BsYXRmb3JtL2dlbmVyaWMvS2NvbmZpZyBiL3BsYXRmb3Jt
L2dlbmVyaWMvS2NvbmZpZwo+IGluZGV4IDZmMDQwMDM0Li4yYzJhNTRmMyAxMDA2NDQKPiAtLS0g
YS9wbGF0Zm9ybS9nZW5lcmljL0tjb25maWcKPiArKysgYi9wbGF0Zm9ybS9nZW5lcmljL0tjb25m
aWcKPiBAQCAtNDcsNiArNDcsMTEgQEAgY29uZmlnIFBMQVRGT1JNX0FOREVTX1FJTEFJCj4gICAg
ICAgICBzZWxlY3QgQU5ERVNfU0JJCj4gICAgICAgICBkZWZhdWx0IG4KPgo+ICtjb25maWcgUExB
VEZPUk1fQU5MT0dJQ19EUjFWOTAKPiArICAgICAgIGJvb2wgIkFubG9naWMgRFIxVjkwIHN1cHBv
cnQiCj4gKyAgICAgICBzZWxlY3QgTlVDTEVJX1BNQQo+ICsgICAgICAgZGVmYXVsdCBuCj4gKwo+
ICBjb25maWcgUExBVEZPUk1fRVNXSU5fRUlDNzcwWAo+ICAgICAgICAgYm9vbCAiRVNXSU4gRUlD
NzcwWCBzdXBwb3J0Igo+ICAgICAgICAgZGVmYXVsdCBuCj4gZGlmZiAtLWdpdCBhL3BsYXRmb3Jt
L2dlbmVyaWMvYW5sb2dpYy9kcjF2OTAuYyBiL3BsYXRmb3JtL2dlbmVyaWMvYW5sb2dpYy9kcjF2
OTAuYwo+IG5ldyBmaWxlIG1vZGUgMTAwNjQ0Cj4gaW5kZXggMDAwMDAwMDAuLjNmYjAwMzM1Cj4g
LS0tIC9kZXYvbnVsbAo+ICsrKyBiL3BsYXRmb3JtL2dlbmVyaWMvYW5sb2dpYy9kcjF2OTAuYwo+
IEBAIC0wLDAgKzEsOTcgQEAKPiArLyoKPiArICogU1BEWC1MaWNlbnNlLUlkZW50aWZpZXI6IEJT
RC0yLUNsYXVzZQo+ICsgKgo+ICsgKiBDb3B5cmlnaHQgKGMpIDIwMjYgWmh1eHUgUmFuIDx6aHV4
dV9yYW5Aem9ob21haWwuY29tPgo+ICsgKi8KPiArCj4gKyNpbmNsdWRlIDxudWNsZWkvbnVjbGVp
Lmg+Cj4gKyNpbmNsdWRlIDxudWNsZWkvbnVjbGVpX3BtYS5oPgo+ICsjaW5jbHVkZSA8cGxhdGZv
cm1fb3ZlcnJpZGUuaD4KPiArI2luY2x1ZGUgPHNiaS9yaXNjdl9hc20uaD4KPiArI2luY2x1ZGUg
PHNiaS9yaXNjdl9pby5oPgo+ICsjaW5jbHVkZSA8c2JpL3NiaV9kb21haW4uaD4KPiArI2luY2x1
ZGUgPHNiaV91dGlscy9mZHQvZmR0X2hlbHBlci5oPgo+ICsjaW5jbHVkZSA8c2JpX3V0aWxzL3Rp
bWVyL2ZkdF90aW1lci5oPgo+ICsKPiArI2RlZmluZSBDQ01fU1VFTl9FTkFCTEUgICAgICAgICAo
Q0NNX1NVRU5fU0VOIHwgQ0NNX1NVRU5fU0lOVkVOIHwgICAgICAgICAgICAgXAo+ICsgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICBDQ01fU1VFTl9TSU5WTEVOIHwgQ0NNX1NVRU5fU1dC
QUxMRU4pCj4gKyNkZWZpbmUgTUNBQ0hFX0NUTF9FTkFCTEUgICAgICAgKE1DQUNIRV9DVExfSUNf
RU4gfCBNQ0FDSEVfQ1RMX0lDX1BGX0VOIHwgICAgIFwKPiArICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgTUNBQ0hFX0NUTF9JQ19DQU5DRUxfRU4gfCBNQ0FDSEVfQ1RMX0RDX0VOKQo+
ICsKPiArI2RlZmluZSBEUjFWOTBfTUFUVFJJX0NPVU5UICAgICAyCj4gKwo+ICsjZGVmaW5lIFRJ
TUVSX0FERFIgICAgICAgICAgICAgIDB4NjgwMzAwMDAKPiArCj4gKyNkZWZpbmUgVElNRVJfTVRJ
TUVDVExfT0ZGU0VUICAgMHhmZjgKPiArI2RlZmluZSBUSU1FUl9NVElNRUNUTF9DTEtTUkMgICBC
SVQoMikKPiArCj4gKyNkZWZpbmUgVElNRVJfTU1PREVfU0laRSAgICAgICAgMHhkMDAwCj4gKyNk
ZWZpbmUgVElNRVJfTU1PREVfQUxJR04gICAgICAgMHgxMDAwCj4gKwo+ICtzdGF0aWMgaW50IGRy
MXY5MF90aW1lcl9pbml0KHZvaWQpCj4gK3sKPiArICAgICAgIHZvaWQgKm10aW1lY3RsID0gKHZv
aWQgKikoVElNRVJfQUREUiArIFRJTUVSX01USU1FQ1RMX09GRlNFVCk7Cj4gKyAgICAgICBpbnQg
cmM7Cj4gKwo+ICsgICAgICAgLyogU2VsZWN0IGNvcmVfYW9uX2NsayB0byBtYXRjaCB0aGUgRFQg
dGltZWJhc2UtZnJlcXVlbmN5ICovCj4gKyAgICAgICB3cml0ZWwocmVhZGwobXRpbWVjdGwpIHwg
VElNRVJfTVRJTUVDVExfQ0xLU1JDLCBtdGltZWN0bCk7Cj4gKwo+ICsgICAgICAgcmMgPSBmZHRf
dGltZXJfaW5pdCgpOwo+ICsgICAgICAgaWYgKHJjKQo+ICsgICAgICAgICAgICAgICByZXR1cm4g
cmM7Cj4gKwo+ICsgICAgICAgLyogTWVyZ2UgVGltZXIgTS1tb2RlIHJlZ2lvbnMgdG8gc2F2ZSBQ
TVAgZW50cmllcyAqLwo+ICsgICAgICAgcmV0dXJuIHNiaV9kb21haW5fcm9vdF9hZGRfbWVtcmFu
Z2UoVElNRVJfQUREUiwgVElNRVJfTU1PREVfU0laRSwKPiArICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgIFRJTUVSX01NT0RFX0FMSUdOLAo+ICsgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgU0JJX0RPTUFJTl9NRU1SRUdJT05fTU1JTyB8
Cj4gKyAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBTQklfRE9NQUlO
X01FTVJFR0lPTl9NX1JFQURBQkxFIHwKPiArICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgIFNCSV9ET01BSU5fTUVNUkVHSU9OX01fV1JJVEFCTEUpOwo+ICt9Cj4gKwo+
ICtzdGF0aWMgaW50IGRyMXY5MF9lYXJseV9pbml0KGJvb2wgY29sZF9ib290KQo+ICt7Cj4gKyAg
ICAgICBpbnQgcmM7Cj4gKwo+ICsgICAgICAgcmMgPSBnZW5lcmljX2Vhcmx5X2luaXQoY29sZF9i
b290KTsKPiArICAgICAgIGlmIChyYykKPiArICAgICAgICAgICAgICAgcmV0dXJuIHJjOwo+ICsK
PiArICAgICAgIGlmICghY29sZF9ib290KQo+ICsgICAgICAgICAgICAgICByZXR1cm4gMDsKPiAr
Cj4gKyAgICAgICAvKiBDb25maWd1cmUgbm9uLWNhY2hlYWJsZSBETUEgcmVnaW9ucyBiZWZvcmUg
ZW5hYmxpbmcgY2FjaGUgKi8KPiArICAgICAgIHJjID0gbnVjbGVpX3BtYV9zZXR1cF9kbWFfZnJv
bV9mZHQoZmR0X2dldF9hZGRyZXNzKCksCj4gKyAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgIERSMVY5MF9NQVRUUklfQ09VTlQpOwo+ICsgICAgICAgaWYgKHJjKQo+ICsg
ICAgICAgICAgICAgICByZXR1cm4gcmM7Cj4gKwo+ICsgICAgICAgY3NyX3NldChDU1JfTUNBQ0hF
X0NUTCwgTUNBQ0hFX0NUTF9FTkFCTEUpOwo+ICsgICAgICAgY3NyX3dyaXRlKENTUl9DQ01fU1VF
TiwgQ0NNX1NVRU5fRU5BQkxFKTsKPiArCj4gKyAgICAgICByZXR1cm4gMDsKPiArfQo+ICsKPiAr
c3RhdGljIGJvb2wgZHIxdjkwX3NpbmdsZV9md19yZWdpb24odm9pZCkKPiArewo+ICsgICAgICAg
cmV0dXJuIHRydWU7Cj4gK30KPiArCj4gK3N0YXRpYyBpbnQgZHIxdjkwX3BsYXRmb3JtX2luaXQo
Y29uc3Qgdm9pZCAqZmR0LCBpbnQgbm9kZW9mZiwKPiArICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgIGNvbnN0IHN0cnVjdCBmZHRfbWF0Y2ggKm1hdGNoKQo+ICt7Cj4gKyAgICAgICBnZW5l
cmljX3BsYXRmb3JtX29wcy5lYXJseV9pbml0ID0gZHIxdjkwX2Vhcmx5X2luaXQ7Cj4gKyAgICAg
ICBnZW5lcmljX3BsYXRmb3JtX29wcy50aW1lcl9pbml0ID0gZHIxdjkwX3RpbWVyX2luaXQ7Cj4g
KyAgICAgICBnZW5lcmljX3BsYXRmb3JtX29wcy5zaW5nbGVfZndfcmVnaW9uID0gZHIxdjkwX3Np
bmdsZV9md19yZWdpb247Cj4gKwo+ICsgICAgICAgcmV0dXJuIDA7Cj4gK30KPiArCj4gK3N0YXRp
YyBjb25zdCBzdHJ1Y3QgZmR0X21hdGNoIGFubG9naWNfZHIxdjkwX21hdGNoW10gPSB7Cj4gKyAg
ICAgICB7IC5jb21wYXRpYmxlID0gImFubG9naWMsZHIxdjkwIiB9LAo+ICsgICAgICAgeyAvKiBz
ZW50aW5lbCAqLyB9LAo+ICt9Owo+ICsKPiArY29uc3Qgc3RydWN0IGZkdF9kcml2ZXIgYW5sb2dp
Y19kcjF2OTAgPSB7Cj4gKyAgICAgICAubWF0Y2hfdGFibGUgICAgPSBhbmxvZ2ljX2RyMXY5MF9t
YXRjaCwKPiArICAgICAgIC5pbml0ICAgICAgICAgICA9IGRyMXY5MF9wbGF0Zm9ybV9pbml0LAo+
ICt9Owo+IGRpZmYgLS1naXQgYS9wbGF0Zm9ybS9nZW5lcmljL2FubG9naWMvb2JqZWN0cy5tayBi
L3BsYXRmb3JtL2dlbmVyaWMvYW5sb2dpYy9vYmplY3RzLm1rCj4gbmV3IGZpbGUgbW9kZSAxMDA2
NDQKPiBpbmRleCAwMDAwMDAwMC4uMjNiNWRhODQKPiAtLS0gL2Rldi9udWxsCj4gKysrIGIvcGxh
dGZvcm0vZ2VuZXJpYy9hbmxvZ2ljL29iamVjdHMubWsKPiBAQCAtMCwwICsxLDggQEAKPiArIwo+
ICsjIFNQRFgtTGljZW5zZS1JZGVudGlmaWVyOiBCU0QtMi1DbGF1c2UKPiArIwo+ICsjIENvcHly
aWdodCAoYykgMjAyNiBaaHV4dSBSYW4gPHpodXh1X3JhbkB6b2hvbWFpbC5jb20+Cj4gKyMKPiAr
Cj4gK2NhcnJheS1wbGF0Zm9ybV9vdmVycmlkZV9tb2R1bGVzLSQoQ09ORklHX1BMQVRGT1JNX0FO
TE9HSUNfRFIxVjkwKSArPSBhbmxvZ2ljX2RyMXY5MAo+ICtwbGF0Zm9ybS1vYmpzLSQoQ09ORklH
X1BMQVRGT1JNX0FOTE9HSUNfRFIxVjkwKSArPSBhbmxvZ2ljL2RyMXY5MC5vCj4gZGlmZiAtLWdp
dCBhL3BsYXRmb3JtL2dlbmVyaWMvY29uZmlncy9kZWZjb25maWcgYi9wbGF0Zm9ybS9nZW5lcmlj
L2NvbmZpZ3MvZGVmY29uZmlnCj4gaW5kZXggNzUwYWQ1YTkuLmQ2ZTgzMmU5IDEwMDY0NAo+IC0t
LSBhL3BsYXRmb3JtL2dlbmVyaWMvY29uZmlncy9kZWZjb25maWcKPiArKysgYi9wbGF0Zm9ybS9n
ZW5lcmljL2NvbmZpZ3MvZGVmY29uZmlnCj4gQEAgLTEsNiArMSw3IEBACj4gIENPTkZJR19QTEFU
Rk9STV9BTExXSU5ORVJfRDE9eQo+ICBDT05GSUdfUExBVEZPUk1fQU5ERVNfQUUzNTA9eQo+ICBD
T05GSUdfUExBVEZPUk1fQU5ERVNfUUlMQUk9eQo+ICtDT05GSUdfUExBVEZPUk1fQU5MT0dJQ19E
UjFWOTA9eQo+ICBDT05GSUdfUExBVEZPUk1fRVNXSU5fRUlDNzcwWD15Cj4gIENPTkZJR19QTEFU
Rk9STV9NRVRBTk9JQV9NVDI4MjQ9eQo+ICBDT05GSUdfUExBVEZPUk1fT1BFTkhXR1JPVVBfQVJJ
QU5FPXkKPgo+IC0tCj4gMi41Ni4xCj4KPgo+IC0tCj4gb3BlbnNiaSBtYWlsaW5nIGxpc3QKPiBv
cGVuc2JpQGxpc3RzLmluZnJhZGVhZC5vcmcKPiBodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9t
YWlsbWFuL2xpc3RpbmZvL29wZW5zYmkKCi0tIApvcGVuc2JpIG1haWxpbmcgbGlzdApvcGVuc2Jp
QGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9s
aXN0aW5mby9vcGVuc2JpCg==
