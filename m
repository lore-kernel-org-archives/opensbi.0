Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB385606A333
	for <opensbi@archiver.kernel.org>; Fri, 25 Dec 2026 11:10:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Rejs+081;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=vxBUOtRj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=x+V31/5GJwI7FIwo1PL+ZEQSxqr4gp3eyhsy2YM8nOQ=; b=Rejs+081v851mCSHXeSsYN1NTO
	8/Y9reR+DL83HCJlugDXss0K6RZ3WyOUaKeb4UGPKysoAoeWgxb/N2pvsjc7jkIeenQOqP9B2bNoZ
	OFAhKfqtK6H0eGuW3kXB3avbvSW+L6pUC3XmxaS3T0XR/7jBsSqOPElN2ll50YC/WpETReFEu1sLq
	t6sJLfmCNLIhHSOM1aZa+b6z2YdxvdYIKCbokL6ABqiCCEHLkAth+5BgHuLf8aRyyqprJF+q7z502
	6d4CqRxcIfnwy6D2HLm+uaZCiBnEhdsLihE1rGsYTQyyreGUin43NXj4q4h2ZSJ9nmcsxqV8U7ssU
	9B9NQoJg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xh3BU-0000000GHDz-0Gjj;
	Fri, 25 Dec 2026 11:10:04 +0000
Received: from mail-wm1-x334.google.com ([2a00:1450:4864:20::334])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xh3BS-0000000GHCB-0IDg
	for opensbi@lists.infradead.org;
	Fri, 25 Dec 2026 11:10:03 +0000
Received: by mail-wm1-x334.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so32627805e9.2
        for <opensbi@lists.infradead.org>; Fri, 25 Dec 2026 03:10:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798197000; cv=none;
        d=google.com; s=arc-20260327;
        b=ooCmZeSo01DhCozBxM2+8yy/e6jazRADpzBGEXlxOzpLh+Md7z2hdnzAtW9ttsHtvz
         aOuHHf7DbRfRxtwGASQnXq7MIKl05pBb6F2VY5oJwa9eOUm0mmrRy092NRNnj8w5BPAL
         qTzwfceEQfQz73TxfCdDKVqUaytz2ovLX9rcbFMx21wdLpuDyPYcN9eHMXiXEnzOcTOy
         17newNqfTt9b0gXNipi1OrfAfVpl1Bhqk6WGOuxKcup6ww/SjvuAwuYFGdmn58Xhu418
         29jzL5qckuwdhpP0UXxTSo3P6MKVarygw5oh29ikoiEO013WWxTIZ4GHFgo7Zs1Lq5aZ
         0NeA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=oX0TApUOO4mRs1XIbHurGt0XPl2a1oofMSdo5F87hHg=;
        fh=v+pJtCwJNi25dvCTaWP6Ht3jLwkygL1HTn59hwIJBb8=;
        b=JdREglQ3pfLNFPKYJGmFZxy/GJTI2YGqlB2d814AG7Qj9p7ZH5yPyGEBmRbZhojDLO
         c1PWtSSz71VygVc2xshnpoyLmPp86zwdPNnuKSpS/fEBLh4OhkS/yt8FFYjImzIGdjPo
         03P13Oxy+6dli5Kfhd2Z/cRaG2aQHPBpHfMD2o6wj5sVc5Jigeb7CQd4Ntr7Rw+UYk4K
         w/o5roQU89vWa3GSmsv2sLOannGEex16PgL8NgZM8aLpw8kfZg5uGbD+bQrUbN7l+0HQ
         Eh8j+Xg6CVwPThOJVTTmUKp+fItVU7v/w+clZzTxsFXGqHgGlTpzPVY70dvhXMEqsxrh
         GmOg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1798197000; x=1798801800; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=oX0TApUOO4mRs1XIbHurGt0XPl2a1oofMSdo5F87hHg=;
        b=vxBUOtRjpuv/M/0rsurJKN0dHTB8maW4vpLMWtHLNpiCesJdUJ6QEq79BGDDEC0pdR
         UI1V5MYB+H7ouHGZrzpSNfRRpGV2f6ObSneEEqAMHUUVR/Wn/VV9Qkha7uux7HBzE9Bk
         nGiVJFiy+sumDIBpLo9PDWh8gtmpMQh2NhCCGzmGS/KuG3wqhz8imDtS3U6q2ckvBaze
         ycgND6fNKTnr/qtUZAvr8R7Wq/LgBojd8F48gQo2+142XzaEqaOAa89LRTfcFLn+EWfE
         7PfQRVVv97SWjiDE7oySIVAFy4EdtGLTs8eE3dWQlAoZ3sR0SpX4f6quTEZa86OqXdyc
         DHpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798197000; x=1798801800;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oX0TApUOO4mRs1XIbHurGt0XPl2a1oofMSdo5F87hHg=;
        b=MQtOopUaMDAGf8bbn0Vekux7lMah1KTHtPAnvwscwgcKG7AOK+8kP2Wu1KJA/WYAxV
         hZjRVA1YJxH3X43Ku6lcjO0LHcjfllA3wZhw/D/xWc/+r+LbOFwToz1x2BY6t9GXCHiT
         KiVP/QcP2mdf29BYyiyg19Zva8O1A6C8rEQBMWXX/3s7Fd+5UI3b24oZBZRyF/eCcNoD
         y3SZdx+JK83ueCxg1d47hMQzPtth10wfBJpSoe34h8RjaEXGNt360Nz6HhZSogV51Qm/
         z89ZaqkT6whlFqu5Slroeqx2CFusyLd6vY72thfOjqWdnaK8oMi1TsvaE7Rg1kcQUo2o
         5yiQ==
X-Gm-Message-State: AB4q+uEoMDSg2v0cVTyAFJPaP1jcD2aVlAgbDX5xEHJ+bcioMBDPcGBb
	CYuGPsc0u5sfYuLxZoajOx+lCNrcBkWPEOll0EzrTAw26Rjol/6234iCceMXgvn06uIq8sZHNHy
	M96NSoA3dsgQ7BLePvdok5n9MBrl/JobpcBEuY8q1EDN9BIcXHxZdIgc=
X-Gm-Gg: AZFdTZcy16vvKRA6YCLAFcQs8MY/heUKBDznyZ92mwYUa9SyFDbsyQv9+5IFqDFAasK
	CD3bQZkk2CTNqxqcnrjx9fbfKfHx25VG4wzcKu2AK/YR7nVdadCLBHMSH8SXa1RB0O7jpHmJSt5
	8JieLRZyI4bYF79Ryb6/aVcHnmS0zoewFxJULcncxjIcBTtJJwLtYw5fYpUrh2sI7JcMb9pqTk6
	I/OkV7szo0VBxxw1LkW8EudqN21K9M73J9VlR+7L8SEFnaTjRGLflJrMq3m02IQHSXVxpSAaoQx
	B7vB+0afJUeZ+zsj5AmbEI5goOZNiMpROvdKukZSwoX0mNcjr1ryKCQsokMlCnCqUzz3sHdhfHw
	3ahw5E4SZ1IoYHwzAtSXjv+MWVSfbp3U34DJwgNiKQRoBg7DyrdAujKjYVoPOV/n5EeIefaYD4u
	cMLGHf9ONNYz1csLV9zTFaR52x/O+ZoKCsfdP5EnJSu3J4fI+vLPY1mUt8v7Q/Xy/R6HJRttcZg
	PDnVQ==
X-Received: by 2002:a05:600c:4e54:b0:4bc:319b:358 with SMTP id
 5b1f17b1804b1-4bdcf8b9323mr202467045e9.6.1798197000158; Fri, 25 Dec 2026
 03:10:00 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261213-dr1v90-non-cacheable-wip-v2-0-76fa0bb1b4b7@zohomail.com>
In-Reply-To: <20261213-dr1v90-non-cacheable-wip-v2-0-76fa0bb1b4b7@zohomail.com>
From: Anup Patel <anup@brainfault.org>
Date: Fri, 25 Dec 2026 16:39:47 +0530
X-Gm-Features: Aa3M54rYyFj00RcoMiit7R9oeiFaBECKFssJMJ2nq_R0-rT5OAvZh2omQiljRho
Message-ID: <CAAhSdy0Ek6Zpis2X6SY6zVXAJ3fWRSjomzeimxD+78hR3Vbs6w@mail.gmail.com>
Subject: Re: [PATCH v2 0/5] platform: generic: anlogic: Add DR1V90 support
To: Zhuxu Ran <zhuxu_ran@zohomail.com>
Cc: opensbi@lists.infradead.org, Junhui Liu <junhui.liu@pigmoral.tech>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261225_031002_123626_00ACC840 
X-CRM114-Status: GOOD (  15.93  )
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
X-Spam-Status: No, score=-10.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gU3VuLCBEZWMgMTMsIDIwMjYgYXQgMTI6MDnigK9QTSBaaHV4dSBSYW4gPHpodXh1X3JhbkB6
b2hvbWFpbC5jb20+IHdyb3RlOgo+Cj4gQWRkIGluaXRpYWwgT3BlblNCSSBzdXBwb3J0IGZvciB0
aGUgQW5sb2dpYyBEUjFWOTAgRlBTb0MsIHdoaWNoCj4gaW50ZWdyYXRlcyBhIE51Y2xlaSBVWDkw
MCBSSVNDLVYgY29yZS4gU3VwcG9ydCB0aGUgVVg5MDAgQUNMSU5UCj4gZGV2aWNlcywgaW5pdGlh
bGl6ZSB0aGUgRFIxVjkwIHRpbWVyIGNsb2NrIGFuZCBjYWNoZXMsIGFuZCBjb25maWd1cmUKPiBu
b24tY2FjaGVhYmxlIERNQSBwb29scyBmcm9tIHRoZSBib290IGRldmljZSB0cmVlLgo+Cj4gVGhl
IERSMVY5MCBoYXMgZWlnaHQgUE1QIGVudHJpZXMgcGVyIGhhcnQuIFRvIHN0YXkgd2l0aGluIHRo
YXQgbGltaXQsCj4gbWVyZ2UgdGhlIG1hY2hpbmUtbW9kZSBBQ0xJTlQgTU1JTyByYW5nZXMgYW5k
IHVzZSBhIHNpbmdsZSBQTVAgZW50cnkKPiBmb3IgdGhlIE9wZW5TQkkgZmlybXdhcmUuCj4KPiBU
ZXN0ZWQgb24gYSBNaWxpYW5rZSBNTEtQQUktRlMwMSBib290aW5nIExpbnV4IHZpYSBVLUJvb3Qu
IFRoZSBQTDMzMAo+IGNvaGVyZW50IERNQSB0ZXN0IHBhc3NlZCB1c2luZyB0aGUgcmVzZXJ2ZWQg
bm9uLWNhY2hlYWJsZSBwb29sLCBhbmQKPiB0aGUgc3RyZWFtaW5nIERNQSB0ZXN0IHBhc3NlZCB1
c2luZyBkbWF0ZXN0Lgo+Cj4gU2lnbmVkLW9mZi1ieTogWmh1eHUgUmFuIDx6aHV4dV9yYW5Aem9o
b21haWwuY29tPgo+IC0tLQo+IENoYW5nZXMgaW4gdjI6Cj4gLSBNb3ZlIE1BVFRSSSBjb25maWd1
cmF0aW9uIGludG8gYSBzaGFyZWQgTnVjbGVpIFBNQSBkcml2ZXIgYW5kCj4gICBzZWxlY3QgaXQg
ZnJvbSB0aGUgRFIxVjkwIHBsYXRmb3JtLgo+IC0gVXNlIENTUiBudW1iZXIgdGFibGVzIGFuZCBs
aW1pdCBhY2Nlc3NlcyB0byB0aGUgdHdvIE1BVFRSSSBlbnRyaWVzCj4gICBjb25maXJtZWQgb24g
RFIxVjkwIGhhcmR3YXJlLgo+IC0gUmVtb3ZlIHRoZSBzb2Z0d2FyZSBjaGVjayBmb3Igb3Zlcmxh
cHBpbmcgTUFUVFJJIHJlZ2lvbnMuCj4gLSBTZWxlY3QgdGhlIHRpbWVyIGNsb2NrIHNvdXJjZSBi
ZWZvcmUgaW5pdGlhbGl6aW5nIHRoZSBBQ0xJTlQgdGltZXIKPiAgIGFuZCBjb25maWd1cmUgUE1B
IGFuZCBjYWNoZXMgZHVyaW5nIGNvbGQgYm9vdCBpbiBlYXJseV9pbml0Lgo+IC0gRHJvcCB0aGUg
YmFycmllcnMgYXJvdW5kIGNhY2hlIGVuYWJsZW1lbnQgYW5kIHJlc3RyaWN0IENDTSBhY2Nlc3MK
PiAgIHRvIFMtbW9kZS4KPiAtIExpbmsgdG8gdjE6IGh0dHBzOi8vcGF0Y2gubXNnaWQubGluay8y
MDI2MTIwMi1kcjF2OTAtbm9uLWNhY2hlYWJsZS13aXAtdjEtMC1mMGIxMzFlNGEyMDdAem9ob21h
aWwuY29tCj4KPiAtLS0KPiBaaHV4dSBSYW4gKDUpOgo+ICAgICAgIGxpYjogdXRpbHMvaXBpOiBt
c3dpOiBhZGQgTnVjbGVpIFVYOTAwIGNvbXBhdGlibGUKPiAgICAgICBsaWI6IHV0aWxzL3RpbWVy
OiBtdGltZXI6IGFkZCBOdWNsZWkgVVg5MDAgY29tcGF0aWJsZQo+ICAgICAgIHBsYXRmb3JtOiBn
ZW5lcmljOiBudWNsZWk6IEFkZCBjYWNoZSBhbmQgUE1BIENTUnMgZGVmaW5pdGlvbnMKPiAgICAg
ICBwbGF0Zm9ybTogZ2VuZXJpYzogbnVjbGVpOiBBZGQgTUFUVFJJIFBNQSBzdXBwb3J0Cj4gICAg
ICAgcGxhdGZvcm06IGdlbmVyaWM6IGFubG9naWM6IEFkZCBEUjFWOTAgc3VwcG9ydAoKQXBwbGll
ZCB0aGlzIHNlcmllcyB0byB0aGUgcmlzY3Yvb3BlbnNiaSByZXBvLgoKVGhhbmtzLApBbnVwCgot
LSAKb3BlbnNiaSBtYWlsaW5nIGxpc3QKb3BlbnNiaUBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6
Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vb3BlbnNiaQo=
