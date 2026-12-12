Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A40A606A31A
	for <opensbi@archiver.kernel.org>; Sat, 12 Dec 2026 02:28:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wl4KBqFl;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=K9WJzn75
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Zc75N2lX6dJANEX+xvG048XcUY2/JvoB2JWNz9DMOsc=; b=wl4KBqFlLmVCKKVCPekFKNhTBR
	8itDF+Iy39ILXyZjwPouJL7X2jHUlUNoSnadPxAniWpgf9hT6d2iYlcp/RF3/P/xJ3HoFOc1Ur4ub
	GoDtcAw+66U0qmr8tuwk+bh0ChIWOLf82P9tngxXm5zbvxAKX9FjXb8Kq0VzQrTugs6VZQdu5+Sgm
	/j0xE2rgWBOi8ikCwvPVyGKy7HW00Kw9rgodOQcnVuXXwC8af0ozVXEqdktfJnD8y4Q00arB62b+x
	PqRCA5PLSimILeYiBhLvOEUNF+LwCuvuNe+L3Y/Q/fBG9/VCNiNyXv1qvqXc9md2FNhaTd/BYxqVA
	Kh38bFOA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcCr2-00000002Kln-3vT2;
	Sat, 12 Dec 2026 02:28:56 +0000
Received: from mail-wm1-x331.google.com ([2a00:1450:4864:20::331])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcCr0-00000002Kl0-3wrW
	for opensbi@lists.infradead.org;
	Sat, 12 Dec 2026 02:28:56 +0000
Received: by mail-wm1-x331.google.com with SMTP id 5b1f17b1804b1-4bb6057b333so6583185e9.3
        for <opensbi@lists.infradead.org>; Fri, 11 Dec 2026 18:28:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797042533; cv=none;
        d=google.com; s=arc-20260327;
        b=onTrYpwentFKKxc4IkVt2k7VwDPweEFuTc9XrVB3DNLLIM5bsxzMGDqViwg9z8XaNy
         glVNH1XAzYfQxNJATG7N5RYqHlZT4MxkOzbSFRDSgdRo7r3Rqm5ru7OAq4HtT1zf+c1l
         1+DuGim1+WowaT1htBscTW9k6MSqN5l9MJ0CwwC5OwjxNOphuS5XoOyiDo8tU1IifaJY
         IkvIr6pWJcj0onk0Abrd6EjpmQSpOdhY5rHS1DR6b3/MwjzFIcGJrmT15tiRTScyZm8l
         qNchP3qJHLOt2/2I9j5j1o34mfhAaG7MH72J/hsKyL5k7suuyql5jlEmgeVWJcla8BKW
         63tg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Yk4AJ+27aT1MUgPDSPkgbJ2Vjj0WAgRC4dLSyrBYjaM=;
        fh=CzreSZIYKyZ+3+Qr6UpkvFDFwTuL7IZLOIf66lxV6Wo=;
        b=CQRGp15002l2WXEYGNJu03wSOvZ1EXP39wdAdbNyEgWQx8nDCfI2jGO/4gaTNO2u6d
         M41MqAgpI4+Uiau0UZnFZGCvU81VfcZSzhFYJ1Ef1DDhC9rCzpwuwvaWZh/u6Gdda51t
         rnl3h7WEy5oNsncUkWsDYeRjvow/TzNqZmEjv3kjrCRz0/uuCajUsS7qEhiQTpKannGc
         hjS5hS7vt5LcPwWVS99qZY57me27n9RfgLaMArxBBshmX6YBIzrPJ8gUJANp+Kx7e0kO
         OarbzvEagCNRwwTLeVSJTx2Kx5e8ta9aLbMSgn1qojvoPbrnzGLG4Ws1YfwzVaJ8njO/
         wOcQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1797042533; x=1797647333; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Yk4AJ+27aT1MUgPDSPkgbJ2Vjj0WAgRC4dLSyrBYjaM=;
        b=K9WJzn75Q6BIXcPNvu2zgrpPuP0vARWQ6InyYuOXOeNNAQimzvLegtF07NhXEh0Pww
         VR7emcRrS0bEjUbmwwpRb/T8aFX16wk2vvT/npqdJUtcC2apE5/YZkiqLJOs5dCKea48
         DAx5hMNOaTLx0nYMNvviUNkvlHlyAuZJ8x1xs8A8FEWu9XGzqxgNS/KKPUDfVkl3ch83
         kx3suzHJIa9yGYtpzrJVPj/4gtmXFnB6Hg3Zakz+QQcDcxxVrS4pYSkzcWzwm4xXBJAW
         I+7og+/u7hgQGrrGmCF7PpzRmlAir1Psb+U9+GP1pLIngZCeF9cSCKTzOjoAbGdvjoeF
         QriA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797042533; x=1797647333;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Yk4AJ+27aT1MUgPDSPkgbJ2Vjj0WAgRC4dLSyrBYjaM=;
        b=AnlUG20u5ZlemQzSC21QfosP3tbXUND4vVlnl/KsYVNM1kRdDVqVoYfyn+zOIIUhM5
         MkPgGoR7FhMob3Z19lC7/No9JXtIvM4EYGeGnPsCsn7J7YaJeezekqUtQLc3oxO0Bztj
         TYzcjHG2Vr8DrXCBpv38PAodCJuLjtMCsA61KasFTH55/6IbUfVdXgFznmCrEShs5G6v
         6ZaPGATylsQwU9rfHkLQtbgJ7gqqAiMRw9Gdokxu8fw+DubbTvU/IZgJe5B8o7s68poF
         Mvx5Rt2k6SYk65VXUS5Mk/KuDzcTwDVrSxMhwKp38DOMRAvOFJVhrf1h6f15qV4FvMCx
         FlHA==
X-Gm-Message-State: APuU4Z9wqJl5UrEjVnLfb3KhZtdkatuiItdbBTIBv/PW46nPoSkoMBDx
	G8jBIqDIEsIjnf/A9zR1iBJUdFqhqKRacbZOcvWTLxz2QYCwF6c2Cgn4KA1Cej2QRwv2Rv7jjS6
	UCi/abMaybTxLC0NzsOOcci6os3rQvFafXRhvh0GBuDQwsRqSe1Ot
X-Gm-Gg: AZFdTZewBZqUaPS5UEWCQp1/nSD1QoFs/CKwiNcdGtIJjR//9EnKZgpSl0FtKt6U0h5
	UdsEZUbAcu33Ap76CjHnNpMDry7He9wxsJTz6JWjX0UmI5FvAINrx0IU2nJhvR53anJwDKeOTmH
	VegWH9svHxxLyAmKLfw7e/Nm5ioZZ5Xgu+abynKr0XsM/CLttcoQQgeamLmzx28pNpAHjF5qb9u
	HL7ImCbBX7pusHxhpNJrD0GwkBDIv5X2CiGzldHxVwyf2mWCUxvLzJ9HHRsAcvzeN6L0Pdzr+ob
	/JV7q4DbBWqftETyg3pwNUCExQZVJyVZqpVFBXOiPVOLxWZWnFFG1Uv7I1e3qJX50qLUeikBQ4h
	rXUBxt6IUaljDrUagJG112EfNfFtwoiYbzDGPJ7SeW58B+2aj053RJsB1f+Nnhs5Mw8lCeUlRrX
	Vr3zk4P42IRS1ZhYFPRQbZrY8p7UBULav+2X+nmF3H48/Ce8f/N681fxlJMvcayVmVhgeepIIym
	BtEAA==
X-Received: by 2002:a05:600c:6705:b0:4bc:2e1b:ba05 with SMTP id
 5b1f17b1804b1-4bc34d3528fmr3956355e9.20.1797042533205; Fri, 11 Dec 2026
 18:28:53 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261030030503.334740-1-3499129952@qq.com> <tencent_51917A6D560F01A5807180C13245E1717608@qq.com>
In-Reply-To: <tencent_51917A6D560F01A5807180C13245E1717608@qq.com>
From: Anup Patel <anup@brainfault.org>
Date: Sat, 12 Dec 2026 07:58:34 +0530
X-Gm-Features: Aa3M54oTmqguPSi--WLipP8Nf7FQIsGSO5ogx866wi2b2WJWaAWyrxKzE7RRJCE
Message-ID: <CAAhSdy1Uiem40mWbEKJGhpnU4A-BtGsKSHdZ=nPDK+1BmzwVhw@mail.gmail.com>
Subject: Re: [PATCH v2 2/2] lib: tests: Add HSM hart ID validation test
To: Shibo Zhu <3499129952@qq.com>
Cc: opensbi@lists.infradead.org, atish.patra@linux.dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_182855_015280_26288EED 
X-CRM114-Status: GOOD (  16.27  )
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gRnJpLCBPY3QgMzAsIDIwMjYgYXQgODozNuKAr0FNIFNoaWJvIFpodSA8MzQ5OTEyOTk1MkBx
cS5jb20+IHdyb3RlOgo+Cj4gQWRkIFNCSVVuaXQgY292ZXJhZ2UgZm9yIEhBUlRfR0VUX1NUQVRV
UyB3aXRoIHRoZSBjdXJyZW50IGhhcnQgSUQgYW5kLAo+IG9uIFJWNjQsIHRoZSBzYW1lIElEIHdp
dGggYml0IDMyIHNldC4gVmVyaWZ5IHRoYXQgdGhlIG92ZXJzaXplZCB2YWx1ZSBpcwo+IHJlamVj
dGVkIGluc3RlYWQgb2YgYWxpYXNpbmcgdGhlIGN1cnJlbnQgaGFydC4KPgo+IFNpZ25lZC1vZmYt
Ynk6IFNoaWJvIFpodSA8MzQ5OTEyOTk1MkBxcS5jb20+CgpMR1RNLgoKUmV2aWV3ZWQtYnk6IEFu
dXAgUGF0ZWwgPGFudXBAYnJhaW5mYXVsdC5vcmc+CgpBcHBsaWVkIHRoaXMgcGF0Y2ggdG8gdGhl
IHJpc2N2L29wZW5zYmkgcmVwby4KClRoYW5rcywKQW51cAoKCj4gLS0tCj4gIGxpYi9zYmkvdGVz
dHMvb2JqZWN0cy5tayAgICAgICAgICAgfCAgMyArKysKPiAgbGliL3NiaS90ZXN0cy9zYmlfZWNh
bGxfaHNtX3Rlc3QuYyB8IDQxICsrKysrKysrKysrKysrKysrKysrKysrKysrKysrKwo+ICAyIGZp
bGVzIGNoYW5nZWQsIDQ0IGluc2VydGlvbnMoKykKPiAgY3JlYXRlIG1vZGUgMTAwNjQ0IGxpYi9z
YmkvdGVzdHMvc2JpX2VjYWxsX2hzbV90ZXN0LmMKPgo+IGRpZmYgLS1naXQgYS9saWIvc2JpL3Rl
c3RzL29iamVjdHMubWsgYi9saWIvc2JpL3Rlc3RzL29iamVjdHMubWsKPiBpbmRleCA0MGM0NDFl
MS4uZGNlMjAxNmUgMTAwNjQ0Cj4gLS0tIGEvbGliL3NiaS90ZXN0cy9vYmplY3RzLm1rCj4gKysr
IGIvbGliL3NiaS90ZXN0cy9vYmplY3RzLm1rCj4gQEAgLTE2LDYgKzE2LDkgQEAgbGlic2JpLW9i
anMtJChDT05GSUdfU0JJVU5JVCkgKz0gdGVzdHMvcmlzY3ZfbG9ja3NfdGVzdC5vCj4gIGNhcnJh
eS1zYmlfdW5pdF90ZXN0cy0kKENPTkZJR19TQklVTklUKSArPSBtYXRoX3Rlc3Rfc3VpdGUKPiAg
bGlic2JpLW9ianMtJChDT05GSUdfU0JJVU5JVCkgKz0gdGVzdHMvc2JpX21hdGhfdGVzdC5vCj4K
PiArY2FycmF5LXNiaV91bml0X3Rlc3RzLSQoQ09ORklHX1NCSVVOSVQpICs9IGhzbV90ZXN0X3N1
aXRlCj4gK2xpYnNiaS1vYmpzLSQoQ09ORklHX1NCSVVOSVQpICs9IHRlc3RzL3NiaV9lY2FsbF9o
c21fdGVzdC5vCj4gKwo+ICBjYXJyYXktc2JpX3VuaXRfdGVzdHMtJChDT05GSUdfU0JJVU5JVCkg
Kz0gZWNhbGxfdGVzdF9zdWl0ZQo+ICBsaWJzYmktb2Jqcy0kKENPTkZJR19TQklVTklUKSArPSB0
ZXN0cy9zYmlfZWNhbGxfdGVzdC5vCj4KPiBkaWZmIC0tZ2l0IGEvbGliL3NiaS90ZXN0cy9zYmlf
ZWNhbGxfaHNtX3Rlc3QuYyBiL2xpYi9zYmkvdGVzdHMvc2JpX2VjYWxsX2hzbV90ZXN0LmMKPiBu
ZXcgZmlsZSBtb2RlIDEwMDY0NAo+IGluZGV4IDAwMDAwMDAwLi45MzkwMWE2ZAo+IC0tLSAvZGV2
L251bGwKPiArKysgYi9saWIvc2JpL3Rlc3RzL3NiaV9lY2FsbF9oc21fdGVzdC5jCj4gQEAgLTAs
MCArMSw0MSBAQAo+ICsvKiBTUERYLUxpY2Vuc2UtSWRlbnRpZmllcjogQlNELTItQ2xhdXNlICov
Cj4gKwo+ICsjaW5jbHVkZSA8c2JpL3Jpc2N2X2FzbS5oPgo+ICsjaW5jbHVkZSA8c2JpL3NiaV9l
Y2FsbC5oPgo+ICsjaW5jbHVkZSA8c2JpL3NiaV9lY2FsbF9pbnRlcmZhY2UuaD4KPiArI2luY2x1
ZGUgPHNiaS9zYmlfZXJyb3IuaD4KPiArI2luY2x1ZGUgPHNiaS9zYmlfdHJhcC5oPgo+ICsjaW5j
bHVkZSA8c2JpL3NiaV91bml0X3Rlc3QuaD4KPiArCj4gK3N0YXRpYyB2b2lkIGhzbV9oYXJ0aWRf
dGVzdChzdHJ1Y3Qgc2JpdW5pdF90ZXN0X2Nhc2UgKnRlc3QpCj4gK3sKPiArICAgICAgIHN0cnVj
dCBzYmlfZWNhbGxfZXh0ZW5zaW9uICpoc21fZXh0Owo+ICsgICAgICAgc3RydWN0IHNiaV9lY2Fs
bF9yZXR1cm4gb3V0ID0geyAwIH07Cj4gKyAgICAgICBzdHJ1Y3Qgc2JpX3RyYXBfcmVncyByZWdz
ID0geyAwIH07Cj4gKwo+ICsgICAgICAgaHNtX2V4dCA9IHNiaV9lY2FsbF9maW5kX2V4dGVuc2lv
bihTQklfRVhUX0hTTSk7Cj4gKyAgICAgICBTQklVTklUX0FTU0VSVF9ORSh0ZXN0LCBoc21fZXh0
LCBOVUxMKTsKPiArCj4gKyAgICAgICByZWdzLmEwID0gY3VycmVudF9oYXJ0aWQoKTsKPiArICAg
ICAgIFNCSVVOSVRfQVNTRVJUX0VRKHRlc3QsCj4gKyAgICAgICAgICAgICAgICAgICAgICAgICBo
c21fZXh0LT5oYW5kbGUoU0JJX0VYVF9IU00sCj4gKyAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgU0JJX0VYVF9IU01fSEFSVF9HRVRfU1RBVFVTLAo+ICsgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICZyZWdzLCAmb3V0KSwKPiArICAgICAgICAg
ICAgICAgICAgICAgICAgIFNCSV9PSyk7Cj4gKwo+ICsjaWYgX19yaXNjdl94bGVuID09IDY0Cj4g
KyAgICAgICByZWdzLmEwIHw9IDFVTCA8PCAzMjsKPiArICAgICAgIFNCSVVOSVRfRVhQRUNUX0VR
KHRlc3QsCj4gKyAgICAgICAgICAgICAgICAgICAgICAgICBoc21fZXh0LT5oYW5kbGUoU0JJX0VY
VF9IU00sCj4gKyAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgU0JJX0VY
VF9IU01fSEFSVF9HRVRfU1RBVFVTLAo+ICsgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICZyZWdzLCAmb3V0KSwKPiArICAgICAgICAgICAgICAgICAgICAgICAgIFNCSV9F
SU5WQUwpOwo+ICsjZW5kaWYKPiArfQo+ICsKPiArc3RhdGljIHN0cnVjdCBzYml1bml0X3Rlc3Rf
Y2FzZSBoc21fdGVzdHNbXSA9IHsKPiArICAgICAgIFNCSVVOSVRfVEVTVF9DQVNFKGhzbV9oYXJ0
aWRfdGVzdCksCj4gKyAgICAgICBTQklVTklUX0VORF9DQVNFLAo+ICt9Owo+ICsKPiArU0JJVU5J
VF9URVNUX1NVSVRFKGhzbV90ZXN0X3N1aXRlLCBoc21fdGVzdHMpOwo+IC0tCj4gMi40My4wCj4K
Ci0tIApvcGVuc2JpIG1haWxpbmcgbGlzdApvcGVuc2JpQGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0
cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9vcGVuc2JpCg==
