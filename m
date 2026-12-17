Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D127606A31D
	for <opensbi@archiver.kernel.org>; Thu, 17 Dec 2026 21:29:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GqOPE7SK;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Nz3PaY1v
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:Subject:
	MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=nfufpfCPosxrjzBaLyZ/dw39dpAnJFIJdYTVBmHOVDU=; b=GqOPE7SKAkfg9UVMfXheB+E8i2
	Gr0w4LUiJU7XJ3v5UlJ83D6q9LBLgGgCvcCR4vroby87KqoLgKYV72ZNW+lfeded6NgWxSzBBi88+
	GDLcA8MMRQl0w6VGNPkUZ8tC90/IKfkhshkid17ddKixjdDv0LJbrrQzWEkOFsDpeV1ZQtS0YUunA
	CVZOYkzvQ0I4y7Q1LZ5o87X3/BzXMsEtOPgQeYoKmToY/OqHDHn+r8gyUN49ir8Nz0klUymU+03SI
	8ap5riqtnla24uYO9wv55WsJGwFGkjTPEUVbI7XD4xBfipsLJE6dXwCzS4IbRzId8ECEknrqH5tqK
	B0oSBrUw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeJ2P-00000000R5d-1CjV;
	Thu, 17 Dec 2026 21:29:21 +0000
Received: from out-246.mta1.migadu.com ([2001:41d0:203:375::f6] helo=mta1.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeJ2G-00000000R4T-0S50
	for opensbi@lists.infradead.org;
	Thu, 17 Dec 2026 21:29:19 +0000
X-Envelope-To: opensbi@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=89wMRUhG6DP5c11QS5o6efTbugoq4LGgThEfGZ8151w=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797542949; v=1; x=1798147749;
 b=Nz3PaY1vejAj0s2cfY2rPM/ilerKL72u04rg9sjSygGivLmAuhLaI9s0xtrU54Kv6Ld7jg3+
 Hfjwyfpi00EC2EBa8ceobYT3X7E2NNF3/gLkrRrzDtyMD79mkmAyt6xIyCqSPRUa9PuID46Em2c
 2X0SCbNZ+Uec4nf7Wz2qI1Pg=
X-Envelope-To: opensbi@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id 4caf24ed2f78499b;
	Thu, 17 Dec 2026 21:29:09 +0000
X-Mizu-Trace-ID: 4caf24ed2f78499b
X-Migadu-Flow: FLOW_OUT
Message-ID: <e2a4012d-ca95-40ac-ba50-4d606b57b454@linux.dev>
Date: Thu, 17 Dec 2026 22:29:09 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/2] lib: sbi: sse: Use interrupted sepc value to restore
 execution
To: opensbi@lists.infradead.org
Cc: Anup Patel <anup@brainfault.org>
References: <20261214165436.111932-1-clement.leger@linux.dev>
 <20261214165436.111932-3-clement.leger@linux.dev>
Content-Language: en-US
From: Clement Leger <clement.leger@linux.dev>
In-Reply-To: <20261214165436.111932-3-clement.leger@linux.dev>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_132912_751977_B9D6247C 
X-CRM114-Status: GOOD (  12.93  )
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

CgpPbiAxMi8xNC8yNiAxNzo1NCwgQ2zDqW1lbnQgTMOpZ2VyIHdyb3RlOgo+IFRoZSBzcGVjIGFs
bG93cyB0byBtb2RpZnkgdGhlIGludGVycnVwdGVkIFNFUEMgdmFsdWUgc28gdGhhdCB0aGUKPiBl
eGVjdXRpb24gY2FuIGJlIGRpdmVydGVkIHRvIHNvbWUgb3RoZXIgbG9jYXRpb24uIEN1cnJlbnRs
eSwgcmF0aGVyIHRoYW4KPiByZXN0b3JpbmcgbWVwYyBmcm9tIHRoZSBpbnRlcnJ1cHRlZCBTRVBD
LCBpdCB3YXMgcmVzdG9yZWQgZnJvbSB0aGUgU0VQQwo+IENTUiAod2hpY2ggaXMgd3Jvbmcgb3Ig
YXQgbGVhc3Qgbm90IG1hdGNoaW5nIHRoZSBzcGVjKS4gSW50ZXJydXB0ZWQgc2VwYwo+IGlzIG5v
dyBzYXZlZCB1c2luZyByZWdzLT5tZXBjIGFzIHdlbGwgd2hpY2ggcmVmbGVjdCB0aGUgY29ycmVj
dAo+IGludGVycnVwdGlvbiBwb2ludC4KPiAKPiBTaWduZWQtb2ZmLWJ5OiBDbMOpbWVudCBMw6ln
ZXIgPGNsZW1lbnQubGVnZXJAbGludXguZGV2Pgo+IC0tLQo+ICAgbGliL3NiaS9zYmlfc3NlLmMg
fCA0ICsrLS0KPiAgIDEgZmlsZSBjaGFuZ2VkLCAyIGluc2VydGlvbnMoKyksIDIgZGVsZXRpb25z
KC0pCj4gCj4gZGlmZiAtLWdpdCBhL2xpYi9zYmkvc2JpX3NzZS5jIGIvbGliL3NiaS9zYmlfc3Nl
LmMKPiBpbmRleCAwNDIyMThhYy4uZDcwZjJjOWMgMTAwNjQ0Cj4gLS0tIGEvbGliL3NiaS9zYmlf
c3NlLmMKPiArKysgYi9saWIvc2JpL3NiaV9zc2UuYwo+IEBAIC01MzUsNyArNTM1LDcgQEAgc3Rh
dGljIHZvaWQgc3NlX2V2ZW50X2luamVjdChzdHJ1Y3Qgc2JpX3NzZV9ldmVudCAqZSwKPiAgIAlp
X2N0eC0+YTYgPSByZWdzLT5hNjsKPiAgIAlpX2N0eC0+YTcgPSByZWdzLT5hNzsKPiAgIAlpX2N0
eC0+ZmxhZ3MgPSBzc2VfaW50ZXJydXB0ZWRfZmxhZ3MocmVncy0+bXN0YXR1cyk7Cj4gLQlpX2N0
eC0+c2VwYyA9IGNzcl9yZWFkKENTUl9TRVBDKTsKPiArCWlfY3R4LT5zZXBjID0gcmVncy0+bWVw
YzsKPiAgIAo+ICAgCXJlZ3MtPm1zdGF0dXMgJj0gfihNU1RBVFVTX1NQUCB8IFNTVEFUVVNfU1BJ
RSk7Cj4gICAJaWYgKHJlZ3MtPm1zdGF0dXMgJiBNU1RBVFVTX01QUCkKPiBAQCAtNTg2LDcgKzU4
Niw3IEBAIHN0YXRpYyB2b2lkIHNzZV9ldmVudF9yZXN1bWUoc3RydWN0IHNiaV9zc2VfZXZlbnQg
KmUsCj4gICB7Cj4gICAJc3RydWN0IHNzZV9pbnRlcnJ1cHRlZF9zdGF0ZSAqaV9jdHggPSAmZS0+
YXR0cnMuaW50ZXJydXB0ZWQ7Cj4gICAKPiAtCXJlZ3MtPm1lcGMgPSBjc3JfcmVhZChDU1JfU0VQ
Qyk7Cj4gKwlyZWdzLT5tZXBjID0gaV9jdHgtPnNlcGM7Cj4gICAKPiAgIAlyZWdzLT5tc3RhdHVz
ICY9IH5NU1RBVFVTX01QUDsKPiAgIAlpZiAocmVncy0+bXN0YXR1cyAmIE1TVEFUVVNfU1BQKQoK
SGV5IEFudXAsCgpQbGVhc2Ugd2FpdCBhIGJpdCB3aXRoIHRoaXMgb25lLCBJIGlkZW50aWZpZWQg
YSBwb3RlbnRpYWwgcmVncmVzc2lvbiBpdCAKaW50cm9kdWNlZC4KClRoYW5rcywKCkNsw6ltZW50
CgotLSAKb3BlbnNiaSBtYWlsaW5nIGxpc3QKb3BlbnNiaUBsaXN0cy5pbmZyYWRlYWQub3JnCmh0
dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vb3BlbnNiaQo=
