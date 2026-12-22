Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6943E606A31A
	for <opensbi@archiver.kernel.org>; Tue, 22 Dec 2026 12:03:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vIyycpQw;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=bPrAWBC4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ap7xHMgx5FTEmjd/dlXkiwfmxg3jTDEe+2kBHCVg7mc=; b=vIyycpQwRiut3atbXZH+GJN119
	v0pimVBNwQbOWquV+aSz3HKSqMb1BfMMeH1z9rU0Sy+OcVPRyg1nb6MSp6eca/2Y5unVahf96Etz3
	BP1LGLHsQemXkfnUihTiZfb+Fq6JWf9xewTGFBkE4gczZ2T2poGFdXj0kIoQEfRkTdktW6jilXu6O
	vpw25TLipjT00Yw4LMyqNV4uR/fgthXfHX60cnZ6BFViRKzFUykTANEzceq8NOfQ0oHCjgreFt9i4
	F+rTDipHL9P8DvHlDZyaRQNpwGeS7yhv+PN+86D9fCFMc3SEhL1AaAbkoue1iCJVUjrG/Fayfi387
	QzfchtPw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfyaT-0000000Ab1J-0jaU;
	Tue, 22 Dec 2026 12:03:25 +0000
Received: from mail-wm1-x32c.google.com ([2a00:1450:4864:20::32c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfyaN-0000000Aay9-0w6Q
	for opensbi@lists.infradead.org;
	Tue, 22 Dec 2026 12:03:23 +0000
Received: by mail-wm1-x32c.google.com with SMTP id 5b1f17b1804b1-4bdb38d83adso5399385e9.3
        for <opensbi@lists.infradead.org>; Tue, 22 Dec 2026 04:03:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797940997; cv=none;
        d=google.com; s=arc-20260327;
        b=Bhn/HPe9N2s222Wxx/+Yc3AJ7bJalFJio6hIXCWswIWzZgPAm6gnw9ZnFusRpmKlI0
         VOFeLQ2wFKjc6bighSA6YXxh82tN1dlzaLLYpXJgmp7D5+vig1EvTvBscVDgPUwJsVZF
         fP3uRX3aQxZTlHq2BHyahEtH+rhyrOJ0vlL7nL4mVIgo3f/rhHw5u3oV3NBs2pfpGWNM
         eld2VwWJ6Swg6I09ulQPhfFFWWThTsrZsrXD/fGKrXyb5BFBf2u3KQZOG82kAq5foV77
         68cETEnedYD7Fe5OOlpPhYlsTXgE9nvUKhJbQ5p7l4gGSBZPpb8YxLpiz3Wcx+U4c59W
         Gq0Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=UM36KHI2ZegApQUkrj1IpqKMVjPoJCaPbyaiU4MeKYQ=;
        fh=9aLYyptptvqJeIOyBSvpG2M7n7PraaDpuEPC/gLRl+s=;
        b=O1kuGCh+BR3mmWFij7kx6AleLo3nMV8RLzSqDvF6kFaIEG8Y/EZWa+hlPzm8XeVUYs
         kQdVdFvvLgBwTooJVgYN7T/ZjoOvSMAN7/wMnqUlXI1vPM9YhP3pacS76N8CE518Z24M
         8DFlWylKbS/761AJ3ZxZOqdnuHOD3+S8CyyifaiiFrhcS99lU109IZcAK02jYBI8Paby
         1Rq9/Hv/Jxgj98nAVu1z7E+chf2Hxx3yxBcZtww/W0U2fBOIUTk6OhBrYMxYwkOkZ0QM
         BUHiPFyAul/TboIzpPenvapoSNX8SjWJhkYXzb1TPftdHUKN0Ac2uqbiTqzs53wVOF6j
         TdiA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1797940997; x=1798545797; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UM36KHI2ZegApQUkrj1IpqKMVjPoJCaPbyaiU4MeKYQ=;
        b=bPrAWBC46zMlnUpWflFRtm7/pHzwvBf9HbLmDU1YPRK8c6C+thoF+msgE/iNpupzbm
         lHHQZzeWlKZce2Q6spdh2YugBlSR77//nf5snqqLIDqWE65mdDei/83lGLBtX5AA2I+m
         Lg+6lWt8X8th019ByTB2ggQSgl6khuONXOQ39e7AW4untiBHl4rAXnJwTvQOfwaFosL/
         sA6j9sSFeUbwK///Q1SHEffXXD+NKodTUsvFMvGA6+BUCo0o/8heBxaAY4dOpSzTLeFB
         M+WZwkb/dfFaZDHGjHrm3DVggGuUEgwe9cuUfeUu5wjS9Ft6DJHOxQXwC+Ikcm4EoJ8a
         qwuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797940997; x=1798545797;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UM36KHI2ZegApQUkrj1IpqKMVjPoJCaPbyaiU4MeKYQ=;
        b=0jELn662kM6fQR6KtJH0PNRT8bzfv7jxBJrCGT/RpRelTirSmLMW4dywv4Seg1IrJM
         4Cl1x8mCHd5/VbMht0iJt31VjZjteLusOtajXjbKUuidiSSvtwB9CthcwPhJd1PZ3HWt
         p9hibU1I3PV7cfMVeIECzGzIOohL5znRDDvcP7um3vpWeLTi40r9jJWG4Szd+ex1YbLq
         mmlEukvLr39wGAljeyyc1Pn3YzjVCzK81iZey9mjSZsj/tCzNLudrCe1Wwm/LNNhoKFt
         FCRM49/OvvfCLawviovriEq0bf4RqZBJRzLh+gUxijqydNNrmCabTIC7+L/lGWAWUL9y
         awvA==
X-Gm-Message-State: AB4q+uH5WYh8vztAHhM40Rmbp0UEMCW51BQLmk9IIdBStTa7WEquyJaV
	EXvozDRdBSQ3LAG7wfYi63SB8vQWWsT+UugDQaknV+UdMznE8nsLP4HIUyFLPaoKutQWKJMiFgG
	r1bgIBgsWRqsq1eDkzbtIO/IkDG65ubdsh0EKEJt0yOympLcUUphLKPY=
X-Gm-Gg: AZFdTZeonY6XehMrl3TXKDkLkL7QfLVUG2lGAtdp3IMwO4ymYT/SlsSPfqMGoJ/mPaN
	xK4kFGN9SMvM7PE8JdIk28u3UxLhtQDmMbGbkrIO9NTPQZgEfX8Lio16fAVUng8/z3mKixwNMC3
	g6PoS7JLlAs0KrCCVDbzdSN/28nOedInagQkr0zSVxZTbDk/7eQ5/UHrqb/V26+7tf0mizEsbV6
	XcV3taNcYgs5s+6dmx+GX77UzUrqO8kNG4pqQn+UPdeJBCTsL2szGye4+5FWg39aHRJy9spBf8o
	LbgQVKc3Cf3jK5we0oQt1egAVguBJNf2PmucpplXWvmNAiFJOMx7nTO/Fg4aV1gRrMbaOFiRbNP
	wmxcmqYzO3PSAIf/Qrm3yZBQ5pMgPrR3kJX/g2qgGpPNMP8s0Yj9DFFV1dKK5VjKdz2MKMIZ85f
	/dhqVu4UxeYwFt688v6rdGFVoIpYDvWwJBcUW40q75s7I/iqR8+M5gftP3WdWOb1VEnp7OgojVT
	tDP
X-Received: by 2002:a05:600c:3b92:b0:4bd:d10f:feee with SMTP id
 5b1f17b1804b1-4bdd10fffd6mr34631645e9.31.1797940997233; Tue, 22 Dec 2026
 04:03:17 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261218103043.6983-1-liuruibb0811@gmail.com>
In-Reply-To: <20261218103043.6983-1-liuruibb0811@gmail.com>
From: Anup Patel <anup@brainfault.org>
Date: Tue, 22 Dec 2026 17:33:04 +0530
X-Gm-Features: Aa3M54pI6EwrY2Cm0o_XcmW0y7mZOJmK9lRepdvMcIrrZgAGAvz2bPT9TvDpBGo
Message-ID: <CAAhSdy3Jfswro4QHNwk-eCKdo_H0E_5ju1MXMfw0ox2ZLZFPsw@mail.gmail.com>
Subject: Re: [PATCH v2] lib: utils/mpxy: Fix RPMI bridge source driver matching
To: Rui Liu <liuruibb0811@gmail.com>
Cc: opensbi@lists.infradead.org, 
	Pawandeep Oza <pawandeep.oza@oss.qualcomm.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_040319_970360_E3D5A331 
X-CRM114-Status: GOOD (  23.59  )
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
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gRnJpLCBEZWMgMTgsIDIwMjYgYXQgNDowMeKAr1BNIFJ1aSBMaXUgPGxpdXJ1aWJiMDgxMUBn
bWFpbC5jb20+IHdyb3RlOgo+Cj4gVGhlIGdlbmVyYXRlZCBzb3VyY2UgZHJpdmVyIGFycmF5IGRl
Y2xhcmVzIHRoZSBNTSBkcml2ZXIgYXMgYSBzdHJ1Y3QKPiBzYmlfcnBtaV9icmlkZ2Vfc3JjLCBi
dXQgdGhlIE1NIGRyaXZlciBpcyBkZWZpbmVkIGFzIGEgc3RydWN0Cj4gbXB4eV9icmlkZ2Vfc291
cmNlX2RyaXZlci4gVGhlIGJyaWRnZSB0aGVyZWZvcmUgcGFzc2VzIHRoZSBhZGRyZXNzCj4gb2Yg
dGhlIE1NIG1hdGNoIHRhYmxlIHRvIGZkdF9ub2RlX2NoZWNrX2NvbXBhdGlibGUoKSBhcyBhIGNv
bXBhdGlibGUKPiBzdHJpbmcuIFRoZSBtYXRjaCBmYWlscyBhbmQgdGhlIE1NIHNvdXJjZSBjaGFu
bmVsIGlzIG5ldmVyIHJlZ2lzdGVyZWQuCj4KPiBEZWZpbmUgdGhlIE1NIGRyaXZlciBhcyBhIHN0
cnVjdCBzYmlfcnBtaV9icmlkZ2Vfc3JjIGFuZCBzdXBwbHkgdGhlCj4gY29tcGF0aWJsZSBzdHJp
bmcgZGlyZWN0bHkuIERyb3AgdGhlIHVudXNlZCBtYXRjaCBhcmd1bWVudCBmcm9tCj4gbXB4eV9y
cG1pX21tX3Byb2JlKCkgdG8gbWF0Y2ggdGhlIGJyaWRnZSdzIHR3by1hcmd1bWVudCBjYWxsYmFj
ay4KPgo+IEZpeGVzOiAzN2JkZTk1YzhjMzggKCJzYmlfdXRpbHM6IG1weHk6OiBBZGQgTVBYWSBS
UE1JIGJyaWRnZSBNTSBkcml2ZXIiKQo+IEFzc2lzdGVkLWJ5OiBDb2RleDpncHQtNgo+IFNpZ25l
ZC1vZmYtYnk6IFJ1aSBMaXUgPGxpdXJ1aWJiMDgxMUBnbWFpbC5jb20+CgpBcHBsaWVkIHRoaXMg
cGF0Y2ggdG8gdGhlIHJpc2N2L29wZW5zYmkgcmVwby4KClRoYW5rcywKQW51cAoKCj4gLS0tCj4g
Q2hhbmdlcyBzaW5jZSB2MSBbMV0KPiAtIExpbWl0IHRoZSBmaXggdG8gdGhlIE1NIGRyaXZlciBh
bmQga2VlcCB0aGUgZXhpc3RpbmcgYnJpZGdlCj4gICBwcm9iZSBwYXRoIGFuZCBzb3VyY2UgZHJp
dmVyIGFycmF5IHVuY2hhbmdlZC4KPiAtIERyb3AgdGhlIGNvbnZlcnNpb24gdG8gc3RydWN0IGZk
dF9kcml2ZXIgYW5kIHRoZSBjaGFuZ2VzIHRvCj4gICBkaXNhYmxlZCBzb3VyY2Ugbm9kZSBoYW5k
bGluZy4KPiAtIFBvaW50IHRoZSBGaXhlcyB0YWcgYXQgdGhlIGNvbW1pdCB0aGF0IGludHJvZHVj
ZWQgdGhlIE1NIGRyaXZlci4KPgo+IFsxXSBodHRwczovL2xvcmUua2VybmVsLm9yZy9yLzIwMjYx
MjE1MDA1ODMzLjMzNDIxLTEtbGl1cnVpYmIwODExQGdtYWlsLmNvbQo+Cj4gVGVzdGVkIG9uIFFF
TVUgMTAuMi4xIHNpZml2ZV91IHdpdGggdGhlIGdlbmVyaWMgZGVmY29uZmlnIGF0Cj4gNDI2YTdl
MmM5YWUyIGFuZCB0d28gUy1tb2RlIGFwcGxpY2F0aW9ucyBzaGFyaW5nIGhhcnQgMS4gT24gYm90
aAo+IFJWMzIgYW5kIFJWNjQsIEdFVF9DSEFOTkVMX0lEUyByZXR1cm5lZCBubyBzb3VyY2UgY2hh
bm5lbHMgYmVmb3JlCj4gdGhlIGZpeCBhbmQgY2hhbm5lbCAxIGFmdGVyd2FyZHMuIFRoZSBkZXN0
aW5hdGlvbiByZXRhaW5lZCBjaGFubmVsIDIuCj4gTU0gR0VUX0FUVFJJQlVURVMgYW5kIHR3byBj
b25zZWN1dGl2ZSBNTSBDT01NVU5JQ0FURSByZXF1ZXN0cwo+IHN1Y2NlZWRlZCBvbiBib3RoIGFy
Y2hpdGVjdHVyZXMuCj4KPiAgbGliL3V0aWxzL21weHkvZmR0X21weHlfcnBtaV9icmlkZ2VfbW0u
YyB8IDE3ICsrKystLS0tLS0tLS0tLS0tCj4gIDEgZmlsZSBjaGFuZ2VkLCA0IGluc2VydGlvbnMo
KyksIDEzIGRlbGV0aW9ucygtKQo+Cj4gZGlmZiAtLWdpdCBhL2xpYi91dGlscy9tcHh5L2ZkdF9t
cHh5X3JwbWlfYnJpZGdlX21tLmMgYi9saWIvdXRpbHMvbXB4eS9mZHRfbXB4eV9ycG1pX2JyaWRn
ZV9tbS5jCj4gaW5kZXggNDNkZTg4N2EuLmM4ZjU1ZDlkIDEwMDY0NAo+IC0tLSBhL2xpYi91dGls
cy9tcHh5L2ZkdF9tcHh5X3JwbWlfYnJpZGdlX21tLmMKPiArKysgYi9saWIvdXRpbHMvbXB4eS9m
ZHRfbXB4eV9ycG1pX2JyaWRnZV9tbS5jCj4gQEAgLTksNiArOSw3IEBACj4KPiAgI2luY2x1ZGUg
PHNiaV91dGlscy9tcHh5L2ZkdF9tcHh5Lmg+Cj4gICNpbmNsdWRlIDxzYmlfdXRpbHMvbXB4eS9m
ZHRfbXB4eV9icmlkZ2UuaD4KPiArI2luY2x1ZGUgPHNiaV91dGlscy9tcHh5L21weHlfcnBtaV9i
cmlkZ2Vfc3JjLmg+Cj4gICNpbmNsdWRlIDxzYmlfdXRpbHMvbXB4eS9mZHRfbXB4eV9ycG1pLmg+
Cj4gICNpbmNsdWRlIDxzYmlfdXRpbHMvbWFpbGJveC9ycG1pX21haWxib3guaD4KPgo+IEBAIC0x
ODUsMjMgKzE4NiwxMyBAQCBzdGF0aWMgY29uc3Qgc3RydWN0IG1weHlfYnJpZGdlX3NvdXJjZV9v
cHMgbW1fb3BzID0gewo+ICAgICAgLmNvbXBsZXRlICA9IG1weHlfcnBtaV9tbV9jb21wbGV0ZSwK
PiAgfTsKPgo+IC1zdGF0aWMgY29uc3Qgc3RydWN0IGZkdF9tYXRjaCBtbV9tYXRjaFtdID0gewo+
IC0gICAgICAgewo+IC0gICAgICAgICAgICAgICAuY29tcGF0aWJsZSA9ICJvcGVuc2JpLHJwbWkt
bXB4eS1yZXFmd2QtbW0iLAo+IC0gICAgICAgfSwKPiAtICAgICAgIHsgfQo+IC19Owo+IC0KPiAt
c3RhdGljIGludCBtcHh5X3JwbWlfbW1fcHJvYmUoY29uc3Qgdm9pZCAqZmR0LCBpbnQgbm9kZW9m
ZiwKPiAtICAgICAgICAgICAgICAgICAgY29uc3Qgc3RydWN0IGZkdF9tYXRjaCAqbWF0Y2gpCj4g
K3N0YXRpYyBpbnQgbXB4eV9ycG1pX21tX3Byb2JlKGNvbnN0IHZvaWQgKmZkdCwgaW50IG5vZGVv
ZmYpCj4gIHsKPiAtICAgICAgICh2b2lkKW1hdGNoOwo+IC0KPiAgICAgICAgIHJldHVybiBtcHh5
X2JyaWRnZV9yZWdpc3Rlcl9zb3VyY2UoZmR0LCBub2Rlb2ZmLCAmbW1fb3BzLCBtbV9zcnZjZGF0
YSwKPiAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgYXJyYXlfc2l6ZSht
bV9zcnZjZGF0YSksIFJQTUlfU1JWR1JQX01BTkFHRU1FTlRfTU9ERSk7Cj4gIH0KPgo+IC1jb25z
dCBzdHJ1Y3QgbXB4eV9icmlkZ2Vfc291cmNlX2RyaXZlciBmZHRfbXB4eV9ycG1pX2JyaWRnZV9t
bSA9IHsKPiAtICAgICAgIC5tYXRjaF90YWJsZSA9IG1tX21hdGNoLAo+ICtjb25zdCBzdHJ1Y3Qg
c2JpX3JwbWlfYnJpZGdlX3NyYyBmZHRfbXB4eV9ycG1pX2JyaWRnZV9tbSA9IHsKPiArICAgICAg
IC5jb21wYXRpYmxlID0gIm9wZW5zYmkscnBtaS1tcHh5LXJlcWZ3ZC1tbSIsCj4gICAgICAgICAu
cHJvYmUgPSBtcHh5X3JwbWlfbW1fcHJvYmUsCj4gIH07Cj4KPiAtLQo+IG9wZW5zYmkgbWFpbGlu
ZyBsaXN0Cj4gb3BlbnNiaUBsaXN0cy5pbmZyYWRlYWQub3JnCj4gaHR0cDovL2xpc3RzLmluZnJh
ZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9vcGVuc2JpCgotLSAKb3BlbnNiaSBtYWlsaW5nIGxp
c3QKb3BlbnNiaUBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3Jn
L21haWxtYW4vbGlzdGluZm8vb3BlbnNiaQo=
