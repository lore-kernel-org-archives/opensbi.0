Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1042606A332
	for <opensbi@archiver.kernel.org>; Thu, 17 Dec 2026 21:52:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=aIA/gr2u;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=YGPTpUkG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:In-Reply-To:References:Cc:To:From:Subject:
	MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=B3jYG5I/CdFjHDrK9LUxLjtslKdonNrMnFDkdiu8lUQ=; b=aIA/gr2uDWRB2cd5VitMl6tAHq
	0cvL5ylnsNYND8lz/sfldTsUqB9BPpGG635GeItvWQGy/j+iCbkyk2reD2zVlu1QEmSicPFwib7oN
	Zj7V2IdYw75AmOOnWPX4Up1AdCvM1eW70PRqxiceWa+y1E0poCg15IKxARPDq3KCqD8eEAfcdWxGR
	iNU7nqlqi9rI45gaUPiYsUo4dk/TnHG1f8xk/nMlZUCwaA1IW866oVYTsQzJQoLTDlqfL/1nEp3+q
	+gGkt8FZHpIjb6Ewy9woUk6AeIHwOpfYdDVs4DxGNIjgpc0fgZV3oR6+s4VZ93MlVndtIT/XLGRK3
	kCGYLKKw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeJOe-00000000U1c-2V0p;
	Thu, 17 Dec 2026 21:52:20 +0000
Received: from out-106.mta1.migadu.com ([2001:41d0:203:375::6a] helo=mta1.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeJOY-00000000U0a-2Rt3
	for opensbi@lists.infradead.org;
	Thu, 17 Dec 2026 21:52:16 +0000
X-Envelope-To: opensbi@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=0gyF59nf5yYLtRUJon4UKZvHLi9CBL3dqmcLdFTZXfs=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797544332; v=1; x=1798149132;
 b=YGPTpUkGnqdryqPOab5Yn+cuDJStNZYW0q8E1BLDxScCvMEtpJdyqhQWvnUI14LQOyQ8lRVK
 y2NxPodm9VnZKKAPZLam5eXk/3EWNyAkVPATglz/ovyTw9IFp2QP0cwM8L+3f5AziXpozpUEHjh
 V6Sd4W/d0yZcHbylU0x++Sb0=
X-Envelope-To: opensbi@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id fd5557bcdea33122;
	Thu, 17 Dec 2026 21:52:12 +0000
X-Mizu-Trace-ID: fd5557bcdea33122
X-Migadu-Flow: FLOW_OUT
Message-ID: <0e6ea8d1-c14a-4f4a-9071-bab3aba357b7@linux.dev>
Date: Thu, 17 Dec 2026 22:52:10 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/2] lib: sbi: sse: Use interrupted sepc value to restore
 execution
From: Clement Leger <clement.leger@linux.dev>
To: opensbi@lists.infradead.org
Cc: Anup Patel <anup@brainfault.org>
References: <20261214165436.111932-1-clement.leger@linux.dev>
 <20261214165436.111932-3-clement.leger@linux.dev>
 <e2a4012d-ca95-40ac-ba50-4d606b57b454@linux.dev>
Content-Language: en-US
In-Reply-To: <e2a4012d-ca95-40ac-ba50-4d606b57b454@linux.dev>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_135214_958203_6513CE18 
X-CRM114-Status: GOOD (  15.64  )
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
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Sender: "opensbi" <opensbi-bounces@lists.infradead.org>
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

CgpPbiAxMi8xNy8yNiAyMjoyOSwgQ2xlbWVudCBMZWdlciB3cm90ZToKPiAKPiAKPiBPbiAxMi8x
NC8yNiAxNzo1NCwgQ2zDqW1lbnQgTMOpZ2VyIHdyb3RlOgo+PiBUaGUgc3BlYyBhbGxvd3MgdG8g
bW9kaWZ5IHRoZSBpbnRlcnJ1cHRlZCBTRVBDIHZhbHVlIHNvIHRoYXQgdGhlCj4+IGV4ZWN1dGlv
biBjYW4gYmUgZGl2ZXJ0ZWQgdG8gc29tZSBvdGhlciBsb2NhdGlvbi4gQ3VycmVudGx5LCByYXRo
ZXIgdGhhbgo+PiByZXN0b3JpbmcgbWVwYyBmcm9tIHRoZSBpbnRlcnJ1cHRlZCBTRVBDLCBpdCB3
YXMgcmVzdG9yZWQgZnJvbSB0aGUgU0VQQwo+PiBDU1IgKHdoaWNoIGlzIHdyb25nIG9yIGF0IGxl
YXN0IG5vdCBtYXRjaGluZyB0aGUgc3BlYykuIEludGVycnVwdGVkIHNlcGMKPj4gaXMgbm93IHNh
dmVkIHVzaW5nIHJlZ3MtPm1lcGMgYXMgd2VsbCB3aGljaCByZWZsZWN0IHRoZSBjb3JyZWN0Cj4+
IGludGVycnVwdGlvbiBwb2ludC4KPj4KPj4gU2lnbmVkLW9mZi1ieTogQ2zDqW1lbnQgTMOpZ2Vy
IDxjbGVtZW50LmxlZ2VyQGxpbnV4LmRldj4KPj4gLS0tCj4+IMKgIGxpYi9zYmkvc2JpX3NzZS5j
IHwgNCArKy0tCj4+IMKgIDEgZmlsZSBjaGFuZ2VkLCAyIGluc2VydGlvbnMoKyksIDIgZGVsZXRp
b25zKC0pCj4+Cj4+IGRpZmYgLS1naXQgYS9saWIvc2JpL3NiaV9zc2UuYyBiL2xpYi9zYmkvc2Jp
X3NzZS5jCj4+IGluZGV4IDA0MjIxOGFjLi5kNzBmMmM5YyAxMDA2NDQKPj4gLS0tIGEvbGliL3Ni
aS9zYmlfc3NlLmMKPj4gKysrIGIvbGliL3NiaS9zYmlfc3NlLmMKPj4gQEAgLTUzNSw3ICs1MzUs
NyBAQCBzdGF0aWMgdm9pZCBzc2VfZXZlbnRfaW5qZWN0KHN0cnVjdCBzYmlfc3NlX2V2ZW50ICpl
LAo+PiDCoMKgwqDCoMKgIGlfY3R4LT5hNiA9IHJlZ3MtPmE2Owo+PiDCoMKgwqDCoMKgIGlfY3R4
LT5hNyA9IHJlZ3MtPmE3Owo+PiDCoMKgwqDCoMKgIGlfY3R4LT5mbGFncyA9IHNzZV9pbnRlcnJ1
cHRlZF9mbGFncyhyZWdzLT5tc3RhdHVzKTsKPj4gLcKgwqDCoCBpX2N0eC0+c2VwYyA9IGNzcl9y
ZWFkKENTUl9TRVBDKTsKPj4gK8KgwqDCoCBpX2N0eC0+c2VwYyA9IHJlZ3MtPm1lcGM7Cj4+IMKg
wqDCoMKgwqAgcmVncy0+bXN0YXR1cyAmPSB+KE1TVEFUVVNfU1BQIHwgU1NUQVRVU19TUElFKTsK
Pj4gwqDCoMKgwqDCoCBpZiAocmVncy0+bXN0YXR1cyAmIE1TVEFUVVNfTVBQKQo+PiBAQCAtNTg2
LDcgKzU4Niw3IEBAIHN0YXRpYyB2b2lkIHNzZV9ldmVudF9yZXN1bWUoc3RydWN0IHNiaV9zc2Vf
ZXZlbnQgKmUsCj4+IMKgIHsKPj4gwqDCoMKgwqDCoCBzdHJ1Y3Qgc3NlX2ludGVycnVwdGVkX3N0
YXRlICppX2N0eCA9ICZlLT5hdHRycy5pbnRlcnJ1cHRlZDsKPj4gLcKgwqDCoCByZWdzLT5tZXBj
ID0gY3NyX3JlYWQoQ1NSX1NFUEMpOwo+PiArwqDCoMKgIHJlZ3MtPm1lcGMgPSBpX2N0eC0+c2Vw
YzsKPj4gwqDCoMKgwqDCoCByZWdzLT5tc3RhdHVzICY9IH5NU1RBVFVTX01QUDsKPj4gwqDCoMKg
wqDCoCBpZiAocmVncy0+bXN0YXR1cyAmIE1TVEFUVVNfU1BQKQo+IAo+IEhleSBBbnVwLAo+IAo+
IFBsZWFzZSB3YWl0IGEgYml0IHdpdGggdGhpcyBvbmUsIEkgaWRlbnRpZmllZCBhIHBvdGVudGlh
bCByZWdyZXNzaW9uIGl0IAo+IGludHJvZHVjZWQuCgpJIGNhbiBjb25maXJtIHRoaXMgcGF0Y2gg
aXMgd3JvbmcuIE15IGludGVycHJldGF0aW9uIG9mIHRoZSBTU0UgU0JJIHNwZWMgCndhcyBpbmNv
cnJlY3QuIEl0IHNwZWNpZmljYWxseSBtZW50aW9uOgoKIklmIHRoZSBzdXBlcnZpc29yIHNvZnR3
YXJlIHdpc2hlcyB0byByZXN1bWUgZnJvbSBhIGRpZmZlcmVudCBsb2NhdGlvbiwKaXQgY2FuIHVw
ZGF0ZSB0aGUgZXZlbnQgYXR0cmlidXRlcyBvZiB0aGUgc29mdHdhcmUgZXZlbnQgYmVmb3JlIGNh
bGxpbmcKYHNiaV9zc2VfY29tcGxldGVgLiIKClRoYXQncyBub3QgYWNjdXJhdGUgc2luY2UgQVRU
Ul9JTlRFUlJVUFRFRF9TRVBDIGlzbid0IHVzZSBmb3IgdGhlIHJlc3VtZSAKbG9jYXRpb24uIEkg
dGhpbmsgdGhlIHNwZWMgbmVlZHMgdG8gYmUgdXBkYXRlZCBXUlQgdG8gdGhhdCBwb2ludCBhbmQg
CnJhdGhlciBzdGF0ZSB0aGF0IHRoZSBTRVBDIENTUiBuZWVkcyB0byBiZSBtb2RpZmllZCByYXRo
ZXIgdGhhbiB0aGUgCmludGVycnVwdGVkIGNvbnRleHQgb25lLgoKVGhhbmtzLAoKQ2zDqW1lbnQK
Cj4gCj4gVGhhbmtzLAo+IAo+IENsw6ltZW50CgoKLS0gCm9wZW5zYmkgbWFpbGluZyBsaXN0Cm9w
ZW5zYmlAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWls
bWFuL2xpc3RpbmZvL29wZW5zYmkK
