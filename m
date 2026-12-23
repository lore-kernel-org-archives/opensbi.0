Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAA64606A31F
	for <opensbi@archiver.kernel.org>; Wed, 23 Dec 2026 12:15:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qVY6XHLc;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=UkRxUxS0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=kjG5ldFEmIOm8ruuZQ6tFPAVyae7qJjnDSgkfQzOuOU=; b=qVY6XHLc561N987sV+hBvpv4yT
	4mqGFmo+1feEZ+o+yYGuY08uYMCRAmwbahtCJjEYWwPjtq17IJwbZXhBFjOV1ZCNRwp4dDU+zkyvI
	jGeJXhb7RlpAe2uwzVo8P0lQWsPhhBcB/EkaopyzTgierGc8pFtKSLfNNicXNetGWC/2MxRR3QW0b
	+xU8PLQQ7/RDp11WH64JV0OdYREsUStPYM8jfbmjVRQtSIjvtf+NaQ4ayrU58r/SCbT1IIQXIcmst
	SHDnjFBe9Id6occJjg/3AG8+HCoGnqIdHvEw3T8C1ttShGUt/kFe7mgwi9BgcbXbPRA14Z04fc2TZ
	OkMPC/sw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLFn-0000000D7YB-3F65;
	Wed, 23 Dec 2026 12:15:35 +0000
Received: from mail-wr1-x42d.google.com ([2a00:1450:4864:20::42d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLFl-0000000D7X6-2Vvs
	for opensbi@lists.infradead.org;
	Wed, 23 Dec 2026 12:15:35 +0000
Received: by mail-wr1-x42d.google.com with SMTP id ffacd0b85a97d-4efee1d20d1so964743f8f.2
        for <opensbi@lists.infradead.org>; Wed, 23 Dec 2026 04:15:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798028131; cv=none;
        d=google.com; s=arc-20260327;
        b=iZY3Tl6MhK3/bWyT+NqqpSxMDK6GI4NhZZkcWv+jR5okxf0MpUPiKKDLFaPJ2p9a9l
         v7lMhAjNBf3Svnmq4mgC/3RJCtoX3yM2ZTUmvRbJCyZRt6iZmHxdX1TDplKKoVmZhcC0
         Sgss7X1jOchCkzUDAifIkj0iVaGCbuEBS5eNxFsvgsK9YH+9kpiHLkf144AZm11ugANo
         3omAoBNyIjYAURMTUJ5SXs7ykZnQ+3o6pOviMBVDsiqilkzo7WySiMOQEbMEy/hzJzuf
         2wnXR4ku+Vnv5QEmeWhRAT6rQnw8AKAkmufriQqzM3yETPUFSBWmspt/XTzQ369aNdAC
         zoAw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Z1MzXDienwUsFNNS6nTlb+1LSoN8KYrUeDTvrEjceU4=;
        fh=0zT0KIhzoSwcNHB1qjkFnm3a0fIlWkoMaRsX5JMO/sA=;
        b=fAj7aC4FRYpi+4ksHItmX2D0xDKZ8Esl29BQ+xH2EODNf+x503/2yYGsNr54rDY38/
         xre9NQti7Voq8ddubP35S3Nhhn20lFAJpr1JAN4Zjxjrka9dqqkemwJcXg/tK27NxUD3
         j86dX61sTZMdctYONLpL1urF4iyEgEyGWpAuDaQiDNQzDlfJf3q40McN2sAA8Yr5Jymk
         ow/BX/yjgDkAb8xwNgAM4gxZym1/Ztr5wVbXHlbFsxzfpxTg0uTzodY2T4z49c8RpDhg
         PbdqRyIhf+ru0gdA0yHX0hykwIsoAJ/9wCNPYB8bUI6UIf1pAcy79rWFQ3avgGYPLX92
         kgvQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1798028131; x=1798632931; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Z1MzXDienwUsFNNS6nTlb+1LSoN8KYrUeDTvrEjceU4=;
        b=UkRxUxS0i6Ox+tv0COIYrUPJAdZsW2ie14DoDD24+BclFeUZgLq0KBfurmz0hd0ju6
         ku02mkQIBxVn4oAEO/YrE7xQEBPC373sL0Z0lwS69qpo1D39d5w3GAPZy0OMSdUGmCNr
         APQj0yEHGFNB5ap66ZwAxThRfhlQfo5yxOu2MsOdco0l3T2vuOYaHHM7wauBNPYMkS1O
         S9sjyvhDPvxNd8f50BjmbrHSjDm0LkHUVq7PGxJhUxhcND9GgRCm6y6MID/RuF/ckgD0
         rXv0jx7jLEGYjTPBjhk+kMC60xGFdWq1CQSXAlqt4GNnyxB3mdh+nGVHukYMkVF0Msdy
         WalQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028131; x=1798632931;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Z1MzXDienwUsFNNS6nTlb+1LSoN8KYrUeDTvrEjceU4=;
        b=nPUrXKx0Ntvd09XcHiighUOzFQsSAFuN0y3GIDTHnjqXfebhkcd8yttA9J/3G19QRA
         NmQO8Dr0WIrDDx/OUHT7V41Q657QMxqxoj8oYES/BaFwqAxcMZpAlsAXimG3OitQY2TZ
         mfnOgUCVgzco0NzdLBIbsrCFd+/Q9RR2dq62+02NXB1LOPjoqXefxZlHKSBzwk11mhd3
         viQnxydgEIdlFDBUrlbw0eYIvg+fZGHgUgcJSfrqS7MaGMpHckXlTWUiJSZB0yzw0Nc/
         z/GZFrmDN/MXpB5iXuwE0aTqLqXbfosd/5mKtQAdJET0svQ/sdx006S+v9PstU+wccOf
         LpDg==
X-Gm-Message-State: AB4q+uH9+FfJbZfaZkrNlgZluyB+Ay1lO0Elnlb92sKa1HSMUr2gd1zn
	v6CAG7K5kfj2xtp5r0kt8VXrE+0eZ/EeCOIpjZk63qlZrsQ7YUr/5miOCWbCLWthH70YCml7fLv
	NxMrTW2e4G7BJ4MV4yqwiniEItXm3wxTKI2os/goq/GNxd3AuazHg
X-Gm-Gg: AZFdTZex7ImrVsJlHGLZEBsNtP4/meWKBr3L32N5Az4TJR6lLNmWFPIillon5n8r+Eg
	+bT0etGTXwwlTqr9rapegXmLNZnz6o96rIqOxLUsSvwD8EMzM953hhpCzz8aAvOsXSuFC4lgT26
	ZTb8Z0LEqCTxpfy+mwVdUkIbXtpzhDEDJMo65zYG2gS7T8NLd9VHveETvJdXgsIGTOW3va4nFQZ
	8ajYVdeGnhMOYkaG2jHyVAObYn5Jkyh51ajgPhX72iTrazDrLoMI9TXy7NsK04KTagv0zPIDMk1
	uuLoT0H3E4j8b678nDoy3EPW6FPwusMRQDrcEMW/L9uPxBcsdHLLqNs1E+45hWSf7RqixEkv7wT
	3mVPnlZscvRCeOpajRQ66A68izSy+o1W1NKkGfIRsFFeqV3MN/oqyI5Ne2ZFK/n+SH53aP7SERV
	BfdUVW2lVk2PCZ+4hegg+LnfMw+E3rGxr+civV+G7wo372aV80tvD0zwPSsIHa2qbTdsV7ZJWV/
	WJtfw==
X-Received: by 2002:a05:6000:2489:b0:4ef:f291:26b4 with SMTP id
 ffacd0b85a97d-4effe8b8e48mr10333884f8f.38.1798028131430; Wed, 23 Dec 2026
 04:15:31 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261204043505.2947233-1-samuel.holland@sifive.com> <20261204043505.2947233-2-samuel.holland@sifive.com>
In-Reply-To: <20261204043505.2947233-2-samuel.holland@sifive.com>
From: Anup Patel <anup@brainfault.org>
Date: Wed, 23 Dec 2026 17:45:19 +0530
X-Gm-Features: Aa3M54r0qfIhBpoljntn4bro1BKmen1ivKg8SYRS68ePXVIZnTldG41Y0oT1zo0
Message-ID: <CAAhSdy3zrenK-9i+c=T3Np9DGUO+L=b6gCAHkHBuNd5AzLxZ9Q@mail.gmail.com>
Subject: Re: [PATCH 1/8] Makefile: Generate a map file when linking ELFs
To: Samuel Holland <samuel.holland@sifive.com>
Cc: opensbi@lists.infradead.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_041533_797821_8B7261A3 
X-CRM114-Status: GOOD (  14.36  )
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

T24gRnJpLCBEZWMgNCwgMjAyNiBhdCAxMDowNeKAr0FNIFNhbXVlbCBIb2xsYW5kCjxzYW11ZWwu
aG9sbGFuZEBzaWZpdmUuY29tPiB3cm90ZToKPgo+IFRoaXMgcHJvdmlkZXMgaW5mb3JtYXRpb24g
dGhhdCBjYW4gYmUgdXNlZCB0byBvcHRpbWl6ZSB0aGUgbWVtb3J5IGxheW91dAo+IGFuZCBkZWJ1
ZyBpc3N1ZXMgd2l0aCBsaW5rZXIgc3ltYm9scy4KPgo+IFNpZ25lZC1vZmYtYnk6IFNhbXVlbCBI
b2xsYW5kIDxzYW11ZWwuaG9sbGFuZEBzaWZpdmUuY29tPgoKTEdUTS4KClJldmlld2VkLWJ5OiBB
bnVwIFBhdGVsIDxhbnVwQGJyYWluZmF1bHQub3JnPgoKQXBwbGllZCB0aGlzIHBhdGNoIHRvIHRo
ZSByaXNjdi9vcGVuc2JpIHJlcG8uCgpUaGFua3MsCkFudXAKCgo+IC0tLQo+Cj4gIE1ha2VmaWxl
IHwgMiArLQo+ICAxIGZpbGUgY2hhbmdlZCwgMSBpbnNlcnRpb24oKyksIDEgZGVsZXRpb24oLSkK
Pgo+IGRpZmYgLS1naXQgYS9NYWtlZmlsZSBiL01ha2VmaWxlCj4gaW5kZXggYzA1NDE0YTguLmZk
YTU4ZDBkIDEwMDY0NAo+IC0tLSBhL01ha2VmaWxlCj4gKysrIGIvTWFrZWZpbGUKPiBAQCAtNTQ5
LDcgKzU0OSw3IEBAIGNvbXBpbGVfYXMgPSAkKENNRF9QUkVGSVgpbWtkaXIgLXAgYGRpcm5hbWUg
JCgxKWA7IFwKPiAgICAgICAgICAgICAgJChBUykgJChBU0ZMQUdTKSAkKGNhbGwgZHluYW1pY19m
bGFncywkKDEpLCQoMikpIC1jICQoMikgLW8gJCgxKQo+ICBjb21waWxlX2VsZiA9ICQoQ01EX1BS
RUZJWClta2RpciAtcCBgZGlybmFtZSAkKDEpYDsgXAo+ICAgICAgICAgICAgICAkKHByZXR0eV9l
Y2hvKSAiIEVMRiAgICAgICAkKHN1YnN0ICQoYnVpbGRfZGlyKS8sLCQoMSkpIjsgXAo+IC0gICAg
ICAgICAgICAkKENDKSAkKENGTEFHUykgJCgzKSAkKEVMRkZMQUdTKSAtV2wsLVQkKDIpIC1vICQo
MSkKPiArICAgICAgICAgICAgJChDQykgJChDRkxBR1MpICQoMykgJChFTEZGTEFHUykgLVdsLC1N
YXAsJCgxKS5tYXAgLVdsLC1UJCgyKSAtbyAkKDEpCj4gIGNvbXBpbGVfYXIgPSAkKENNRF9QUkVG
SVgpbWtkaXIgLXAgYGRpcm5hbWUgJCgxKWA7IFwKPiAgICAgICAgICAgICAgJChwcmV0dHlfZWNo
bykgIiBBUiAgICAgICAgJChzdWJzdCAkKGJ1aWxkX2RpcikvLCwkKDEpKSI7IFwKPiAgICAgICAg
ICAgICAgJChBUikgJChBUkZMQUdTKSAkKDEpICQoMikKPiAtLQo+IDIuNTYuMQo+Cj4KPiAtLQo+
IG9wZW5zYmkgbWFpbGluZyBsaXN0Cj4gb3BlbnNiaUBsaXN0cy5pbmZyYWRlYWQub3JnCj4gaHR0
cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9vcGVuc2JpCgotLSAKb3Bl
bnNiaSBtYWlsaW5nIGxpc3QKb3BlbnNiaUBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0
cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vb3BlbnNiaQo=
