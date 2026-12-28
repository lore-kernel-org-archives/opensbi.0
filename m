Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C8F6606A31F
	for <opensbi@archiver.kernel.org>; Mon, 28 Dec 2026 08:18:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MqHBdbNm;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=WGWu5j0I
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=HkOfR/Ymq1BEiOFpFgnJfTX+mZTMlWH7BO7hEMuucwU=; b=MqHBdbNmQusFPEd1BK355kgvZn
	JWrt/Y5QNrD4HL15z0YT+sot+i4GRYjMDpUcF5bTHMsIGjuVSUODNlqs/WOiGFrEcnaD28/aCpmpi
	TjWkRsFRH5K68pQCqHzK2gqCbIDDsbye3skTnpG7LwXEPF6QJ2S6Kwi9bVvIabv/5ecFT/plsP42w
	YE3HPh5z6OX4X2c8zABsmxZ/06RgPVROFtLs1zURYPcSqM2Nuieaf77AUYty/vmZCTRv6wl8SWZSq
	X8YRbjk5wI55YCJCTsynCh7YvjjTV1XWgK707n+E5wwNPeKRzCFyFD9tgwvdUcdGhtxW/5ISkLfrR
	0m88heLA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi5ve-00000001oN8-3SpK;
	Mon, 28 Dec 2026 08:18:02 +0000
Received: from mail-wr1-x430.google.com ([2a00:1450:4864:20::430])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi5vb-00000001oMn-3Kj3
	for opensbi@lists.infradead.org;
	Mon, 28 Dec 2026 08:18:01 +0000
Received: by mail-wr1-x430.google.com with SMTP id ffacd0b85a97d-4f13ac1b76bso2241553f8f.1
        for <opensbi@lists.infradead.org>; Mon, 28 Dec 2026 00:17:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798445878; cv=none;
        d=google.com; s=arc-20260327;
        b=pURPKYCQ0crQ3F399sysaSFadeK0CupkLbZ+e53zvJ4AZHmsq2hMwK/5G63c22QN6G
         W7KNp2yj9xPfE2Q1UlICop7GcwHQTxm2NV3qTQxlcJszPaqKARkVn0PUiR1m15taMb8R
         TmiLfOtUBNFX7kuKMpeFH9BRL0mWsg6Cg4bnYx0sfTFYmNafSnM8CNiXqa3WgDHgDQsT
         bxAY+bayep8nfVQPXstNHOuQBgCx6QyqK6qxtwPTjYXPQR5gI+YliASQmpT1Lr1e2vus
         2JMNreOeFch1TTBIllj8XZjDXSm34wrF5KgrYw6b/Y5g7TF4jnbxG8tmn9m/1BI0oraJ
         j3/g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=jJ4gipwohj6p6frR8roLtWJuSas6HYbSdcXPHazxJ0c=;
        fh=jMo08z7TqaLq9IGye2eb5RU+ObO75c8N+t32wIamQ/E=;
        b=IBevaVI1CZQYQYza2eAnl3x3Nb29P/ca5liUclTSOY5YTsxjT8rU/90EvosY7VaAuz
         CeO7e1kIWJgx1AKHfZX9/YEiOIclPG64e9PDxuUWSU+dY1t29tSidLm0YnQ21Oxfok39
         YQaEBnSw7J1pHgOjP9wNnRovhdwK7gyYM2Q4PvMXHlpATz6OdtQaVE6fTamxAMvI+HcU
         868syBhe0IRoAhootguOHuxmqzb/JQWPWGUIwth/ESMkIzHaLxEaDPvmxkgq6/OfokeQ
         wn8htU3ovAzCQMO4/TYaBsPVsMJ3+nm3BeEZzzKhn+5Tt+gc7wCbT5PB0mYyqGbtdrfr
         DKyw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1798445878; x=1799050678; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jJ4gipwohj6p6frR8roLtWJuSas6HYbSdcXPHazxJ0c=;
        b=WGWu5j0Ih7OhMJPcegJUTcTd69yZbU+585z3on03cZEh094GTZ7elAqn9IktP795Z9
         CNvF4FYup6YgCDe/4Eg1abMsvw0A98MCxkGsewkKuFzhKsRyfrc6wbVmPQBGc5stcrvB
         11rmN7jBV3cUFL4lfISw8prLPi8SoH+7fl9sC8C8oEIraavNMrde0e4U+4bYduhQtQ1c
         1IAEEjcdd31/qdUTBF3ous9F1V3d17z+Q5RQujiVw876NGG6/7y3f3eA0PqEdnSYmfEN
         R2uZ9kgyVUeGUNIZ4n9sdIWDYg0/QYcC1t0n6yKBR9nKA45xtkthmTdwpcsoCALdeedR
         WJaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798445878; x=1799050678;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jJ4gipwohj6p6frR8roLtWJuSas6HYbSdcXPHazxJ0c=;
        b=zryO68THnCsr4Wg9GVLkALdSH4Mt9xfo48muMtkymPAabrnoLZeSIMlJGu0t8udKKS
         AWvJ9lyazv6NOEo1QrIl5rodpSalUs1wRtXy2GB+iabiEhpNpLxMg8Mhk/dZXC8STJtD
         jahSeg0yxRahgTlb59JkoH8ojcZwPlQT/rbXqWjvSOw1QJJV29B6WX7jiSDD/rL73Rmx
         mKcg4jOu1j4f39mAZY7fH16mI/9XZgCHkK0v8PU4yvaPVBKiuV0KZLJmYw8/JBHQxuvt
         YHro9aV0YBr+goRiAmo9Yu4lQu0Syh1vuNJ68R0hBGcIQ33zeCcwy98PvsS2snZxCk9B
         75/g==
X-Gm-Message-State: AB4q+uF4jJeKnFT2xyCRl9SuMLMti+FQcTdTUzRI4TC384yq1mRp58ct
	UcnoDg1Za1sXRWz/KSj/b44+74zUz0/PduM5Ogm+3YQfGRhAZqMkdCeh5H8p3kQ3+kGiEok7kcf
	gD1Naf5sOQhNEqLo3KNHw0toGpIsC/qmarsYXHWr3hA==
X-Gm-Gg: AZFdTZfJMIsZgkoWi0VnNFCYuMeAzTEPQOM4PSBGWaRFtXCN7+TjdtOuD7xEaQ596Is
	Dm8tF7jqYMvO6bdc9EZX3RNPfL/prNKVLNLw1mLXv6cuWRKGzSiGBEP8oPl5Xqmt8iIBnpuuiOG
	bpF1OUp+hkTmx/f5zebNmZe4nxGRhUnWmMiCO118Z5dn1kEXWZMSF7daaRjpJJhGslD0yXpTYuf
	8Yt0+V+6oHpKu7c36k7MZgrfyN9fpfnjT/lg3w72vyU1l/R9PtZI0N8eH1J0KKEBZ7YBZ9KXEMu
	VOE2MCbv9wmhsqUYyOt/LqPtkS4IgJjAYCrT0aFrCpsXJ1nQBCyX/V2hRMpyL8SY4XE2QfjRWDR
	PMI0RwgiEK/uSHPf0rOysXLc5LtrBM9NTAq96AX1GDZrNwftrIN9IfR+8QEjix9oZH51N8Y9417
	euuFS42Yzvjx8i5EUjH2xrSFKzscxSzio+sHAb7nRD49FZhW1AlRYry8RVQzAbcvSCC38zgRyE0
	Q==
X-Received: by 2002:a05:6000:2f86:b0:4eb:b9bb:6c48 with SMTP id
 ffacd0b85a97d-4effe8b8679mr29254153f8f.33.1798445877910; Mon, 28 Dec 2026
 00:17:57 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261223034136.32950-3-zhangzhanpeng.jasper@bytedance.com>
In-Reply-To: <20261223034136.32950-3-zhangzhanpeng.jasper@bytedance.com>
From: Anup Patel <anup@brainfault.org>
Date: Mon, 28 Dec 2026 13:47:45 +0530
X-Gm-Features: Aa3M54p20OJFF7vdIt8SZN2Pmva_TCC0LV0QqTI086nMi782s60fKmGZxb63Eqs
Message-ID: <CAAhSdy34BB-+8Q21L3hE+JrpBM6oZc9_5XjqOwx5gJfmDsebTg@mail.gmail.com>
Subject: Re: [PATCH 1/2] lib: sbi: pmu: Preserve pending overflows across SSE disable
To: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
Cc: opensbi@lists.infradead.org, atishp@rivosinc.com, clement.leger@linux.dev, 
	himanshu.chauhan@oss.qualcomm.com
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_001759_852790_D71A45E4 
X-CRM114-Status: GOOD (  17.57  )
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
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gV2VkLCBEZWMgMjMsIDIwMjYgYXQgOToxMeKAr0FNIFpoYW5wZW5nIFpoYW5nCjx6aGFuZ3po
YW5wZW5nLmphc3BlckBieXRlZGFuY2UuY29tPiB3cm90ZToKPgo+IFRoZSBzdXBlcnZpc29yIGNh
biB0ZW1wb3JhcmlseSBkaXNhYmxlIHRoZSBQTVUgU1NFIHdpdGhvdXQgc3RvcHBpbmcKPiB0aGUg
Y291bnRlcnMuIElmIGEgY291bnRlciBvdmVyZmxvd3Mgd2hpbGUgcG11X3NzZV9kaXNhYmxlKCkg
bWFza3MKPiB0aGUgaW50ZXJydXB0LCBjbGVhcmluZyBtaXAuTENPRklQIGRpc2NhcmRzIHRoZSBu
b3RpZmljYXRpb24gYnV0Cj4gbGVhdmVzIHRoZSBPRiBiaXQgc2V0LiBSZS1lbmFibGluZyB0aGUg
ZXZlbnQgdGhlbiBkZWxpdmVycyBub3RoaW5nLAo+IGFuZCB0aGUgY291bnRlciBjYW5ub3Qgc2ln
bmFsIGFub3RoZXIgb3ZlcmZsb3cgdW50aWwgT0YgaXMgY2xlYXJlZC4KPgo+IE1hc2sgdGhlIGlu
dGVycnVwdCBpbiBtaWUgd2l0aG91dCBjbGVhcmluZyBpdHMgcGVuZGluZyBiaXQuIFRoaXMKPiBj
b21wbGVtZW50cyBjb21taXQgZjMwYTU0ZjNiM2EwICgibGliOiBzYmk6IHBtdTogUmVtb3ZlIE1J
UCBjbGVhcmluZwo+IGZyb20gcG11X3NzZV9lbmFibGUoKSIpLgo+Cj4gT24gUlY2NCwgSSBjb3Vs
ZCBubyBsb25nZXIgcmVwcm9kdWNlIHRoZSBsb25nIGdhcHMgYmV0d2VlbiBzYW1wbGVzLgo+Cj4g
Rml4ZXM6IDA2ZmM0NTNlYzEzZCAoImxpYjogc2JpOiBBZGQgU1NFIHN1cHBvcnQgZm9yIFBNVSBl
dmVudHMiKQo+IFNpZ25lZC1vZmYtYnk6IFpoYW5wZW5nIFpoYW5nIDx6aGFuZ3poYW5wZW5nLmph
c3BlckBieXRlZGFuY2UuY29tPgo+IC0tLQo+ICBsaWIvc2JpL3NiaV9wbXUuYyB8IDYgKystLS0t
Cj4gIDEgZmlsZSBjaGFuZ2VkLCAyIGluc2VydGlvbnMoKyksIDQgZGVsZXRpb25zKC0pCj4KPiBk
aWZmIC0tZ2l0IGEvbGliL3NiaS9zYmlfcG11LmMgYi9saWIvc2JpL3NiaV9wbXUuYwo+IGluZGV4
IGQ0NmFkYzU2Li5hMTNkOTJkMiAxMDA2NDQKPiAtLS0gYS9saWIvc2JpL3NiaV9wbXUuYwo+ICsr
KyBiL2xpYi9zYmkvc2JpX3BtdS5jCj4gQEAgLTEyNDksMTAgKzEyNDksOCBAQCBzdGF0aWMgdm9p
ZCBwbXVfc3NlX2VuYWJsZSh1aW50MzJfdCBldmVudF9pZCkKPgo+ICBzdGF0aWMgdm9pZCBwbXVf
c3NlX2Rpc2FibGUodWludDMyX3QgZXZlbnRfaWQpCj4gIHsKPiAtICAgICAgIHVuc2lnbmVkIGxv
bmcgaXJxX21hc2sgPSBzYmlfcG11X2lycV9tYXNrKCk7Cj4gLQo+IC0gICAgICAgY3NyX2NsZWFy
KENTUl9NSUUsIGlycV9tYXNrKTsKPiAtICAgICAgIGNzcl9jbGVhcihDU1JfTUlQLCBpcnFfbWFz
ayk7Cj4gKyAgICAgICAvKiBBIHJhY2luZyBvdmVyZmxvdyBzdGlsbCBuZWVkcyB0byBiZSBkZWxp
dmVyZWQgb24gZW5hYmxlLiAqLwoKSW1wcm92ZWQgdGhpcyBjb21tZW50IGF0IHRoZSB0aW1lIG9m
IG1lcmdpbmcuCgo+ICsgICAgICAgY3NyX2NsZWFyKENTUl9NSUUsIHNiaV9wbXVfaXJxX21hc2so
KSk7Cj4gIH0KPgo+ICBzdGF0aWMgdm9pZCBwbXVfc3NlX2NvbXBsZXRlKHVpbnQzMl90IGV2ZW50
X2lkKQo+Cj4gYmFzZS1jb21taXQ6IDBkNGQxZmEzZmYwYTU2ZjcxODJmMGNhNjkyYWI2ZGZlYjNk
MDNkMWEKClJldmlld2VkLWJ5OiBBbnVwIFBhdGVsIDxhbnVwQGJyYWluZmF1bHQub3JnPgoKQXBw
bGllZCB0aGlzIHBhdGNoIHRvIHRoZSByaXNjdi9vcGVuc2JpIHJlcG8uCgpUaGFua3MsCkFudXAK
Ci0tIApvcGVuc2JpIG1haWxpbmcgbGlzdApvcGVuc2JpQGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0
cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9vcGVuc2JpCg==
