Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CDF1606A327
	for <opensbi@archiver.kernel.org>; Sun, 13 Dec 2026 16:41:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mey2bums;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=NF5U1G9u
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ge07qeMMjTZU4HYmIl7rDceM73pkEiARTFOBamyDQKk=; b=mey2bumsHjCnXumO+uigX0f4cW
	x594I68i7NyXd1/PVmaTQyqU4CQcEzT2Ot/GCIwoMsAtm2IHePkbjfhsU5bEB9aF+FNpYwXSyLVV6
	0b64dlgv8tGRP2oQSMK7FLJq2mvLwJgR1cyxMSVi9CbcLFZytdrI9/rX1l/vUsMiRlpENrvNsq7P/
	JYkOFeCzx/lDrN7vOhxc7e+aRFrkEfCWTJd3GuQB+oxciD+fy3HuYezoSAdtBcKo/acO4XmEq2Xhp
	Y1lvNdQIk46PXi6DSu71gFayyJUD0H8H/PWkOXbCiFQBkskmoriVXWg39k6p3zUiDZL0oBXdqCWeL
	9K9/RL+A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcmdv-00000005KNu-2xZN;
	Sun, 13 Dec 2026 16:41:47 +0000
Received: from mail-wr1-x430.google.com ([2a00:1450:4864:20::430])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcmds-00000005KMW-2UGo
	for opensbi@lists.infradead.org;
	Sun, 13 Dec 2026 16:41:45 +0000
Received: by mail-wr1-x430.google.com with SMTP id ffacd0b85a97d-4c8fef0a906so1387193f8f.1
        for <opensbi@lists.infradead.org>; Sun, 13 Dec 2026 08:41:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797180102; cv=none;
        d=google.com; s=arc-20260327;
        b=K2wnf16fBZiUb+FgDIwfWberfsUAgHN5WD/ZO8+xjhnDdLWsm1pTzWbpd6GoLbFnQx
         l9HuvufINsFolVs9mvCvvFJhukCCLOia5BRWWNrncjnSdltlcYI0XPUE1q12JPpd+C8+
         JrdwGfp4AjCyIM6LoWnQvEVKS+DIVcXOoeC024wMEZhb+A+IuexU+R8tlutbiiITeI3I
         AyCFpiQrXrb3aE4aWEuFI0r0vw/2Wo0Afz2HPCIlDVm2aWGAtqKg3VDpV0YGM5IpXvKD
         Ge5aB+JhEgN6fzXPJBfSfEZ5ZgKSpXRhzBoM02EQdXbiOYU1Nj6O//qv12NliZeAGuWF
         hj6Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=uAxATEnGifeO1DgN3vFcXhQB2FbIC/EODyXylk/1auQ=;
        fh=P54sNdXp/uSYqOIKtNdQiGvgTuLpUjwX5DfqTIa0Ip4=;
        b=pNlZHTr8lyGxKOB4eixGAWfeO6plb73iVnlfcm2gj82hBkWzPgaecOsY/ml4+cUYDG
         oBSMedlxzr8taQ/mxsPBZh3h3XKtpvN4i4hIfK+2qYepRc7gO4Tr1P3z5+N+AMaHA7Fv
         QNlAhlQ69gY6QTvvW3BOr7gr1uallnp6PFUf4pDrgAe2ciczfbKlQf281KGe1/mRaeGD
         BI2SBJLPue7ouN/mRXU92BBs5Lgf9wpXNXuuHLX8omW2fUSWElHnoe+UfaR8bAWaJZ/q
         ILnj9+Xn+4ledKgnvLIGzKSsWNvfH1e21ppwdg4jly+aa5jicH7q5RjgmNeHtFvJT5Bh
         qaWA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1797180102; x=1797784902; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uAxATEnGifeO1DgN3vFcXhQB2FbIC/EODyXylk/1auQ=;
        b=NF5U1G9uejiFSACe8uCem0zbcUfjrjlC7Rv1yaWNzqLSuQS/754Fv7r+zZ9mG8vdYN
         tJsXGweLerasKgCk5eAPp6T8OlKe62TACWIsteEpbY0rT9rRQIbX893B4Yq24bXyESFP
         2sabYpSxtcAK1Ajz61gscBMW2JQ73H/DzYlJPAY5WKyaIr2T5k4VIzCMPyuhsWLieiP0
         REDFYHbKwriH0kHesrUhEPCCvBbITzZrobE6kXoafBRhShLCFhJ+DfRBv2OiDtViFsIR
         Vw2uSGXdGj7oJ7ETHu2ax+cIltyWc8IEosbf9WaaV/EI2mitK3ArH/h7MHCqhXNYnzTM
         NQIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797180102; x=1797784902;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uAxATEnGifeO1DgN3vFcXhQB2FbIC/EODyXylk/1auQ=;
        b=G3wrL9fLucKxQC/MLbojQYmEJGpK3sqW7AFu25OgnRfi4J9xgpqLo1RZCZdeT5Ebkv
         H1R+qAbeu2CbGdoKpL5VDwaOqp1h16RdkCqlDeP7epOXpOuscH0wM0yDBWI6/jf1B1F0
         xExYCGxVMJI/cxikjTmei2Z6bqwRXqyKn1F5Y82ctEojSp06tlbIrrFkq+7ALLmbzec8
         lkd2Vqag6AEx7kaUOIjGzs5n44w7ZhxBi+f08hyukID7yowR5XEWdxDq6/s+Sv3IgGA3
         iGdEQxVPSnh8UshzB3diF7zJVTMYh8rbDgjhgi+tItFgBkMnbSdV8j7JzKLa1LaJwwCN
         v0Rw==
X-Forwarded-Encrypted: i=1; AL+hErEfe+W5CUo0X4ojOlb/dj6Ax7p8idSMAbY7ZEgcWokcMqRf7xgPemLtg/HvDVlu2l7xnXX+n2+R@lists.infradead.org
X-Gm-Message-State: AB4q+uEusBPTNt7uiKwOooJ05rqkj2tzdMISL+HEW3gxaL8dAvRUu9pc
	yjy4gosqnNSczTn0mxyuRSA/aoaIIjsqgA5CkxuH3i5GWl/tp9jaqXaODHQyQP3mTWBWMgjgtpx
	TRms71PSdNziN0ePf7psUTrXX9dbVWmyQqKRZJa/sDA==
X-Gm-Gg: AZFdTZd++RayaUZ3hPD1gVrXZuVR295emBIwJOYKqSVVQVlY50bgBeZe7ROPPzNznE9
	guS37Mvbpiha6aYBqBEzPjpns/03VMuDS2AXzgWZH6fH3Q679VQhqY9VdlfSFrlKGzlVzRWlT3W
	rF6g6riDZueaXQ5QRGG+mCpne+4Fd9CDtP5sUj24C4f1aeKy5I2xgG+c4ezbQK2MTF92OfMglL7
	39lNWrqfaU7QauNHqp7qtpX7zGFhECvA6fQKgLfcBc9Pkkrpv0dRUqr8czP1szigB3Ow2EkEZ5v
	3uX2lFUEAbWIMgfdBbSAPf9mS+dO6XU74G4DKt/7q7uwclWWN7hqwEhTL2nkxKIMQrU5Hrh5Gd0
	UlMfnjIHaVn3p/I5C19wVV4qPh68hWn0+vXYtnXUZAUcHi7v3xlAChPWZs3uTIsxLpJKzVBjhns
	jITAdf6FZ7XiWkiZBSHvi30v0ikaadYmJAjix5JHf31vvEHxu8380Gh/gYJbISL4BjBOi8yG6q8
	5ZTIA==
X-Received: by 2002:a05:6000:200d:b0:4e0:876e:fa18 with SMTP id
 ffacd0b85a97d-4e4e68acd43mr8406569f8f.19.1797180102466; Sun, 13 Dec 2026
 08:41:42 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261119-p8700-cm-pmu-v1-0-5cfe67c6b2db@mobileye.com> <20261119-p8700-cm-pmu-v1-1-5cfe67c6b2db@mobileye.com>
In-Reply-To: <20261119-p8700-cm-pmu-v1-1-5cfe67c6b2db@mobileye.com>
From: Anup Patel <anup@brainfault.org>
Date: Sun, 13 Dec 2026 22:11:30 +0530
X-Gm-Features: Aa3M54p7A5WxTdDYQpoLs91Qa5s1Z51RZi03XPScmnL018bEnFKUlDV1P9xcdB0
Message-ID: <CAAhSdy0P8_AHwqoY5PkHM28pcszDX_dsrnvMwWT6Qqqw+FRf0w@mail.gmail.com>
Subject: Re: [PATCH RESEND 1/2] lib: sbi: Add sbi_va_to_pa() to translate
 S/U-mode addresses
To: Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>
Cc: Atish Patra <atishp@rivosinc.com>, Bo Gan <ganboing@gmail.com>, 
	Samuel Holland <samuel.holland@sifive.com>, =?UTF-8?B?Q2zDqW1lbnQgTMOpZ2Vy?= <cleger@rivosinc.com>, 
	Xiang W <wxjstz@126.com>, Chao-ying Fu <icebergfu@gmail.com>, 
	=?UTF-8?Q?Beno=C3=AEt_Monin?= <benoit.monin@bootlin.com>, 
	Andrew Jones <ajones@ventanamicro.com>, opensbi@lists.infradead.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_084144_653110_66859022 
X-CRM114-Status: GOOD (  12.78  )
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
X-Spam-Status: No, score=-4.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVGh1LCBOb3YgMTksIDIwMjYgYXQgMTA6MjTigK9QTSBWbGFkaW1pciBLb25kcmF0aWV2Cjx2
bGFkaW1pci5rb25kcmF0aWV2QG1vYmlsZXllLmNvbT4gd3JvdGU6Cj4KPiBUcmFwIGhhbmRsZXJz
IHRoYXQgYWN0IG9uIGJlaGFsZiBvZiBhIGxvd2VyIHByaXZpbGVnZSBtb2RlLCBzdWNoIGFzCj4g
cGxhdGZvcm0gbG9hZC9zdG9yZSBhY2Nlc3MgZmF1bHQgZW11bGF0b3JzLCByZWNlaXZlIHRoZSBm
YXVsdGluZwo+IGFkZHJlc3MgYXMgYSB2aXJ0dWFsIGFkZHJlc3Mgb2YgdGhlIHRyYXBwZWQgY29u
dGV4dCAobXR2YWwpLiBUbyBkZWNpZGUKPiB3aGF0IHdhcyBhY3R1YWxseSBhY2Nlc3NlZCB0aGV5
IG5lZWQgdGhlIHBoeXNpY2FsIGFkZHJlc3MsIGFuZCBSSVNDLVYKPiBoYXMgbm8gaW5zdHJ1Y3Rp
b24gdG8gdHJhbnNsYXRlIGFuIGFkZHJlc3Mgb24gYmVoYWxmIG9mIGFub3RoZXIgbW9kZS4KPgo+
IEFkZCBzYmlfdmFfdG9fcGEoKSB3aGljaCB3YWxrcyB0aGUgcGFnZSB0YWJsZXMgcmVmZXJlbmNl
ZCBieQo+IHNhdHAgdXNpbmcgcGxhaW4gTS1tb2RlIHBoeXNpY2FsIGxvYWRzLCBzbyBpdCBpcyB1
bmFmZmVjdGVkIGJ5IHRoZSBQTVAKPiByZXN0cmljdGlvbnMgYXBwbGllZCB0byBTLW1vZGUuIEl0
IHN1cHBvcnRzIFN2MzIgb24gUlYzMiBhbmQKPiBTdjM5L1N2NDgvU3Y1NyBvbiBSVjY0LCBoYW5k
bGVzIHN1cGVycGFnZXMsIGFuZCBtYXNrcyB0aGUgU3ZwYm10IGFuZAo+IFN2bmFwb3QgYml0cyBv
dXQgb2YgdGhlIFBQTi4gRXZlcnkgUFRFIGFkZHJlc3MgaXMgY2hlY2tlZCBhZ2FpbnN0IHRoZQo+
IGN1cnJlbnQgZG9tYWluIGJlZm9yZSBiZWluZyBkZXJlZmVyZW5jZWQgc28gYSBjb3JydXB0IHBh
Z2UgdGFibGUKPiBjYW5ub3QgY2F1c2UgYSBuZXN0ZWQgTS1tb2RlIGZhdWx0LiBUcmFuc2xhdGlv
biBmb3IgVlMvVlUtbW9kZQo+ICh0d28tc3RhZ2UpIGlzIG5vdCBzdXBwb3J0ZWQgYW5kIHJldHVy
bnMgU0JJX0VOT1RTVVBQLgo+Cj4gQWRkIHRoZSBjb3JyZXNwb25kaW5nIHNhdHAgYW5kIFBURSBm
aWVsZCBkZWZpbml0aW9ucyB0bwo+IHJpc2N2X2VuY29kaW5nLmguCj4KClRoZSBwYWdlIHRhYmxl
IHdha2VyIGluIE9wZW5TQkkgdG8gdHJhbnNsYXRlIGFjY2VzcyBmYXVsdCBWQXMgdG8gUEFzCmNh
biBnZXQgY29tcGxpY2F0ZWQgY29uc2lkZXJpbmcgcGFnZSB0YWJsZXMgYXJlIHVzZWQgYnkgbXVs
dGlwbGUgQ1BVcwppbi1wYXJhbGxlbC4gQWxzbywga2VlcCBpbiBtaW5kIHRoYXQsIG51bWJlciBv
ZiBQTVAgcmVnaW9ucyBhcmUgZ2VuZXJhbGx5CmxpbWl0ZWQgb24gYW55IHBsYXRmb3JtIHNvIGlm
IHdlIHN0YXJ0IHVzaW5nIFBNUCByZWdpb25zIGZvciBhY2Nlc3MgZmF1bHQKYmFzZWQgdHJhcC1u
LWVtdWxhdGlvbiB0aGVuIGl0IHdpbGwgcHV0IGZ1cnRoZXIgcHJlc3VyZSBvbiBhdmFpbGFibGUg
UE1QCnJlZ2lvbnMuCgpBbiBhbHRlcm5hdGUgYXBwcm9hY2ggaXMgdG8gdXNlIFNCSSBjYWxscyBm
cm9tIExpbnV4IHRvIGFjY2VzcyBkZXZpY2VzCndoaWNoIGFyZSBub3QgZGlyZWN0bHkgYWNjZXNz
aWJsZSB0byBTLW1vZGUuIFRoaXMgcmVxdWlyZXMgYSBSUE1JIHNlcnZpY2UKZ3JvdXAgd2hpY2gg
Y2FuIGJlIGFjY2Vzc2VkIHZpYSBTQkkgTVBYWSBleHRlbnNpb24uIFRoZSBSUE1JIHNlcnZpY2UK
Z3JvdXAgYWxzbyBhbGxvd3MgcGxhdGZvcm0gbWljcm9jb250cm9sbGVycyB0byBleHBvc2UgZmly
bXdhcmUtYmFja2VkCmRldmljZXMgb3ZlciBSUE1JIHRyYW5zcG9ydCB0byBNLW1vZGUgb3IgUy1t
b2RlLiBXZSAoUXVhbGNvbW0pIHdpbGwKYmUgc29vbiBwcm9wb3Npbmcgc29tZXRoaW5nIGFsb25n
IHRoZXNlIGxpbmVzIGluIHRoZSBSUE1JIFRHIHNvIHN0YXkKdHVuZWQuCgpVbnRpbCB0aGVuLCB3
ZSB3aWxsIGtlZXAgcGFnZSB0YWJsZSB3YWxrZXIgYXBwcm9hY2ggb24gaG9sZC4KClJlZ2FyZHMs
CkFudXAKCi0tIApvcGVuc2JpIG1haWxpbmcgbGlzdApvcGVuc2JpQGxpc3RzLmluZnJhZGVhZC5v
cmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9vcGVuc2JpCg==
