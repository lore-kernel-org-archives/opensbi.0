Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 006BA606A321
	for <opensbi@archiver.kernel.org>; Tue, 15 Dec 2026 14:16:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=k8FyKV8s;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=mibxhqkI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=NeBOJQC11y1vRBsxJWOwN43McoEa96sd+r1RS0k7Bpk=; b=k8FyKV8sk3pltl3YmEqi94IzZZ
	+QjfJjAM/Z4FPLJ3yAupiLb+sjWoVJx/Dzh2y4nrPACtN2iBC5qnATZpeB4uKbHiu9C11bQojJNgy
	L+XpASSgvqCmPW31fqR7kNNb5oUW2tmNGcl95cIJ8vMgG+fnwe6dY1DCSTmayVfZWCIlPnDgznCr4
	2CyH3ZhddHHd4f0CLA1gbziBQY2HC/OBB5Z8uMMm1//3UAdDI3WhVOU5EPZfEy9WXqau4bwjtSC5V
	hBk1DVJ5slobWwRPhqfqIXEW+aBhNI7bfg8Dz6hO4wE7ZRCoHOpPfjrZK4/BEjlg4XVQiKxduVBcy
	nstuxI5w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdTKc-0000000AoaD-0a8S;
	Tue, 15 Dec 2026 14:16:42 +0000
Received: from mail-wr1-x433.google.com ([2a00:1450:4864:20::433])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdTKY-0000000AoYc-45mB
	for opensbi@lists.infradead.org;
	Tue, 15 Dec 2026 14:16:40 +0000
Received: by mail-wr1-x433.google.com with SMTP id ffacd0b85a97d-498f5fa4f70so656980f8f.0
        for <opensbi@lists.infradead.org>; Tue, 15 Dec 2026 06:16:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797344197; cv=none;
        d=google.com; s=arc-20260327;
        b=INDsAPnqHABuUp+IFIjSUYc/sJpxZ0AQPwy4oUbSj9T6ZNWKhhAs2jKzakzUZE66rx
         z7cCp1ne30IHV4c2H2kD/znAkFFX7TSO7M1G36xISDEw6fJd9ZCE1aAB4ClppU/czDLi
         34A7Sc0er8OTnmU5WiP3Z1fHwY3eQ598qWgUsGaqL/iRtgMQlRbINhkrVjjZxuYi7IK4
         pI4HGx1K9jsyGfiFC5Jt+aYWlkuRTHFpivcOcEFu4IHFSzd83U52/xjOBNZcaJpbYV69
         SX4dNpoGi9U43Nh5hvAfNnVoWFzqN6QP761TWCFwtYjc4aT3ICnOaWBUifGfD8tCGjMb
         u1Ow==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=IEDeUeJvcrR0Mc1efjuVi9v5ewkWE938ok9EoSQkZWc=;
        fh=nkyX/JM3OFL3IpAmTdzLkZrt3LWyIIRhQrJ1dYBpdl8=;
        b=gJUjtV3xFZ+216peiAoxEYHoDAWCIMOTEYza1n2SuSO3E6/yqrAno/SWF53qJtabvE
         VTOTKZ4QclNHXvaOZF6pRGPvwHjlkV1+LKBrZYgUlhBBgWAFLn7qGLg4bPfn3pouSKbd
         HA/l+QSodR1zCWltinUFLjhL0NCIeRe74ApO0N09mcRVd7gLgG09f48HD+HLHS0d/689
         +MqNW28kdXodLGrmPhSpcRx0pfbXdDBAsWAsugSyrBddPTEOIdttsFBUcuIpy0przkrU
         bw8NDLzHLJG1OQQZ33i/qNyq5bXr9atv8q8ky6IHlAk/CVI/XctDKlPXWCzqOiSmHa2e
         TNww==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1797344197; x=1797948997; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IEDeUeJvcrR0Mc1efjuVi9v5ewkWE938ok9EoSQkZWc=;
        b=mibxhqkIWy1Vya8oUjU7OHXgIeJkvjvyB1AhjA+GdzZ6m2m9eMS5q9u3MuITIVfgom
         as4PVcWgyVZJ+yXIbNpyUAGMVCZXURpEOWP77Rxl+Q093zlrZH1DwOB6DVEsbmDWcte8
         Nb+KwlkqZy8/eYD3ogIb9+v1+snBPTBLHvR6WcRUOEyfKoevreKeEVO7cj8x8sCcUMyq
         RV0vI4h4FuyFfJblxHMo4cC1OYzHzMNcOMphfACOXMMt5z7XgryXD4+fq2wKOBLS3scF
         H1/9NIDs2jSozf9VzRpgMgpEdNKhD//v9zR6X4hkvw38HHzruWr7wHGveUIkWr0I/BE+
         xAfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797344197; x=1797948997;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IEDeUeJvcrR0Mc1efjuVi9v5ewkWE938ok9EoSQkZWc=;
        b=oaFrIFNYXxK6RdflDvIW4UYCSLOm4j5Q7/V3aMfqWMgzkFEuZ343cdy4Q0MRXAuldX
         k0sDGvrJBhc2T4yBSlTh9FEjbU3OqMHz611asXyVzlkSs0+aLt1YqSb3QkoJvO46NSOu
         rh3YeMNkQ/P7L+V/XimM92W1lYsO1+9NugMtk49+NGjzV/9AuSNtKeKPSnns0S6T24Sw
         EmmECCpYlcD8ulzEcfN/J0HuYG8rtMLflKvdIWw5CZX4l7sm20CQs4ED+GyftouAF5nn
         3ZWBrEjxFnBqm9kwj1nx5kvNyY/T9RfB7vU9fICgO6RGTlKuBtJYhuP3S0hzOnfUzc13
         3PYQ==
X-Gm-Message-State: AB4q+uHczqcCddAzbI1c6Q1LRFAE0IYaM0keXKYCsbhacWqVCkTn+fiD
	b6V9O0G8FZRw1/IZM0lvkqeoiRKEwhLwmHucqMd0l0mV/BtJynr80zVvfd9WXqKJN5RMCoyEezu
	JaFCiR9uIBLebGMc1k4go9KfDC1WXpq9FX0dgkyD3YA==
X-Gm-Gg: AZFdTZemYRxz1K/BljzxI+ei+TKz1is5sowkKGgY5FvKRw6sID4ri5JpkbDd9HnK1qf
	cC4OeDyICSv2zHJYWwMYbdsNYey+XzpEzwpG5fNifZRUDkh+1bC2oSgAosJ9Mgdu/h9t78dmmYT
	yDUA9GXIPv0NGfJePRD/3fChisJ5S90xrl1gOoiF3lfCZkg/VbGd3cu7L5TFObrqznSy3wJLT0a
	k720L64wbWFx6on9WIgRXHwSDsKr4rXyxhEOb9R60C173oc4fVnvP0lKLSX1WZ6QDyaKd197KSz
	6LlcAtunXJ0CzP9XcQuG5i0AUf560IV2ZD3NbpMjA9556f1Kh0AneNc1nfmJOrWaDkSpoYiZF72
	K/oGosqIju9Ez/xcc68d2oc6o5lKFJASeQKVoCl76Zf3JjeS3s1aN3WyxxnY5tEN6QpHoSj1oVh
	xlWpQF2xramUa4Z0ogkIuMicizs6GDSa3ra8a/YWG/0Yxdgabx6mtMKFwH/IYoE0aXt61F6XzNr
	s8mZg==
X-Received: by 2002:a05:6000:186d:b0:485:8cc8:1f5f with SMTP id
 ffacd0b85a97d-4e55a8ce594mr16549662f8f.42.1797344194726; Tue, 15 Dec 2026
 06:16:34 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261119155511.1204901-1-liutong@iscas.ac.cn> <20261119155511.1204901-3-liutong@iscas.ac.cn>
In-Reply-To: <20261119155511.1204901-3-liutong@iscas.ac.cn>
From: Anup Patel <anup@brainfault.org>
Date: Tue, 15 Dec 2026 19:46:22 +0530
X-Gm-Features: Aa3M54rZcLpXFB6qsMO1tTIEtU21WpqW84GHt60TcErgc_-otFQzlDTqobOI_NM
Message-ID: <CAAhSdy0i+o-1tN6Hm8MA6u2TN6Hfg13Spyv4npUuxGdJF7SVsw@mail.gmail.com>
Subject: Re: [PATCH 2/2] lib: sbi: pmp: do not grant a NAPOT block outside the
 caller's range
To: liutong <liutong@iscas.ac.cn>
Cc: opensbi@lists.infradead.org, himanshu.chauhan@oss.qualcomm.com, 
	sebasjosue84@gmail.com
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_061639_279919_037EC407 
X-CRM114-Status: GOOD (  26.95  )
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

T24gVGh1LCBOb3YgMTksIDIwMjYgYXQgOToyNeKAr1BNIGxpdXRvbmcgPGxpdXRvbmdAaXNjYXMu
YWMuY24+IHdyb3RlOgo+Cj4gc2JpX2hhcnRfc21lcG1wX3RlbXBfbWFwX3JhbmdlKCkgZ3Jvd3Mg
dGhlIFBNUCBvcmRlciB1bnRpbCBvbmUgbmF0dXJhbGx5Cj4gYWxpZ25lZCBibG9jayBjb250YWlu
cyB0aGUgcmVxdWVzdGVkIHJhbmdlLiBUaGUgYmxvY2sgaXMgYWxpZ25lZCBkb3duLAo+IHNvIGl0
IGNhbiBleHRlbmQgYmVsb3cgdGhlIHJhbmdlIHRoZSBjYWxsZXIgdmFsaWRhdGVkLCBhbmQgbm90
aGluZwo+IGNoZWNrcyB0aGUgcmVzdWx0Lgo+Cj4gVGhlIGVudHJ5IGhhcyB0aGUgbG93ZXN0IGlu
ZGV4LCB3aGljaCBnaXZlcyBpdCB0aGUgaGlnaGVzdCBwcmlvcml0eSwgYW5kCj4gaXQgaXMgcHJv
Z3JhbW1lZCB3aXRoIHRoZSBTbWVwbXAgc2hhcmVkLWRhdGEgZW5jb2RpbmcsIHdoaWNoIGdyYW50
cwo+IGV4ZWN1dGUgcGVybWlzc2lvbiB0byBubyBtb2RlLiBBIGJsb2NrIHRoYXQgcmVhY2hlcyB0
aGUgZmlybXdhcmUKPiB0aGVyZWZvcmUgdGFrZXMgTS1tb2RlJ3MgZXhlY3V0ZSBwZXJtaXNzaW9u
IG9uIGl0cyBvd24gdGV4dCBhd2F5LCBhbmQKPiB0aGUgaGFydCBmYXVsdHMgb24gdGhlIG5leHQg
aW5zdHJ1Y3Rpb24gZmV0Y2guIG10dmVjIHBvaW50cyBpbnRvIHRoZQo+IHNhbWUgdGV4dCwgc28g
dGhlIHRyYXAgZW50cnkgZmF1bHRzIGFzIHdlbGwgYW5kIHRoZSBoYXJ0IHN0b3BzIHdpdGhvdXQK
PiBhIGRpYWdub3N0aWMuCj4KPiBCb3RoIHRoZSBiYXNlIGFuZCB0aGUgc2l6ZSBjb21lIGZyb20g
dGhlIGNhbGxlci4gQSBzaXplIG9mIHplcm8gaXMgYQo+IGxlZ2FsIHJlcXVlc3QgdGhhdCBtYWtl
cyBhZGRyICsgc2l6ZSAtIDEgd3JhcCBhbmQgZm9yY2VzIGEgYmxvY2sgYmVsb3cKPiBhZGRyLCBz
byByZXR1cm4gZWFybHkgZm9yIGl0IHJhdGhlciB0aGFuIGRlY2xpbmluZyBpdC4KPgo+IFJlamVj
dCBhIGJsb2NrIHRoYXQgaXMgbm90IGVudGlyZWx5IHdpdGhpbiB3aGF0IFMtbW9kZSBtYXkgYWNj
ZXNzLgo+Cj4gRml4ZXM6IDZlNDRlZjY4NmE5YiAoImxpYjogc2JpOiBBZGQgZnVuY3Rpb25zIHRv
IG1hcC91bm1hcCBzaGFyZWQgbWVtb3J5IikKPiBTaWduZWQtb2ZmLWJ5OiBsaXV0b25nIDxsaXV0
b25nQGlzY2FzLmFjLmNuPgo+IC0tLQo+ICBsaWIvc2JpL3NiaV9oYXJ0X3BtcC5jIHwgMTkgKysr
KysrKysrKysrKysrKystLQo+ICAxIGZpbGUgY2hhbmdlZCwgMTcgaW5zZXJ0aW9ucygrKSwgMiBk
ZWxldGlvbnMoLSkKPgo+IGRpZmYgLS1naXQgYS9saWIvc2JpL3NiaV9oYXJ0X3BtcC5jIGIvbGli
L3NiaS9zYmlfaGFydF9wbXAuYwo+IGluZGV4IGM1MzA3MzlmLi41NzhiMTNkZiAxMDA2NDQKPiAt
LS0gYS9saWIvc2JpL3NiaV9oYXJ0X3BtcC5jCj4gKysrIGIvbGliL3NiaS9zYmlfaGFydF9wbXAu
Ywo+IEBAIC0yMyw3ICsyMyw3IEBAIHN0YXRpYyBpbnQgaGFydF9wbXBfcmVhZChwbXBfdCAqcG1w
LCB1bnNpZ25lZCBpbnQgbikKPgo+ICAgICAgICAgLyogY2hlY2sgcGFyYW1ldGVycyAqLwo+ICAg
ICAgICAgaWYgKG4gPj0gUE1QX0NPVU5UKQo+IC0gICAgICAgICAgICAgICByZXR1cm4gU0JJX0VJ
TlZBTDsKPiArICAgICAgICAgICAgICAgcmV0dXJuIFNCSV9FRkFJTDsKClVucmVsYXRlZCBjaGFu
Z2Ugd2hpY2ggbXVzdCBub3QgYmUgcGFydCBvZiB0aGlzIHBhdGNoLgoKPgo+ICAgICAgICAgLyog
Y2FsY3VsYXRlIFBNUCByZWdpc3RlciBhbmQgb2Zmc2V0ICovCj4gICNpZiBfX3Jpc2N2X3hsZW4g
PT0gMzIKPiBAQCAtNTEsNyArNTEsNyBAQCBzdGF0aWMgaW50IGhhcnRfcG1wX3dyaXRlKHBtcF90
ICpwbXAsIHVuc2lnbmVkIGludCBuKQo+Cj4gICAgICAgICAvKiBjaGVjayBwYXJhbWV0ZXJzICov
Cj4gICAgICAgICBpZiAobiA+PSBQTVBfQ09VTlQpCj4gLSAgICAgICAgICAgICAgIHJldHVybiBT
QklfRUlOVkFMOwo+ICsgICAgICAgICAgICAgICByZXR1cm4gU0JJX0VGQUlMOwoKVW5yZWxhdGVk
IGNoYW5nZSB3aGljaCBtdXN0IG5vdCBiZSBwYXJ0IG9mIHRoaXMgcGF0Y2guCgo+Cj4gICAgICAg
ICAvKiBjYWxjdWxhdGUgUE1QIHJlZ2lzdGVyIGFuZCBvZmZzZXQgKi8KPiAgI2lmIF9fcmlzY3Zf
eGxlbiA9PSAzMgo+IEBAIC0zMzcsNiArMzM3LDEwIEBAIHN0YXRpYyBpbnQgc2JpX2hhcnRfc21l
cG1wX3RlbXBfbWFwX3JhbmdlKHN0cnVjdCBzYmlfc2NyYXRjaCAqc2NyYXRjaCwKPiAgICAgICAg
IGlmIChzYmlfaGFydF9pc19wbXBfZW5hYmxlZChTQklfU01FUE1QX1JFU1ZfRU5UUlkpKQo+ICAg
ICAgICAgICAgICAgICByZXR1cm4gU0JJX0VOT1NQQzsKPgo+ICsgICAgICAgLyogQW4gZW1wdHkg
cmFuZ2UgbmVlZHMgbm8gZW50cnksIGFuZCBhZGRyICsgc2l6ZSAtIDEgd291bGQgd3JhcC4gKi8K
PiArICAgICAgIGlmICghc2l6ZSkKPiArICAgICAgICAgICAgICAgcmV0dXJuIFNCSV9PSzsKPiAr
Cj4gICAgICAgICBmb3IgKG9yZGVyID0gTUFYKHNiaV9oYXJ0X3BtcF9sb2cyZ3JhbihzY3JhdGNo
KSwgbG9nMnJvdW5kdXAoc2l6ZSkpOwo+ICAgICAgICAgICAgICBvcmRlciA8PSBfX3Jpc2N2X3hs
ZW47IG9yZGVyKyspIHsKPiAgICAgICAgICAgICAgICAgaWYgKG9yZGVyIDwgX19yaXNjdl94bGVu
KSB7Cj4gQEAgLTM1MSw2ICszNTUsMTcgQEAgc3RhdGljIGludCBzYmlfaGFydF9zbWVwbXBfdGVt
cF9tYXBfcmFuZ2Uoc3RydWN0IHNiaV9zY3JhdGNoICpzY3JhdGNoLAo+ICAgICAgICAgICAgICAg
ICB9Cj4gICAgICAgICB9Cj4KPiArICAgICAgIC8qCj4gKyAgICAgICAgKiBUaGUgYmxvY2sgaXMg
YWxpZ25lZCBkb3duLCBzbyBpdCBjYW4gcmVhY2ggYmVsb3cgdGhlIHJhbmdlIHRoZQo+ICsgICAg
ICAgICogY2FsbGVyIHZhbGlkYXRlZC4gSXQgaXMgcHJvZ3JhbW1lZCBpbnRvIHRoZSBsb3dlc3Qg
bnVtYmVyZWQgUE1QCj4gKyAgICAgICAgKiBlbnRyeSBhbmQgY2FycmllcyBubyBleGVjdXRlIHBl
cm1pc3Npb24sIHNvIGEgYmxvY2sgdGhhdCBjb3ZlcnMKPiArICAgICAgICAqIHRoZSBmaXJtd2Fy
ZSByZXZva2VzIE0tbW9kZSdzIGFjY2VzcyB0byBpdHMgb3duIHRleHQuCj4gKyAgICAgICAgKi8K
PiArICAgICAgIGlmICghc2JpX2RvbWFpbl9jaGVja19hZGRyX3JhbmdlKHNiaV9kb21haW5fdGhp
c2hhcnRfcHRyKCksIGJhc2UsCj4gKyAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAxVUwgPDwgb3JkZXIsIFBSVl9TLAo+ICsgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgU0JJX0RPTUFJTl9SRUFEIHwgU0JJX0RPTUFJTl9XUklURSkpCj4gKyAgICAg
ICAgICAgICAgIHJldHVybiBTQklfRUZBSUw7Cj4gKwo+ICAgICAgICAgc2JpX3BsYXRmb3JtX3Bt
cF9zZXQoc2JpX3BsYXRmb3JtX3B0cihzY3JhdGNoKSwgU0JJX1NNRVBNUF9SRVNWX0VOVFJZLAo+
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgU0JJX0RPTUFJTl9NRU1SRUdJT05fU0hBUkVE
X1NVUldfTVJXLAo+ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgcG1wX2ZsYWdzLCBiYXNl
LCBvcmRlcik7Cj4gLS0KPiAyLjM0LjEKPgoKSSBoYXZlIGRyb3BwZWQgYWJvdmUgdW5yZWxhdGVk
IGNoYW5nZXMgYXQgdGhlIHRpbWUgb2YgbWVyZ2luZy4KClJldmlld2VkLWJ5OiBBbnVwIFBhdGVs
IDxhbnVwQGJyYWluZmF1bHQub3JnPgoKQXBwbGllZCB0aGlzIHBhdGNoIHRvIHRoZSByaXNjdi9v
cGVuc2JpIHJlcG8uCgpUaGFua3MsCkFudXAKCi0tIApvcGVuc2JpIG1haWxpbmcgbGlzdApvcGVu
c2JpQGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1h
bi9saXN0aW5mby9vcGVuc2JpCg==
