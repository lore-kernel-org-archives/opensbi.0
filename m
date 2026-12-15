Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B151606A31D
	for <opensbi@archiver.kernel.org>; Tue, 15 Dec 2026 07:52:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=18aUEGGr;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=VftOqSVb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=2GFF2P3sJMB0nY96r3zucIV2rea9FRiqb4Sts+zMkVk=; b=18aUEGGrWjQci0tuZ9XOtgN82h
	rzDZGzOvsJEEwKmr4ka2UOWowbYEBPmJzBP8TISVSHPRN/UdSjdud7BrrgLJJW6sbjOb+AtTpkrGw
	Zi46G2AfNCBSNJdR5UKiY99C/lGp845Zj1abfaYGM10ff6OR5To1K9FirkA70Uf95THa42cMNUxb2
	NjnlhdmWykKesHjO72WPf94903Jx5eu6y+zksuoNNAYaUPXRyURyHYkLiAod2ErSKIi078ojKATTT
	X8OzWGW4ZAWcte6HkW6ESL0oIHVH2aj27VfjEvbZ9eMcWDZehcJAyBz4yBd0Zv3wztyRaMfB1NCwH
	vHmp/UNw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdNKU-00000009plW-0ny3;
	Tue, 15 Dec 2026 07:52:10 +0000
Received: from mail-wr1-x42c.google.com ([2a00:1450:4864:20::42c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdNKS-00000009pl2-0kq4
	for opensbi@lists.infradead.org;
	Tue, 15 Dec 2026 07:52:09 +0000
Received: by mail-wr1-x42c.google.com with SMTP id ffacd0b85a97d-48e3b22e971so238413f8f.0
        for <opensbi@lists.infradead.org>; Mon, 14 Dec 2026 23:52:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797321126; cv=none;
        d=google.com; s=arc-20260327;
        b=LZADx+ACbuLL72moCjTsnyNuC6p4AO0sEndmtB5bZuJD1dsSkp6Zco3OuaJRTAoG5p
         K11Tdrr21x0x0qbsY/gqusLfo99Y1CoPohfCyNWPL1BpRdRFCB+/+Sj8xZvK0lzsYfVv
         cTcu0ZBxK2nmOscKec7qOjaL92L36azQocU5PTQEECSAotWwFUua2ObOtjof4mE1huYh
         XJ6PARqvyg35lOEXIAk8pXRK5VbOry/ijjgjDbHev7HgA9rf8vAF5BUd2SD3LzgfngLa
         m0M4/cSDxOvAuaxkq8k7Qf/aViJsw1/8A/aiGX2fp2c635HVuG6ZUwpN+CUDNZ7LfCl3
         5hXA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=wGD6q9CEiwX0ZADfEL/ko/JYFQjq1RmToVPAJWWv0Us=;
        fh=a2v6dvmvwdsP3HtRVGuc294gugyOozM0JTTnbiKr3AM=;
        b=MBs5nUzBqFRSYOMgaSRMEVoyvdcJKcitNfVYK/mnnms9zgjbe8fBflQqxyfIf2ri+u
         BTFBSZc2DPIBos0fwRM0qlUulG6mdCXCWn7KwtMAJTepMU5tZwOFDZK/4WG96uU125Du
         5Sp673d+6/+8y6P+BM/m78une//Yo4FenLqwd8kTw80Z8fJFT+OsV7bWmQ1GFdYks7WU
         SnRtEKPEm8y8l9B0v1X851d2murRftV9a8K19vp06K8ogo56hfSUyc/kGz+WhJkjQZdq
         C0MQJSuIqaOT46PiHbuLWXaAsgMdyVxTsNi4xwiWVi4Jb8pFMRZP+7gsAcCDLRVrchNR
         Pfmg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1797321126; x=1797925926; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wGD6q9CEiwX0ZADfEL/ko/JYFQjq1RmToVPAJWWv0Us=;
        b=VftOqSVbvUG4w3jUUr6VqmipmgfGjFvVgg8D8ogJifcNIIYOlW4hfWWxB4MVs385Id
         GEd4umoCfBhgMblj48cp+Yf6tG6sIAmvOsd8eytqC5tySEcxXY4s/ah9gTspHYdzxGsC
         vOrtIoWofOqOvXqKxUzY7cUELz5/xbD3kB8sbb+4oFUm8TAvenGYIcvEI267EOr54Tqi
         tmZIYmHfSUzkv7B7+tuyhVTv3ujRjbzgtnR8+FyPjpKvNCeBB+h70IILYiGflkJkTekr
         XpgKaPMlZxctWxsZjsFxQzg83OE2h5NQ6+/v6n0DX27gxAkXGGeQ0bSHFr7UhKMYg7NX
         +UuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797321126; x=1797925926;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wGD6q9CEiwX0ZADfEL/ko/JYFQjq1RmToVPAJWWv0Us=;
        b=WzcsIleRpAvIK2UsEQx9bBAdqphqqwgu/c7HZpnI/BmztKZWbO0TH0KqvMlwmaFLpo
         vSN7QQ7mXLaiDFyseW06MSpTGKrGKRUPnuZLjHAPJKFdGYXWdeWkK1iaFa9T3GqTcty4
         ASh139RXXTqH/19Q6dTUR2bdd7DuuDRgVqueFVRTc4WZjMHjs6zldcW8HPLuai0FDozQ
         EigoMaIuKczWLgoZ67VH/TzVn3gpcUho3pa6H8yaG3ImRt7OitVbaDPgwbdjaqdt3jvI
         n8ruX5c02bFTJLCeh6Cwzp0HkmA7+dNre7ELRXT2pDvLt95S1D02zpLFMJUyKpNdC3do
         32DA==
X-Gm-Message-State: APuU4Z9ct8WHrQlPiZsXWf16KeafBX+upxrHngBYWx/wXXniqwzCHsXm
	azay5IfA+uMIzwA0YicoCecRhRwJO+qwsvtS52lysWn19cHutOYo6a3ZjK5VuJ0uv/NTiSOCydm
	eOGi/5jNALwmQCCNW94JfY7YeJXo8sKNRuvXYDRHqvrf0MxPC6yQsf1k=
X-Gm-Gg: AZFdTZejRqN5tveSet0MsmJUHxYM0vXIV0DjYkf2D/NN+S9HeY8svFO75ZM+H1hoy4G
	M9nzclLZGns1z6Zv46DJ7PW6gEcWjo7Ua8yc6W8/gXqyIIit7y/dCcsv+t58GB+Wx2hCcQzs77e
	n4j2CFriLldVYRwrzD8DBaOKqmQ90+hVVPmRRp6v9tPQm5HiSH0wbl2V/gccvx5sCn/P5DJRRgW
	j7EYWPHY1CDCUrtnKmkgRh9s1MpI94OBhu1gzlFpOdaxvw97NDi1Yski+q6hnp8bcZ8PB5HVx6Z
	+FxikKwh7tUcUU+lDeISn+rm9nQPj3yFV+HgjGxRbkNexUMX/CkLaJPRW7xpAhFRSCGx2xb6OVq
	dh7DvAkou4aW0zbJKjdGq8uCVNEolHWdH+MGW8YMPobJTCEvMCeHpWUtE/p9/8g8h6Mamvxn55U
	Nh3VbWLqz8yyXCgS4/QCJBD8ZgoDEfFYJkRMh0ISb7zOj9oNKNgUmHww7xEyqixJ4uw/S5ujFf/
	avSmbYb31xtQBjteGHmfSp8+w==
X-Received: by 2002:a05:600c:e556:20b0:4bc:2616:6f91 with SMTP id
 5b1f17b1804b1-4bd8c4ed1c7mr13001965e9.25.1797321125674; Mon, 14 Dec 2026
 23:52:05 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261125030930.3743680-1-liutong@iscas.ac.cn> <20261126024519.251642-1-liutong@iscas.ac.cn>
In-Reply-To: <20261126024519.251642-1-liutong@iscas.ac.cn>
From: Anup Patel <anup@brainfault.org>
Date: Tue, 15 Dec 2026 13:21:54 +0530
X-Gm-Features: Aa3M54qA8MDGEkp6k8L3xYI8F2kwKlSorJkF6OaJnXKlQbTuv25HzUo1q-ViyAA
Message-ID: <CAAhSdy18AnES1mLzi5eX-AM5Y7BPWE2Kd5hxEmc4MNvESJT87g@mail.gmail.com>
Subject: Re: [PATCH v2] lib: sbi: dbtr: validate trigger configuration before
 writing CSR
To: liutong <liutong@iscas.ac.cn>
Cc: opensbi@lists.infradead.org, hchauhan@ventanamicro.com, 
	apatel@ventanamicro.com, npiggin@gmail.com, xypron.glpk@gmx.de
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_235208_280195_17084FB8 
X-CRM114-Status: GOOD (  23.29  )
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
X-Spam-Status: No, score=-15.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVGh1LCBOb3YgMjYsIDIwMjYgYXQgODoxNeKAr0FNIGxpdXRvbmcgPGxpdXRvbmdAaXNjYXMu
YWMuY24+IHdyb3RlOgo+Cj4gTW92ZSB0aGUgdmFsaWRhdGlvbiBvZiB0ZGF0YTEgdG8gZGJ0cl90
cmlnZ2VyX2VuYWJsZSgpLCB3aGVyZSBpdCBpcwo+IHdyaXR0ZW4gdG8gQ1NSX1REQVRBMS4gVGhp
cyBwcmV2ZW50cyBTLW1vZGUgZnJvbSBtb2RpZnlpbmcgdGhlIHRyaWdnZXIKPiBjb25maWd1cmF0
aW9uIGJldHdlZW4gdGhlIHZhbGlkYXRpb24gcGFzcyBhbmQgdGhlIGluc3RhbGwvZW5hYmxlIHBh
c3MsCj4gYWxsb3dpbmcgYW4gaW52YWxpZCBjb25maWd1cmF0aW9uICh3aXRoIERNT0RFIG9yIE0g
Yml0IHNldCkgdG8gcmVhY2gKPiB0aGUgQ1NSLgo+Cj4gVGhlIGluc3RhbGwgcGFzcyByZWFkcyB0
aGUgc2hhcmVkIG1lbW9yeSB0d2ljZTogb25jZSBpbiB0aGUgZHJ5LXJ1biB0bwo+IGFsbG9jYXRl
IHNsb3RzLCBhbmQgYWdhaW4gZHVyaW5nIGluc3RhbGwgdG8gcHJvZ3JhbSB0aGVtLiBTLW1vZGUg
Y2FuCj4gcmV3cml0ZSB0aGUgZW50cnkgaW4gYmV0d2Vlbi4gVmFsaWRhdGluZyBhdCB0aGUgQ1NS
IHdyaXRlIHBvaW50IGNsb3Nlcwo+IHRoaXMgd2luZG93IGFuZCBjb3ZlcnMgYWxsIHRocmVlIGNh
bGxlcnM6IGluc3RhbGxfdHJpZywgZW5hYmxlX3RyaWcsCj4gYW5kIHVwZGF0ZV90cmlnLgo+Cj4g
Rml4ZXM6IDk3ZjIzNGYxNWM5NiAoImxpYjogc2JpOiBJbnRyb2R1Y2UgdGhlIFNCSSBkZWJ1ZyB0
cmlnZ2VycyBleHRlbnNpb24gc3VwcG9ydCIpCj4gUmVwb3J0ZWQtYnk6IE5pY2hvbGFzIFBpZ2dp
biA8bnBpZ2dpbkBnbWFpbC5jb20+Cj4gU2lnbmVkLW9mZi1ieTogbGl1dG9uZyA8bGl1dG9uZ0Bp
c2Nhcy5hYy5jbj4KCkFwcGxpZWQgdG8gdGhlIHJpc2N2L29wZW5zYmkgcmVwby4KClRoYW5rcywK
QW51cAoKCj4gLS0tCj4gdjE6IGh0dHBzOi8vbG9yZS5rZXJuZWwub3JnL29wZW5zYmkvMjAyNjEx
MjUwMzA5MzAuMzc0MzY4MC0xLWxpdXRvbmdAaXNjYXMuYWMuY24vCj4gdjI6IHJlc29sdmUgdGhl
IHVucmVzb2x2ZWQgY29uZmxpY3QgbWFya2VycyBhY2NpZGVudGFsbHkgaW5jbHVkZWQgaW4gdjEn
cwo+ICAgICB1cGRhdGVfdHJpZyBodW5rLCBhZGQgdGhlIG1pc3NpbmcgZm9yd2FyZCBkZWNsYXJh
dGlvbiBmb3IKPiAgICAgZGJ0cl90cmlnZ2VyX3ZhbGlkKCksIGFuZCBmcmVlIHRoZSB0cmlnZ2Vy
IGFsbG9jYXRlZCBpbiBpbnN0YWxsX3RyaWcKPiAgICAgd2hlbiB0aGUgbmV3IGNoZWNrIGZhaWxz
Lgo+Cj4gQXBwbGllcyBvbiB0b3Agb2YKPgo+ICAgW1BBVENIIHYyXSBsaWI6IHNiaTogZGJ0cjog
dmFsaWRhdGUgdHJpZ2dlciBjb25maWd1cmF0aW9uIGluIHVwZGF0ZV90cmlnCj4gICBodHRwczov
L2xvcmUua2VybmVsLm9yZy9vcGVuc2JpLzIwMjYxMTE1MTYzNzMyLjc0NjU4OS0xLWxpdXRvbmdA
aXNjYXMuYWMuY24vCj4KPiBCdWlsZC10ZXN0ZWQgd2l0aCBQTEFURk9STT1nZW5lcmljIGZvciBS
VjY0IGFuZCBSVjMyLgo+Cj4gIGxpYi9zYmkvc2JpX2RidHIuYyB8IDM2ICsrKysrKysrKysrKysr
KysrKysrKysrKysrKysrKystLS0tLQo+ICAxIGZpbGUgY2hhbmdlZCwgMzEgaW5zZXJ0aW9ucygr
KSwgNSBkZWxldGlvbnMoLSkKPgo+IGRpZmYgLS1naXQgYS9saWIvc2JpL3NiaV9kYnRyLmMgYi9s
aWIvc2JpL3NiaV9kYnRyLmMKPiBpbmRleCA5YjVkMjU2MTcxOTQuLmQyNjE3MjUyZjMwNSAxMDA2
NDQKPiAtLS0gYS9saWIvc2JpL3NiaV9kYnRyLmMKPiArKysgYi9saWIvc2JpL3NiaV9kYnRyLmMK
PiBAQCAtNDYwLDE3ICs0NjAsMjcgQEAgc3RhdGljIGlubGluZSB2b2lkIHVwZGF0ZV9iaXQodW5z
aWduZWQgbG9uZyBuZXcsIGludCBuciwgdm9sYXRpbGUgdW5zaWduZWQgbG9uZwo+ICAgICAgICAg
ICAgICAgICBfX2NsZWFyX2JpdChuciwgYWRkcik7Cj4gIH0KPgo+IC1zdGF0aWMgdm9pZCBkYnRy
X3RyaWdnZXJfZW5hYmxlKHN0cnVjdCBzYmlfZGJ0cl90cmlnZ2VyICp0cmlnKQo+ICtzdGF0aWMg
aW50IGRidHJfdHJpZ2dlcl92YWxpZCh1bnNpZ25lZCBsb25nIHR5cGUsIHVuc2lnbmVkIGxvbmcg
dGRhdGEpOwo+ICsKPiArc3RhdGljIGludCBkYnRyX3RyaWdnZXJfZW5hYmxlKHN0cnVjdCBzYmlf
ZGJ0cl90cmlnZ2VyICp0cmlnKQo+ICB7Cj4gICAgICAgICB1bnNpZ25lZCBsb25nIHN0YXRlOwo+
ICAgICAgICAgdW5zaWduZWQgbG9uZyB0ZGF0YTE7Cj4KPiAgICAgICAgIGlmICghdHJpZyB8fCAh
KHRyaWctPnN0YXRlICYgUlZfREJUUl9CSVRfTUFTSyhUUywgTUFQUEVEKSkpCj4gLSAgICAgICAg
ICAgICAgIHJldHVybjsKPiArICAgICAgICAgICAgICAgcmV0dXJuIFNCSV9FUlJfRkFJTEVEOwo+
Cj4gICAgICAgICBzdGF0ZSA9IHRyaWctPnN0YXRlOwo+ICAgICAgICAgdGRhdGExID0gdHJpZy0+
dGRhdGExOwo+Cj4gKyAgICAgICAvKgo+ICsgICAgICAgICogVmFsaWRhdGUgdGRhdGExIGJlZm9y
ZSBwcm9ncmFtbWluZyBDU1IuIFMtbW9kZSBjYW4gbW9kaWZ5IHRoZSBzaGFyZWQKPiArICAgICAg
ICAqIG1lbW9yeSBiZXR3ZWVuIHRoZSB2YWxpZGF0aW9uIHBhc3MgYW5kIHRoZSBpbnN0YWxsIHBh
c3MsIGFsbG93aW5nIGFuCj4gKyAgICAgICAgKiBpbnZhbGlkIGNvbmZpZ3VyYXRpb24gKHdpdGgg
RE1PREUgb3IgTSBiaXQgc2V0KSB0byByZWFjaCBDU1JfVERBVEExLgo+ICsgICAgICAgICovCj4g
KyAgICAgICBpZiAoIWRidHJfdHJpZ2dlcl92YWxpZChUREFUQTFfR0VUX1RZUEUodGRhdGExKSwg
dGRhdGExKSkKPiArICAgICAgICAgICAgICAgcmV0dXJuIFNCSV9FUlJfSU5WQUxJRF9QQVJBTTsK
PiArCj4gICAgICAgICBzd2l0Y2ggKFREQVRBMV9HRVRfVFlQRSh0ZGF0YTEpKSB7Cj4gICAgICAg
ICBjYXNlIFJJU0NWX0RCVFJfVFJJR19NQ09OVFJPTDoKPiAgICAgICAgICAgICAgICAgdXBkYXRl
X2JpdChzdGF0ZSAmIFJWX0RCVFJfQklUX01BU0soVFMsIFUpLAo+IEBAIC01MTYsNiArNTI2LDgg
QEAgc3RhdGljIHZvaWQgZGJ0cl90cmlnZ2VyX2VuYWJsZShzdHJ1Y3Qgc2JpX2RidHJfdHJpZ2dl
ciAqdHJpZykKPiAgICAgICAgIHRkYXRhX3dyaXRlX3NhZmUoQ1NSX1REQVRBMiwgdHJpZy0+dGRh
dGEyKTsKPiAgICAgICAgIHRkYXRhX3dyaXRlX3NhZmUoQ1NSX1REQVRBMywgdHJpZy0+dGRhdGEz
KTsKPiAgICAgICAgIGNzcl93cml0ZShDU1JfVERBVEExLCB0cmlnLT50ZGF0YTEpOwo+ICsKPiAr
ICAgICAgIHJldHVybiBTQklfU1VDQ0VTUzsKPiAgfQo+Cj4gIHN0YXRpYyB2b2lkIGRidHJfdHJp
Z2dlcl9kaXNhYmxlKHN0cnVjdCBzYmlfZGJ0cl90cmlnZ2VyICp0cmlnKQo+IEBAIC02ODcsNiAr
Njk5LDcgQEAgaW50IHNiaV9kYnRyX2luc3RhbGxfdHJpZyh1bnNpZ25lZCBsb25nIHNtb2RlLAo+
ICAgICAgICAgdW5zaWduZWQgbG9uZyBjdHJsOwo+ICAgICAgICAgdTMyIGNsYWltZWQgPSAwOwo+
ICAgICAgICAgaW50IHNsb3Q7Cj4gKyAgICAgICBpbnQgcmV0Owo+ICAgICAgICAgc3RydWN0IHNi
aV9kYnRyX3RyaWdnZXIgKnRyaWc7Cj4gICAgICAgICBzdHJ1Y3Qgc2JpX2RidHJfaGFydF90cmln
Z2Vyc19zdGF0ZSAqaHMgPSBOVUxMOwo+ICAgICAgICAgYm9vbCB0ZGF0YTJfaW1wbCwgdGRhdGEz
X2ltcGw7Cj4gQEAgLTc5Niw3ICs4MDksMTQgQEAgaW50IHNiaV9kYnRyX2luc3RhbGxfdHJpZyh1
bnNpZ25lZCBsb25nIHNtb2RlLAo+ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgbGxlX3RvX2NwdShyZWN2LT50ZGF0YTMpKTsKPgo+ICAgICAgICAgICAgICAgICBkYnRy
X3RyaWdnZXJfc2V0dXAodHJpZywgIHJlY3YpOwo+IC0gICAgICAgICAgICAgICBkYnRyX3RyaWdn
ZXJfZW5hYmxlKHRyaWcpOwo+ICsgICAgICAgICAgICAgICByZXQgPSBkYnRyX3RyaWdnZXJfZW5h
YmxlKHRyaWcpOwo+ICsgICAgICAgICAgICAgICBpZiAocmV0ICE9IFNCSV9TVUNDRVNTKSB7Cj4g
KyAgICAgICAgICAgICAgICAgICAgICAgc2JpX2ZyZWVfdHJpZ2dlcih0cmlnKTsKPiArICAgICAg
ICAgICAgICAgICAgICAgICAqb3V0ID0gX2lkeDsKPiArICAgICAgICAgICAgICAgICAgICAgICBz
YmlfaGFydF9wcm90ZWN0aW9uX3RlbXBfdW5tYXBfcmFuZ2UoKHVuc2lnbmVkIGxvbmcpc2htZW1f
YmFzZSwKPiArICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgdHJpZ19jb3VudCAqIHNpemVvZigqZW50cnkpKTsKPiArICAgICAgICAgICAg
ICAgICAgICAgICByZXR1cm4gcmV0Owo+ICsgICAgICAgICAgICAgICB9Cj4gICAgICAgICAgICAg
ICAgIHhtaXQtPmlkeCA9IGNwdV90b19sbGUodHJpZy0+aW5kZXgpOwo+Cj4gICAgICAgICB9Cj4g
QEAgLTgzOSw2ICs4NTksNyBAQCBpbnQgc2JpX2RidHJfZW5hYmxlX3RyaWcodW5zaWduZWQgbG9u
ZyB0cmlnX2lkeF9iYXNlLAo+ICAgICAgICAgdW5zaWduZWQgbG9uZyBpZHggPSB0cmlnX2lkeF9i
YXNlOwo+ICAgICAgICAgc3RydWN0IHNiaV9kYnRyX3RyaWdnZXIgKnRyaWc7Cj4gICAgICAgICBz
dHJ1Y3Qgc2JpX2RidHJfaGFydF90cmlnZ2Vyc19zdGF0ZSAqaHM7Cj4gKyAgICAgICBpbnQgcmV0
Owo+Cj4gICAgICAgICBocyA9IGRidHJfdGhpc2hhcnRfc3RhdGVfcHRyKCk7Cj4gICAgICAgICBp
ZiAoIWhzKQo+IEBAIC04NDcsNyArODY4LDkgQEAgaW50IHNiaV9kYnRyX2VuYWJsZV90cmlnKHVu
c2lnbmVkIGxvbmcgdHJpZ19pZHhfYmFzZSwKPiAgICAgICAgIGZvcl9lYWNoX3NldF9iaXRfZnJv
bShpZHgsICZ0cmlnX21hc2ssIGhzLT50b3RhbF90cmlncykgewo+ICAgICAgICAgICAgICAgICB0
cmlnID0gSU5ERVhfVE9fVFJJR0dFUihpZHgpOwo+ICAgICAgICAgICAgICAgICBzYmlfZHByaW50
ZigiJXM6IGVuYWJsZSB0cmlnZ2VyICVsdVxuIiwgX19mdW5jX18sIGlkeCk7Cj4gLSAgICAgICAg
ICAgICAgIGRidHJfdHJpZ2dlcl9lbmFibGUodHJpZyk7Cj4gKyAgICAgICAgICAgICAgIHJldCA9
IGRidHJfdHJpZ2dlcl9lbmFibGUodHJpZyk7Cj4gKyAgICAgICAgICAgICAgIGlmIChyZXQgIT0g
U0JJX1NVQ0NFU1MpCj4gKyAgICAgICAgICAgICAgICAgICAgICAgcmV0dXJuIHJldDsKPiAgICAg
ICAgIH0KPgo+ICAgICAgICAgcmV0dXJuIFNCSV9TVUNDRVNTOwo+IEBAIC04NTcsNiArODgwLDcg
QEAgaW50IHNiaV9kYnRyX3VwZGF0ZV90cmlnKHVuc2lnbmVkIGxvbmcgc21vZGUsCj4gICAgICAg
ICAgICAgICAgICAgICAgICAgIHVuc2lnbmVkIGxvbmcgdHJpZ19jb3VudCkKPiAgewo+ICAgICAg
ICAgdW5zaWduZWQgbG9uZyB0cmlnX2lkeCwgdGRhdGExOwo+ICsgICAgICAgaW50IHJldDsKPiAg
ICAgICAgIHVuaW9uIHNiaV9kYnRyX3NobWVtX2VudHJ5IGxvY2FsOwo+ICAgICAgICAgc3RydWN0
IHNiaV9kYnRyX3RyaWdnZXIgKnRyaWc7Cj4gICAgICAgICB1bmlvbiBzYmlfZGJ0cl9zaG1lbV9l
bnRyeSAqZW50cnk7Cj4gQEAgLTkyMiw3ICs5NDYsOSBAQCBpbnQgc2JpX2RidHJfdXBkYXRlX3Ry
aWcodW5zaWduZWQgbG9uZyBzbW9kZSwKPiAgICAgICAgICAgICAgICAgICAgICAgICByZXR1cm4g
U0JJX0VSUl9OT1RfU1VQUE9SVEVEOwo+Cj4gICAgICAgICAgICAgICAgIGRidHJfdHJpZ2dlcl9z
ZXR1cCh0cmlnLCAmbG9jYWwuZGF0YSk7Cj4gLSAgICAgICAgICAgICAgIGRidHJfdHJpZ2dlcl9l
bmFibGUodHJpZyk7Cj4gKyAgICAgICAgICAgICAgIHJldCA9IGRidHJfdHJpZ2dlcl9lbmFibGUo
dHJpZyk7Cj4gKyAgICAgICAgICAgICAgIGlmIChyZXQgIT0gU0JJX1NVQ0NFU1MpCj4gKyAgICAg
ICAgICAgICAgICAgICAgICAgcmV0dXJuIHJldDsKPiAgICAgICAgIH0KPgo+ICAgICAgICAgcmV0
dXJuIFNCSV9TVUNDRVNTOwo+IC0tCj4gMi4zNC4xCj4KPgo+IC0tCj4gb3BlbnNiaSBtYWlsaW5n
IGxpc3QKPiBvcGVuc2JpQGxpc3RzLmluZnJhZGVhZC5vcmcKPiBodHRwOi8vbGlzdHMuaW5mcmFk
ZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL29wZW5zYmkKCi0tIApvcGVuc2JpIG1haWxpbmcgbGlz
dApvcGVuc2JpQGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcv
bWFpbG1hbi9saXN0aW5mby9vcGVuc2JpCg==
