Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85CA5606A324
	for <opensbi@archiver.kernel.org>; Wed, 16 Dec 2026 14:55:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SXIq35Kt;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=IWrptqIv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=2bSWyRSA6R0l1ZEXjToMnIqkXcTsTKu+GeBQ3FChQaM=; b=SXIq35KthZeMQnFv8TWbBEmTpu
	YEUZIxENfujYGj10aRgW43W3sXn/KAdx8ovnoDwepNOZknkIc55T38/L0KCo6FLuvurB+kRgu94Bz
	sADxqM/7sXcbPO/lUdzU6Y6wIqDkFCX5ppoKGTvmZkwxMy5O/i/rLCRvKrzj4UMWeU06QJLBdx06r
	NZIhPZhKdGML38OcElFXYnvNh2hiQIP02OkBGw0p1tyg50hyLEmOuY8RU3K5ohkGCDGgM8eVX4hbk
	Aoe0H/F0uOaKpkgPqPrE7fPKsGTrCBNEhyMRfwWxs4lwx35xLf0eLbU5NP/Dlt6OLITbQrvLGLhCq
	4ViLEgmg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdqPx-0000000E74z-1uLt;
	Wed, 16 Dec 2026 14:55:45 +0000
Received: from mail-wm1-x333.google.com ([2a00:1450:4864:20::333])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdqPu-0000000E73p-2aV1
	for opensbi@lists.infradead.org;
	Wed, 16 Dec 2026 14:55:44 +0000
Received: by mail-wm1-x333.google.com with SMTP id 5b1f17b1804b1-4bc1bb3e785so10810805e9.1
        for <opensbi@lists.infradead.org>; Wed, 16 Dec 2026 06:55:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797432941; cv=none;
        d=google.com; s=arc-20260327;
        b=cRUDMjYqyiiIMAVX9RILLYVPVDf12tmexXZZYglr+f2SOIbukcC93M915wamPtLQ/9
         z4bafNQzEXNlA/NX7+mGQcgoiubTLEgbhpWRQoAQyXGV0fkrYGQLoX+nIZ8qoD7RfO8C
         z3UVUZIcZO9FFM+ON8wrzo2HMDaV976yEu9Jg2be/7l67IryhsoMVMIuNLxsGjNyi4qY
         mKhP8LRtJ64d7TpA0r0ScBnSARMG6AxnOFrtHUpQep5k3v2Kb+9L6U6+z/wUmqyDzNYd
         UrJGQMyCT4vSvr9S5bqwXtok8jamAI0NQKBFr2xggGqE91I8kVAGdxqV01A3AJVJUQ5T
         bvvQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=DYzdqJ0Nc5Ep/uwNV61s4/8Sec6FamcomoCVLzFwID4=;
        fh=CvjFGfCeHfj8NtUO4kikALBl4A1UbbE8MAOVQXPkP2U=;
        b=J2K1A1ndNH8XQVwnS61VAuMVBkTCc6EW3qMihH3s6dLXoSg95ysWT1YK9rx7IcuoHA
         w15aW96xUgUqaYTw/CRrBU0F3aPoX9xzcweEbwhmqDk6912ZYmR88/2H5myVAMk34Y9D
         0JEYppL6GxlD4gmFwQ4hDQllVSJPFi6V2qOMjNs5yp3za+wv3AifxPngPJRAM69YpRUV
         9raCm6HCfVCQMIfcZot7kQCELWnkMWvQV5RegZiO1ra9KaRctn5AJqZBTzWnyMWZ3QEx
         AazCx57BBfJRxo/BSrN/oPT04zIvhfMQhn0dyOwC787ZfYwxgU3wI8ChtW+UwOkVLf3K
         Kf7Q==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1797432941; x=1798037741; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=DYzdqJ0Nc5Ep/uwNV61s4/8Sec6FamcomoCVLzFwID4=;
        b=IWrptqIvLzX6+/cRWULdy4lqTXLOMSDqfpOlnOA8plNNCUbP2SYeUHZG2WpXT62/b1
         rjNwrpPu5LWyPA6HmfdfVuR1OnlSjxjHUSqS+TFKJp+PyoxIavFzeAHWAjrMT8lBXOhl
         bRQPIU/erUKKKiejIIq3UbCqzKsQ/tcza2TR/i5zmO/qTJQvS9WK7ROkSw4jNtiBqmC7
         BNKtrWaVTNrAfu3sTx6j0iMcA98D1A9usRrnOSDDKrXZ9CrJwkvbjh+HE+48phjifkrN
         bSSUzZMjvMrYOl8/3stCCehf0nsxymSxNnK+luaMB+sNZyELrOQdXDseUvonYvRSKY1n
         4/0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797432941; x=1798037741;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DYzdqJ0Nc5Ep/uwNV61s4/8Sec6FamcomoCVLzFwID4=;
        b=nE4b+4HTAsFbT1yc1+Fa3KW+fa1Xp+o0WZJqYTnhCLFfuRoXX31kQWkHcRqwpsrjSN
         LVOZ1W5oq2WsNq7J0WdpECBZH2qkMRtWuVU6ZYymdRO+rB2tTBMTVPTyEAC+2ln3vj0O
         2d3UQWX7x0hqRPGxVvhm4cmZK9lRuRC8j4enHfcaCP3QoCadG8ajVusCYpwjPa+ymWER
         WwFJSesGeVpGCkGBHwMZYG7MsPb8jO05iKkIzBaT1KhIb4Wk4KJ8iJI0NAEGQGPQwZTZ
         Be1UUPZkSUM9Jxg22Sre45mv61gzhsg/6BQea8+zWVIHjcQrZxYav5IIKgeJU2Yir2hX
         D5oQ==
X-Gm-Message-State: AB4q+uGHQNrFkr2M9Rk7XYZmym2n8uyLB8s1su5nsJPZ7PP61o8YmnOw
	9XpFi+bIygserQHiODq7oCJVSHun4f5lcIBKFnSIMyF+R9QERL1rXEtHNGtxKgsvd2MMa0FOpbE
	16fCMhycmuWquYO98mXEp7KnfJj7kVvx7eiCHn417oWROp0s9bgE6ryM=
X-Gm-Gg: AZFdTZdtv0cFjWi2HuMR/DTGfAuUDzIzvmQKccml3Gf9PNiP5MMwbHoH3B4mE6ohOpP
	GdoZd6htbDyDitboFeqVZ4EKbCWBXCQpxVzP+iu6hhI/gzMy/fd9NnGfr/ZhHO57IXCm1uobT3j
	dvCtCAP1DZwpIiXxyRJayuANMAlSYbrrdy6b4xt470ZNJQ+VHqpBJe210jlircg0gUlcjBTq1ov
	Or5zAyRgEVWGNbDRZnd2O2wwsMDNrt+OGcLGZh67YkCiCoBFJj+TKHq79jCPP5gWCYCmIYXjpaG
	3lT6qmj9hB6cdlIrdWW90CwY8RrXl6C1INfSRIx0dY3dkqI9QOodDdbUgHz4exXwqGtbq5Bs4mH
	E0lOS54ybfSnFbV6+XUtIZZTd5aieeX1mV7x768S1Vg360Jc+WCniMtQGGyLkknv+slllVzwEXK
	c8VMf/Zj362rtXwgoK57rs0+fOfQh8KBH63tpqt9lGCO4Ihpc89S2+YuIxUQ8RjOJQfhl1EHOsN
	B5i
X-Received: by 2002:a05:600c:5254:b0:4bc:3a6a:9578 with SMTP id
 5b1f17b1804b1-4bd92f62cccmr58055185e9.33.1797432940581; Wed, 16 Dec 2026
 06:55:40 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20260827115833.50735-1-pengpeng@iscas.ac.cn>
In-Reply-To: <20260827115833.50735-1-pengpeng@iscas.ac.cn>
From: Anup Patel <anup@brainfault.org>
Date: Wed, 16 Dec 2026 20:25:28 +0530
X-Gm-Features: Aa3M54rEQqz_LFWPTsG-WES9GPRpFMhDltabDUTCxUwMHj_i89IoGP3UDkqyaIY
Message-ID: <CAAhSdy1CD_ASw2375e6aWOV+Y2=FptzWC5sVA=eW8pL0fWLAmQ@mail.gmail.com>
Subject: Re: [PATCH] lib: sbi: dbtr: validate complete shared memory range
To: Pengpeng Hou <pengpeng@iscas.ac.cn>
Cc: opensbi@lists.infradead.org, 
	Himanshu Chauhan <himanshu.chauhan@oss.qualcomm.com>, 
	Anup Patel <anup.patel@oss.qualcomm.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_065542_912415_C91FC5FF 
X-CRM114-Status: GOOD (  20.11  )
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
X-Spam-Status: No, score=-15.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVGh1LCBBdWcgMjcsIDIwMjYgYXQgNToyOOKAr1BNIFBlbmdwZW5nIEhvdSA8cGVuZ3BlbmdA
aXNjYXMuYWMuY24+IHdyb3RlOgo+Cj4gVGhlIERCVFIgc2hhcmVkIG1lbW9yeSBjb250YWlucyB0
b3RhbF90cmlncyBlbnRyaWVzLCBidXQgc2V0dXAgY3VycmVudGx5Cj4gY2hlY2tzIGRvbWFpbiBh
Y2Nlc3MgZm9yIG9ubHkgaXRzIGZpcnN0IGJ5dGUuICBBIHN1cGVydmlzb3IgY2FuIHBsYWNlIHRo
YXQKPiBiYXNlIG5lYXIgYSBkb21haW4gYm91bmRhcnkgc28gbGF0ZXIgZW50cmllcyBleHRlbmQg
aW50byBpbmFjY2Vzc2libGUgb3IKPiBNLW1vZGUtb25seSBtZW1vcnkuCj4KPiBWYWxpZGF0ZSB0
aGUgY29tcGxldGUgc3BlY2lmaWNhdGlvbi1kZWZpbmVkIHNoYXJlZC1tZW1vcnkgZXh0ZW50IHdp
dGgKPiBzYmlfZG9tYWluX2NoZWNrX2FkZHJfcmFuZ2UoKS4gIEFsc28gcmVqZWN0IGFuIGluc3Rh
bGwgY291bnQgcHJvaGliaXRlZCBieQo+IHRoZSBEQlRSIHNwZWNpZmljYXRpb24gYmVmb3JlIG1h
cHBpbmcgb3IgcmVhZGluZyB0aGF0IG1hbnkgZW50cmllcy4KPgo+IFRoaXMgcGF0Y2ggaW50ZW50
aW9uYWxseSBkb2VzIG5vdCBhbHRlciBzYmlfZGJ0cl9yZWFkX3RyaWcoKS4gIEl0cyBlcXVhbGl0
eQo+IHByZWRpY2F0ZSBmb2xsb3dzIHRoZSBjdXJyZW50IERCVFIgZXJyb3IgdGFibGUgZXZlbiB0
aG91Z2ggdGhlIHN1cnJvdW5kaW5nCj4gaGFsZi1vcGVuLXJhbmdlIHByb3NlIGlzIGluY29uc2lz
dGVudDsgdGhhdCBzcGVjaWZpY2F0aW9uIGlzc3VlIGlzIGEKPiBzZXBhcmF0ZSBkZWNpc2lvbi4K
Pgo+IEZpeGVzOiA5N2YyMzRmMTVjOTYgKCJsaWI6IHNiaTogSW50cm9kdWNlIHRoZSBTQkkgZGVi
dWcgdHJpZ2dlcnMgZXh0ZW5zaW9uIHN1cHBvcnQiKQo+Cj4gU2lnbmVkLW9mZi1ieTogUGVuZ3Bl
bmcgSG91IDxwZW5ncGVuZ0Bpc2Nhcy5hYy5jbj4KPiAtLS0KPiBCYXNlLWNvbW1pdDogNGU3OWZk
N2RlNTlmMWIyODk5MDkyYzFhODRjZTY4YzhlYmM2OGY5Mwo+Cj4gIGxpYi9zYmkvc2JpX2RidHIu
YyB8IDE0ICsrKysrKysrKysrLS0tCj4gIDEgZmlsZSBjaGFuZ2VkLCAxMSBpbnNlcnRpb25zKCsp
LCAzIGRlbGV0aW9ucygtKQo+Cj4gZGlmZiAtLWdpdCBhL2xpYi9zYmkvc2JpX2RidHIuYyBiL2xp
Yi9zYmkvc2JpX2RidHIuYwo+IGluZGV4IDAxMDQ3OTYuLjQxZDVlNmYgMTAwNjQ0Cj4gLS0tIGEv
bGliL3NiaS9zYmlfZGJ0ci5jCj4gKysrIGIvbGliL3NiaS9zYmlfZGJ0ci5jCj4gQEAgLTI2Myw2
ICsyNjMsNyBAQCBpbnQgc2JpX2RidHJfc2V0dXBfc2htZW0oY29uc3Qgc3RydWN0IHNiaV9kb21h
aW4gKmRvbSwgdW5zaWduZWQgbG9uZyBzbW9kZSwKPiAgICAgICAgICAgICAgICAgICAgICAgICAg
dW5zaWduZWQgbG9uZyBzaG1lbV9waHlzX2xvLAo+ICAgICAgICAgICAgICAgICAgICAgICAgICB1
bnNpZ25lZCBsb25nIHNobWVtX3BoeXNfaGkpCj4gIHsKPiArICAgICAgIHVuc2lnbmVkIGxvbmcg
c2htZW1fYWRkciwgc2htZW1fc2l6ZTsKPiAgICAgICAgIHN0cnVjdCBzYmlfZGJ0cl9oYXJ0X3Ry
aWdnZXJzX3N0YXRlICpoYXJ0X3N0YXRlOwo+Cj4gICAgICAgICBpZiAoZG9tICYmICFzYmlfZG9t
YWluX2lzX2Fzc2lnbmVkX2hhcnQoZG9tLCBjdXJyZW50X2hhcnRpbmRleCgpKSkgewo+IEBAIC0z
MDQsOSArMzA1LDEzIEBAIGludCBzYmlfZGJ0cl9zZXR1cF9zaG1lbShjb25zdCBzdHJ1Y3Qgc2Jp
X2RvbWFpbiAqZG9tLCB1bnNpZ25lZCBsb25nIHNtb2RlLAo+ICAgICAgICAgaWYgKHNobWVtX3Bo
eXNfaGkpCj4gICAgICAgICAgICAgICAgIHJldHVybiBTQklfRUlOVkFMSURfQUREUjsKPgo+IC0g
ICAgICAgaWYgKGRvbSAmJiAhc2JpX2RvbWFpbl9jaGVja19hZGRyKGRvbSwKPiAtICAgICAgICAg
ICAgICAgICBEQlRSX1NITUVNX01BS0VfUEhZUyhzaG1lbV9waHlzX2hpLCBzaG1lbV9waHlzX2xv
KSwgc21vZGUsCj4gLSAgICAgICAgICAgICAgICAgU0JJX0RPTUFJTl9SRUFEIHwgU0JJX0RPTUFJ
Tl9XUklURSkpCj4gKyAgICAgICBzaG1lbV9hZGRyID0gREJUUl9TSE1FTV9NQUtFX1BIWVMoc2ht
ZW1fcGh5c19oaSwgc2htZW1fcGh5c19sbyk7Cj4gKyAgICAgICBzaG1lbV9zaXplID0gaGFydF9z
dGF0ZS0+dG90YWxfdHJpZ3MgKgo+ICsgICAgICAgICAgICAgICAgICAgIHNpemVvZih1bmlvbiBz
YmlfZGJ0cl9zaG1lbV9lbnRyeSk7Cj4gKyAgICAgICBpZiAoZG9tICYmICFzYmlfZG9tYWluX2No
ZWNrX2FkZHJfcmFuZ2UoZG9tLCBzaG1lbV9hZGRyLCBzaG1lbV9zaXplLAo+ICsgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIHNtb2RlLAo+ICsgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIFNCSV9ET01BSU5fUkVBRCB8Cj4g
KyAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgU0JJX0RPTUFJ
Tl9XUklURSkpCj4gICAgICAgICAgICAgICAgIHJldHVybiBTQklfRVJSX0lOVkFMSURfQUREUkVT
UzsKPgo+ICAgICAgICAgaGFydF9zdGF0ZS0+c2htZW0ucGh5c19sbyA9IHNobWVtX3BoeXNfbG87
Cj4gQEAgLTYxOSw2ICs2MjQsOSBAQCBpbnQgc2JpX2RidHJfaW5zdGFsbF90cmlnKHVuc2lnbmVk
IGxvbmcgc21vZGUsCj4gICAgICAgICBpZiAoc2JpX2RidHJfc2htZW1fZGlzYWJsZWQoaHMpKQo+
ICAgICAgICAgICAgICAgICByZXR1cm4gU0JJX0VSUl9OT19TSE1FTTsKPgo+ICsgICAgICAgaWYg
KHRyaWdfY291bnQgPj0gaHMtPnRvdGFsX3RyaWdzKQo+ICsgICAgICAgICAgICAgICByZXR1cm4g
U0JJX0VSUl9CQURfUkFOR0U7Cj4gKwoKVGhpcyBpcyBhbHJlYWR5IGZpeGVkIGJ5IHNvbWUgb3Ro
ZXIgcGF0Y2guCgo+ICAgICAgICAgc2htZW1fYmFzZSA9IGhhcnRfc2htZW1fYmFzZShocyk7Cj4g
ICAgICAgICBzYmlfaGFydF9wcm90ZWN0aW9uX21hcF9yYW5nZSgodW5zaWduZWQgbG9uZylzaG1l
bV9iYXNlLAo+ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgdHJpZ19jb3Vu
dCAqIHNpemVvZigqZW50cnkpKTsKPiAtLQo+IDIuNTAuMSAoQXBwbGUgR2l0LTE1NSkKPgo+Cj4g
LS0KPiBvcGVuc2JpIG1haWxpbmcgbGlzdAo+IG9wZW5zYmlAbGlzdHMuaW5mcmFkZWFkLm9yZwo+
IGh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vb3BlbnNiaQoKSSB0
b3RhbGx5IG1pc3NlZCBIaW1hbnNodSdzIHJldmlld2VkLWJ5IG9uIHRoaXMgb25lIGFuZCBJCnRo
b3VnaHQgdGhpcyB3YXMgYWJhbmRvbmVkLgoKQXBwbGllZCB0aGlzIHBhdGNoIHRvIHRoZSByaXNj
di9vcGVuc2JpIHJlcG8uCgpUaGFua3MsCkFudXAKCi0tIApvcGVuc2JpIG1haWxpbmcgbGlzdApv
cGVuc2JpQGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFp
bG1hbi9saXN0aW5mby9vcGVuc2JpCg==
