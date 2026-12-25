Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 648A4606A31A
	for <opensbi@archiver.kernel.org>; Fri, 25 Dec 2026 04:09:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NAdNkRlG;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=vhWQMiaH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=8Kc5Jpnd3xSruVLYBQ73xlrlsZxbkZaOYP8JBXd2ihw=; b=NAdNkRlGo8g7sQZ1YyWAp9aK5V
	U307duxwc2OJcyS4QsZ0pSM9lpHujbw1Oy8IkoMqEQtHZOKVwvXuE7c8AzFv4RfyqRqHEC2sBLl4l
	od7nbdyWJr+d70WqrVBDNMnBCyx9J9Xk5k1yc/npG1yxleT1j2Ht+KmQPEPMTlSUliDuons2oUyM4
	MiTkDU22L2A9iBCeN9KPvrJ2653549ugu8OWFAvUi/1rslFfWYwNVeob04IZsO1QRfM48bKKXmKUg
	4L9Q6ceVfwxdjfBO12xKUpaz17FWvnnJALr44ZXggooV1GEVryzGWQrJ/JVDygDuc+Q/03NlYcfC9
	7W2k9exQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgwcB-0000000FxmX-47an;
	Fri, 25 Dec 2026 04:09:11 +0000
Received: from mail-wm1-x32f.google.com ([2a00:1450:4864:20::32f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgwc8-0000000Fxkh-4Bp7
	for opensbi@lists.infradead.org;
	Fri, 25 Dec 2026 04:09:10 +0000
Received: by mail-wm1-x32f.google.com with SMTP id 5b1f17b1804b1-4bdd1aca78bso20606655e9.3
        for <opensbi@lists.infradead.org>; Thu, 24 Dec 2026 20:09:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798171746; cv=none;
        d=google.com; s=arc-20260327;
        b=kPRM3HeWoLb2lskm2HzG35Z6n1SGaNKXTuhjixJuZnrRwhBWxzjccXGCYn1q92ciXV
         zbe72iyPT9DCa8Wwl1b/kjtunHGBto94gVnwaOZAtvTJ17UijOnn8qyILl1/3mG8pvrt
         h2fL4drsayp99WxSSyQbAYz9Ov+ibGGAUmmKD05/Y4JvbgnAKgYLYNILFL5GohtHedqf
         V70KDaJCwrL8HSAG2AdDk8/ahTGGQXaYSdX+qJN3fLaQ/zBLMTLVe5gOY/EZP0yW8+z/
         OLUfG8SI02zlyfA3NumE1Q7x8CS7YU2iXiEos1rXidbLMzXY7Z0kIPe4XYuH7fttdZS3
         e3yQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=z6JvfwIWlm8x8wY+wobgQ45Hhvmwq/H4Z5J/YbvKTjw=;
        fh=0zT0KIhzoSwcNHB1qjkFnm3a0fIlWkoMaRsX5JMO/sA=;
        b=igi1ZlSI89bgJbVSELmB9w/gzlqCRIluUJ4k8fbwHz6336hyAsboxUiOznhY4LhFlL
         Js5ZLJDzNYW2Fm60w+CI48m6UFhfqErYOTopcjSgxs4z41wtmmU8pmzxb7KZQYrg0Pwn
         3NEUqUZGbv4l+BRmk0ecK9HYdkA4ARaVsTIPgk7JbnCo8jQoTqqRJPlDAZhGn+WlcKAG
         2VvmS/2CuUP70Pve7ZtknJnCeypnDvRAPB1GZn76ch9EF49mzTTbba07/LBfi1BBXDD2
         9eUqFx4DKnpwZjp+XJ2de1a5YRSTkHRLCIwW1BqEMrInLekHHAMt/MRbQROKpI1fgWiV
         2v0Q==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1798171746; x=1798776546; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=z6JvfwIWlm8x8wY+wobgQ45Hhvmwq/H4Z5J/YbvKTjw=;
        b=vhWQMiaHPU/V4on11erPt9jcMfNlKmNq3dVhzr9NJGY4q9y6UQ+P/4T04ikr4C9Tyi
         DkjbA00ATXel058JghprKPF0LTkJxHMEF9QOWi6JpKgOJjuxXe8JoxZ5g7w+ptcY1F8s
         oXCAqs5N7o/a3bU1mbnq82KIKo6gRg5tU/d8oR/Y1ZqvXtkcVpvVcDQsobvT3yMRrpDY
         OGI8RkRVOIggV2F3BNK/c182d4WYdhETwVmzXQk5Umzwtk837Fr12n+3/B8lp69JlbIK
         cL+RoIEYFxc1PRjzbeFtKn/4z1xaANufitQ9u8NrInO02HzbgFCyBnytwJeXqVFqW+Uu
         D6bg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798171746; x=1798776546;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=z6JvfwIWlm8x8wY+wobgQ45Hhvmwq/H4Z5J/YbvKTjw=;
        b=AZs2mapveUkkWto90v8tnwEnvKM9Q7iODx/Sa7BEAjSBvJYLhlwaC82L/213McldyQ
         +rGzoowI0qfb3qA3HpQN69ReS7z2r05kTkQwpJ4nxwTcMye4RxNNB5HrqF7+d1dDAg9Q
         c9fJMdpjl/il+c1jJRQH8YaYE+LrRztM72iwBAQNZO2y2oHy1iJC7d74KaeXsQGCQvuU
         lGMlTotuxEn+zmO/7XYSYzK76wCQIqGYNPYh8pUnUVyG3dZWUlOyh5pudKfnF+Fo99v/
         Qp1ug/5RBHSCht8wtRkXkj4RuD32/VgR512JlwCDyT58IzG3NkFCnmCdjpEHxSf/Fsa3
         b+ng==
X-Gm-Message-State: AB4q+uGd4WGjbVahU4g6wVM7HGNDl6KpiaMBgwEsxVn7cyFq5/Zh7rU0
	o2lFP6y7KRkYV771U3SNDDhnCaYzdlyAbxMrP5i21W99jk3vFsHpCE98CDbVTceSkK2HQiqmGTC
	9pr33a8QJlbqk7aaBhvJrM1zdogOZD6NPbGSf33+24X0nqRyfQ2g9Lq4=
X-Gm-Gg: AZFdTZf+KD0jJO18vz8LqcwmbDhwbPqVL3/bBOfwC+qkjQiPIEJBpedxeU75URc6cAA
	gVtjo7oKcjtYRb/3tOOJN2QYh7+2jdGsgX6QxkNXoMHAqLZtFuZDDgzmxI894/NWvRxMmlQg2Vp
	x06mLPsBV7niWqQTb+BtMJpAVIW5FgsSjW2RN4fmtXk/G6PRsdNzPVisH4YI2uJ+fz8t83axjHi
	tmM/uAGfbHJRRAOfYhT1lXcs/JsI7lBpcQ6IiTXmPNDQfSx3ZqmdmstQfHhxWtLqktj0hoyQlP6
	G3Pq6RurCP8MGEck9S39aYJ70em7ou5gnYZq1VJDdy6ZI4b6bMy5c3geKbI8vkUvjQMS6UDWucr
	fXZzJrbvwQQdFSsfuGtvOD6kqhZb0sb0KhKmmbDI50PQ+TYcSy03iSKD2pFmJS8erwztTecUws7
	kC7oFLpApIveCEEKVjOQiWJsA40X75K+W2jeUvtT3uk8acp3QDJsGMiGLM36f38IabaB7E8vUmA
	wFE
X-Received: by 2002:a05:600c:c096:b0:4bd:c6db:18ab with SMTP id
 5b1f17b1804b1-4bdcf8c0893mr149775905e9.14.1798171746024; Thu, 24 Dec 2026
 20:09:06 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261208002855.4002960-1-samuel.holland@sifive.com> <20261208002855.4002960-6-samuel.holland@sifive.com>
In-Reply-To: <20261208002855.4002960-6-samuel.holland@sifive.com>
From: Anup Patel <anup@brainfault.org>
Date: Fri, 25 Dec 2026 09:38:49 +0530
X-Gm-Features: Aa3M54q26semcvZk-u3HRSnxLlFQnqLaWbiJMkeQ-XsN1tYPHxsQ37mH6BynfxI
Message-ID: <CAAhSdy0WxozMqX17_zFX0bgv65X78uf2buv4koc8W9bFo1q9Kw@mail.gmail.com>
Subject: Re: [PATCH 5/5] lib: sbi_heap: Add support for growing heaps
To: Samuel Holland <samuel.holland@sifive.com>
Cc: opensbi@lists.infradead.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_200909_075823_5FE2465C 
X-CRM114-Status: GOOD (  27.45  )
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

T24gVHVlLCBEZWMgOCwgMjAyNiBhdCA1OjU54oCvQU0gU2FtdWVsIEhvbGxhbmQgPHNhbXVlbC5o
b2xsYW5kQHNpZml2ZS5jb20+IHdyb3RlOgo+Cj4gVGhpcyBjbGVhbmx5IHNlcGFyYXRlcyB0aGUg
dHdvIHN0ZXBzIG9mIGNyZWF0aW5nIGEgaGVhcCBhbmQgYWRkaW5nIGEKPiBiYWNraW5nIG1lbW9y
eSBhcmVhIHRvIGl0LiBUaGUgaW5pdGlhbCBzZXQgb2Ygbm9kZXMgY29tZXMgZnJvbSB0aGUgbmV3
Cj4gbWVtb3J5IGFyZWEgaW5zdGVhZCBvZiBiZWluZyBzdG9yZWQgaW4gdGhlIGBzdHJ1Y3Qgc2Jp
X2hlYXBfY29udHJvbGAsCj4gc28gYWRkaW5nIHRoZSBmaXJzdCBtZW1vcnkgYXJlYSBpcyBub3Qg
c3BlY2lhbC4gc2JpX2hlYXBfYWxsb2NfbmV3KCkKPiBub3cgcmV0dXJucyB3aXRoIHRoZSBgc3Ry
dWN0IHNiaV9oZWFwX2NvbnRyb2xgIGluaXRpYWxpemVkLgo+Cj4gVGhpcyBpcyB1c2VmdWwgZm9y
IGJvdGggdGhlIGdsb2JhbCBoZWFwLCBzbyBtZW1vcnkgcmVjbGFpbWVkIGFmdGVyIGNvbGQKPiBi
b290IGNhbiBiZSByZXVzZWQgYXMgbm9ybWFsIGhlYXAgbWVtb3J5OyBhbmQgc28gdGhhdCBjdXN0
b20gaGVhcHMgZm9yCj4gcHVycG9zZXMgc3VjaCBhcyBTbW1wdCB0YWJsZSBhbGxvY2F0aW9uIGNh
biBiZSBzaXplZCBtb3JlIGR5YW5taWNhbGx5Lgo+Cj4gU2lnbmVkLW9mZi1ieTogU2FtdWVsIEhv
bGxhbmQgPHNhbXVlbC5ob2xsYW5kQHNpZml2ZS5jb20+CgpMR1RNLgoKUmV2aWV3ZWQtYnk6IEFu
dXAgUGF0ZWwgPGFudXBAYnJhaW5mYXVsdC5vcmc+CgpBcHBsaWVkIHRoaXMgcGF0Y2ggdG8gdGhl
IHJpc2N2L29wZW5zYmkgcmVwby4KClRoYW5rcywKQW51cAoKCj4gLS0tCj4KPiAgaW5jbHVkZS9z
Ymkvc2JpX2hlYXAuaCB8ICA2ICsrKy0tCj4gIGxpYi9zYmkvc2JpX2hlYXAuYyAgICAgfCA1NSAr
KysrKysrKysrKysrKysrKysrKysrKysrKystLS0tLS0tLS0tLS0tLS0KPiAgMiBmaWxlcyBjaGFu
Z2VkLCA0MCBpbnNlcnRpb25zKCspLCAyMSBkZWxldGlvbnMoLSkKPgo+IGRpZmYgLS1naXQgYS9p
bmNsdWRlL3NiaS9zYmlfaGVhcC5oIGIvaW5jbHVkZS9zYmkvc2JpX2hlYXAuaAo+IGluZGV4IGFj
MjM2MjdkLi4wYjY5MWE3OSAxMDA2NDQKPiAtLS0gYS9pbmNsdWRlL3NiaS9zYmlfaGVhcC5oCj4g
KysrIGIvaW5jbHVkZS9zYmkvc2JpX2hlYXAuaAo+IEBAIC03NiwxMCArNzYsMTIgQEAgc3RhdGlj
IGlubGluZSB2b2lkIHNiaV9mcmVlKHZvaWQgKnB0cikKPiAgLyoqIEdldCBzaXplIGFuZCB1c2Fn
ZSBpbmZvcm1hdGlvbiBmb3IgYSBnaXZlbiBoZWFwIGFyZWEgKi8KPiAgdm9pZCBzYmlfaGVhcF9n
ZXRfaW5mbyhzdHJ1Y3Qgc2JpX2hlYXBfY29udHJvbCAqaHBjdHJsLCBzdHJ1Y3Qgc2JpX2hlYXBf
aW5mbyAqaW5mbyk7Cj4KPiArLyoqIEFkZCBtZW1vcnkgdG8gYSBoZWFwIGFyZWEgKi8KPiAraW50
IHNiaV9oZWFwX2dyb3coc3RydWN0IHNiaV9oZWFwX2NvbnRyb2wgKmhwY3RybCwgdW5zaWduZWQg
bG9uZyBiYXNlLCB1bnNpZ25lZCBsb25nIHNpemUpOwo+ICsKPiAgLyoqIEluaXRpYWxpemUgaGVh
cCBhcmVhICovCj4gIGludCBzYmlfaGVhcF9pbml0KHN0cnVjdCBzYmlfc2NyYXRjaCAqc2NyYXRj
aCk7Cj4gLWludCBzYmlfaGVhcF9pbml0X25ldyhzdHJ1Y3Qgc2JpX2hlYXBfY29udHJvbCAqaHBj
dHJsLCB1bnNpZ25lZCBsb25nIGJhc2UsCj4gLSAgICAgICAgICAgICAgICAgICAgICB1bnNpZ25l
ZCBsb25nIHNpemUpOwo+ICsKPiAgaW50IHNiaV9oZWFwX2FsbG9jX25ldyhzdHJ1Y3Qgc2JpX2hl
YXBfY29udHJvbCAqKmhwY3RybCk7Cj4KPiAgI2VuZGlmCj4gZGlmZiAtLWdpdCBhL2xpYi9zYmkv
c2JpX2hlYXAuYyBiL2xpYi9zYmkvc2JpX2hlYXAuYwo+IGluZGV4IDViMGY4MDhkLi4zYzVhYTU0
MiAxMDA2NDQKPiAtLS0gYS9saWIvc2JpL3NiaV9oZWFwLmMKPiArKysgYi9saWIvc2JpL3NiaV9o
ZWFwLmMKPiBAQCAtNDAsNyArNDAsNiBAQCBzdHJ1Y3Qgc2JpX2hlYXBfY29udHJvbCB7Cj4gICAg
ICAgICBzdHJ1Y3Qgc2JpX2RsaXN0IGZyZWVfbm9kZV9saXN0IEdVQVJERURfQlkoJmxvY2spOwo+
ICAgICAgICAgc3RydWN0IHNiaV9kbGlzdCBmcmVlX3NwYWNlX2xpc3QgR1VBUkRFRF9CWSgmbG9j
ayk7Cj4gICAgICAgICBzdHJ1Y3Qgc2JpX2RsaXN0IHVzZWRfc3BhY2VfbGlzdCBHVUFSREVEX0JZ
KCZsb2NrKTsKPiAtICAgICAgIHN0cnVjdCBoZWFwX25vZGUgaW5pdF9mcmVlX3NwYWNlX25vZGUg
R1VBUkRFRF9CWSgmbG9jayk7Cj4gIH07Cj4KPiAgc3RydWN0IHNiaV9oZWFwX2NvbnRyb2wgZ2xv
YmFsX2hwY3RybDsKPiBAQCAtMjQxLDMzICsyNDAsNDcgQEAgdm9pZCBzYmlfaGVhcF9nZXRfaW5m
byhzdHJ1Y3Qgc2JpX2hlYXBfY29udHJvbCAqaHBjdHJsLCBzdHJ1Y3Qgc2JpX2hlYXBfaW5mbyAq
aW4KPiAgICAgICAgIHNwaW5fdW5sb2NrKCZocGN0cmwtPmxvY2spOwo+ICB9Cj4KPiAtaW50IHNi
aV9oZWFwX2luaXRfbmV3KHN0cnVjdCBzYmlfaGVhcF9jb250cm9sICpocGN0cmwsIHVuc2lnbmVk
IGxvbmcgYmFzZSwKPiAtICAgICAgICAgICAgICAgICAgICAgdW5zaWduZWQgbG9uZyBzaXplKSBO
T19USFJFQURfU0FGRVRZX0FOQUxZU0lTCj4gK2ludCBzYmlfaGVhcF9ncm93KHN0cnVjdCBzYmlf
aGVhcF9jb250cm9sICpocGN0cmwsIHVuc2lnbmVkIGxvbmcgYmFzZSwgdW5zaWduZWQgbG9uZyBz
aXplKQo+ICsgICAgICAgTVVTVF9OT1RfSE9MRCgmaHBjdHJsLT5sb2NrKQo+ICB7Cj4gICAgICAg
ICB1bnNpZ25lZCBsb25nIGVuZCwgdW5hbGlnbmVkX3NpemUgPSBzaXplOwo+ICAgICAgICAgc3Ry
dWN0IGhlYXBfbm9kZSAqbjsKPgo+IC0gICAgICAgZW5kID0gKGJhc2UgKyBzaXplKSAmIC1IRUFQ
X0FMTE9DX0FMSUdOOwo+ICsgICAgICAgLyogQWxsb2NhdGUgYSBiYXRjaCBvZiBub2RlcyB1cCBm
cm9udCB0byBib290c3RyYXAgdGhlIGxpc3RzICovCj4gKyAgICAgICBlbmQgPSAoYmFzZSArIHNp
emUgLSBIRUFQX05PREVfQkFUQ0hfVE9UQUxfU0laRSkgJiAtSEVBUF9BTExPQ19BTElHTjsKPiAg
ICAgICAgIGJhc2UgPSBCSVRfQUxJR04oYmFzZSwgSEVBUF9BTExPQ19BTElHTik7Cj4gICAgICAg
ICBzaXplID0gZW5kIC0gYmFzZTsKPiAtICAgICAgIGlmIChiYXNlID4gZW5kIHx8IHNpemUgPD0g
SEVBUF9OT0RFX0JBVENIX1RPVEFMX1NJWkUpCj4gKyAgICAgICBpZiAoYmFzZSA+IGVuZCkKPiAg
ICAgICAgICAgICAgICAgcmV0dXJuIFNCSV9FSU5WQUw7Cj4KPiAtICAgICAgIC8qIEluaXRpYWxp
emUgaGVhcCBjb250cm9sICovCj4gLSAgICAgICBTUElOX0xPQ0tfSU5JVChocGN0cmwtPmxvY2sp
Owo+IC0gICAgICAgaHBjdHJsLT5zaXplID0gdW5hbGlnbmVkX3NpemU7Cj4gLSAgICAgICBocGN0
cmwtPnJlc3YgPSB1bmFsaWduZWRfc2l6ZSAtIHNpemU7Cj4gLSAgICAgICBTQklfSU5JVF9MSVNU
X0hFQUQoJmhwY3RybC0+ZnJlZV9ub2RlX2xpc3QpOwo+IC0gICAgICAgU0JJX0lOSVRfTElTVF9I
RUFEKCZocGN0cmwtPmZyZWVfc3BhY2VfbGlzdCk7Cj4gLSAgICAgICBTQklfSU5JVF9MSVNUX0hF
QUQoJmhwY3RybC0+dXNlZF9zcGFjZV9saXN0KTsKPiAtCj4gLSAgICAgICAvKiBQcmVwYXJlIGZy
ZWUgc3BhY2UgbGlzdCAqLwo+IC0gICAgICAgbiA9ICZocGN0cmwtPmluaXRfZnJlZV9zcGFjZV9u
b2RlOwo+ICsgICAgICAgLyogVXNlIHRoZSBmaXJzdCBub2RlIGZyb20gdGhlIGJhdGNoIGZvciB0
aGUgYWRkZWQgZnJlZSBzcGFjZSAqLwo+ICsgICAgICAgbiA9IChzdHJ1Y3QgaGVhcF9ub2RlICop
ZW5kOwo+ICAgICAgICAgbi0+YWRkciA9IGJhc2U7Cj4gICAgICAgICBuLT5zaXplID0gc2l6ZTsK
PiArCj4gKyAgICAgICBzcGluX2xvY2soJmhwY3RybC0+bG9jayk7Cj4gKwo+ICAgICAgICAgc2Jp
X2xpc3RfYWRkX3RhaWwoJm4tPmhlYWQsICZocGN0cmwtPmZyZWVfc3BhY2VfbGlzdCk7Cj4KPiAt
ICAgICAgIHJldHVybiAwOwo+ICsgICAgICAgLyogLi4uYW5kIHJlY29yZCB0aGUgcmVtYWluZGVy
IG9mIHRoZSBiYXRjaCBhcyBmcmVlIG5vZGVzICovCj4gKyAgICAgICBmb3IgKHNpemVfdCBpID0g
MTsgaSA8IEhFQVBfTk9ERV9CQVRDSF9TSVpFOyBpKyspCj4gKyAgICAgICAgICAgICAgIHNiaV9s
aXN0X2FkZF90YWlsKCZuW2ldLmhlYWQsICZocGN0cmwtPmZyZWVfbm9kZV9saXN0KTsKPiArCj4g
KyAgICAgICBocGN0cmwtPnNpemUgKz0gdW5hbGlnbmVkX3NpemU7Cj4gKyAgICAgICBocGN0cmwt
PnJlc3YgKz0gdW5hbGlnbmVkX3NpemUgLSBzaXplOwo+ICsKPiArICAgICAgIHNwaW5fdW5sb2Nr
KCZocGN0cmwtPmxvY2spOwo+ICsKPiArICAgICAgIHJldHVybiBTQklfT0s7Cj4gK30KPiArCj4g
K3N0YXRpYyB2b2lkIHNiaV9oZWFwX2luaXRfbmV3KHN0cnVjdCBzYmlfaGVhcF9jb250cm9sICpo
cGN0cmwpCj4gKyAgICAgICBOT19USFJFQURfU0FGRVRZX0FOQUxZU0lTCj4gK3sKPiArICAgICAg
IFNQSU5fTE9DS19JTklUKGhwY3RybC0+bG9jayk7Cj4gKyAgICAgICBTQklfSU5JVF9MSVNUX0hF
QUQoJmhwY3RybC0+ZnJlZV9ub2RlX2xpc3QpOwo+ICsgICAgICAgU0JJX0lOSVRfTElTVF9IRUFE
KCZocGN0cmwtPmZyZWVfc3BhY2VfbGlzdCk7Cj4gKyAgICAgICBTQklfSU5JVF9MSVNUX0hFQUQo
JmhwY3RybC0+dXNlZF9zcGFjZV9saXN0KTsKPiAgfQo+Cj4gIGludCBzYmlfaGVhcF9pbml0KHN0
cnVjdCBzYmlfc2NyYXRjaCAqc2NyYXRjaCkKPiBAQCAtMjc4LDkgKzI5MSwxMSBAQCBpbnQgc2Jp
X2hlYXBfaW5pdChzdHJ1Y3Qgc2JpX3NjcmF0Y2ggKnNjcmF0Y2gpCj4gICAgICAgICAgICAgKHNj
cmF0Y2gtPmZ3X3NpemUgPCAoc2NyYXRjaC0+ZndfaGVhcF9vZmZzZXQgKyBzY3JhdGNoLT5md19o
ZWFwX3NpemUpKSkKPiAgICAgICAgICAgICAgICAgcmV0dXJuIFNCSV9FSU5WQUw7Cj4KPiAtICAg
ICAgIHJldHVybiBzYmlfaGVhcF9pbml0X25ldygmZ2xvYmFsX2hwY3RybCwKPiAtICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgc2NyYXRjaC0+Zndfc3RhcnQgKyBzY3JhdGNoLT5md19o
ZWFwX29mZnNldCwKPiAtICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgc2NyYXRjaC0+
ZndfaGVhcF9zaXplKTsKPiArICAgICAgIHNiaV9oZWFwX2luaXRfbmV3KCZnbG9iYWxfaHBjdHJs
KTsKPiArCj4gKyAgICAgICByZXR1cm4gc2JpX2hlYXBfZ3JvdygmZ2xvYmFsX2hwY3RybCwKPiAr
ICAgICAgICAgICAgICAgICAgICAgICAgICAgIHNjcmF0Y2gtPmZ3X3N0YXJ0ICsgc2NyYXRjaC0+
ZndfaGVhcF9vZmZzZXQsCj4gKyAgICAgICAgICAgICAgICAgICAgICAgICAgICBzY3JhdGNoLT5m
d19oZWFwX3NpemUpOwo+ICB9Cj4KPiAgaW50IHNiaV9oZWFwX2FsbG9jX25ldyhzdHJ1Y3Qgc2Jp
X2hlYXBfY29udHJvbCAqKmhwY3RybCkKPiBAQCAtMjkxLDYgKzMwNiw4IEBAIGludCBzYmlfaGVh
cF9hbGxvY19uZXcoc3RydWN0IHNiaV9oZWFwX2NvbnRyb2wgKipocGN0cmwpCj4gICAgICAgICBp
ZiAoIWhlYXApCj4gICAgICAgICAgICAgICAgIHJldHVybiBTQklfRU5PTUVNOwo+Cj4gKyAgICAg
ICBzYmlfaGVhcF9pbml0X25ldyhoZWFwKTsKPiArCj4gICAgICAgICAqaHBjdHJsID0gaGVhcDsK
Pgo+ICAgICAgICAgcmV0dXJuIFNCSV9PSzsKPiAtLQo+IDIuNTYuMQo+Cj4KPiAtLQo+IG9wZW5z
YmkgbWFpbGluZyBsaXN0Cj4gb3BlbnNiaUBsaXN0cy5pbmZyYWRlYWQub3JnCj4gaHR0cDovL2xp
c3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9vcGVuc2JpCgotLSAKb3BlbnNiaSBt
YWlsaW5nIGxpc3QKb3BlbnNiaUBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZy
YWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vb3BlbnNiaQo=
