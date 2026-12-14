Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E0E9606A31D
	for <opensbi@archiver.kernel.org>; Mon, 14 Dec 2026 16:54:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=c3yHVc/u;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=YacbpeCQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=BiKVut59XvJgV9X+uUmdkFQ5PENWsGVB0mZH3IyI8ew=; b=c3yHVc/ugIS3CsiET8kq4YV9Y0
	govDthNE3FmeK1mK2hCRRPSUSiw9kVb5jqzHAHEQBB4wYwHGNpnw+AV2gaHiC1MrMF/BcxeDySqy1
	Muh8b/BopECFTh8c1J/Izlz6l5q1Wvm0WFzpS3GIZUPKl9u0eRBBJD1403xMYyPoTFtXzYIWAvq+x
	iQURjC92rpgjnVYGntxqAfLa+L3pzafL28fk/flday+yXZEHp9PxVJ1BGKkdPA2HqCzBbz9km7PaO
	YzP0l1/FALhy8KophMIS0x1/4Q+lNPQp2N79/T/1J1CkL7sBFYfNrwFZcnVKJpQy2839Ah22JxAJa
	IIbneXZw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd9K4-00000008HzB-1h0W;
	Mon, 14 Dec 2026 16:54:48 +0000
Received: from out-234.mta1.migadu.com ([2001:41d0:203:375::ea] helo=mta1.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd9K2-00000008HxA-19xL
	for opensbi@lists.infradead.org;
	Mon, 14 Dec 2026 16:54:47 +0000
X-Envelope-To: opensbi@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=vt9MaRbXvjXBJJtSFd3Iag8ScfnWwXvuj4OzYNdR7bY=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797267282; v=1; x=1797872082;
 b=YacbpeCQJ6Aaho8v2zxXEn/Oe6WmlZxbcDDdpVTYqO3i78wJstaXGiO8v3FvDotR24V0pkBr
 q8Zbcu4k28/pSPH/faWaMpgrOyCNbMyiEyz9EaN7CD1sflt8mfQISWdBA4AaPfAxT6jGFM23Sme
 UftpsOfeH2kZTdUOdIptVSho=
X-Envelope-To: opensbi@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id 478188ac4baee5b9;
	Mon, 14 Dec 2026 16:54:42 +0000
X-Mizu-Trace-ID: 478188ac4baee5b9
X-Migadu-Flow: FLOW_OUT
From: =?UTF-8?q?Cl=C3=A9ment=20L=C3=A9ger?= <clement.leger@linux.dev>
To: opensbi@lists.infradead.org
Cc: =?UTF-8?q?Cl=C3=A9ment=20L=C3=A9ger?= <clement.leger@linux.dev>,
	Anup Patel <anup@brainfault.org>
Subject: [PATCH 0/2] lib: sse: Add missing checks and fix sepc saving
Date: Mon, 14 Dec 2026 17:54:29 +0100
Message-ID: <20261214165436.111932-1-clement.leger@linux.dev>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_085446_543710_2B454551 
X-CRM114-Status: UNSURE (   5.81  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-13.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

V2hpbGUgYWRkaW5nIFNTRSBLVk0gc3VwcG9ydCwgYSBmZXcgZGlzY3JlcGFuY2llcy9jb3JyZWN0
bmVzcyBpc3N1ZXMKaGF2ZSBiZWVuIGlkZW50aWZpZWQgaW4gT3BlblNCSS4gVGhpcyBzbWFsbCBz
ZXJpZXMgY2FycmllcyAyIHBhdGNoZXMKd2hpY2ggYWRkcmVzcyB0aGVzZSBpc3N1ZXMuCgpGaXJz
dCBvbmUgYWRkcyBhIG1pc3NpbmcgY2hlY2sgZm9yIHNiaV9oYXJ0X3Byb3RlY3Rpb25fdGVtcF9t
YXBfcmFuZ2UoKQpyZXR1cm4gdmFsdWUgc28gdGhhdCB0aGUgcmVhZC93cml0ZSBhdHRyIGZhaWxz
IGluc3RlYWQgb2YgZ29pbmcgdGhyb3VnaC4KU2Vjb25kIG9uZSBhZGRyZXNzZXMgYW4gaXNzdWUg
d2l0aCBTRVBDIHNhdmUvcmVzdG9yZSB2YWx1ZSBpbiBvcmRlciB0bwphbGxvdyBkaXZlcnRpbmcg
dGhlIGV4ZWN1dGlvbiAobm90IG5lZWRlZCByaWdodCBub3cgYnV0IGFsbG93ZWQgYnkgdGhlCnNw
ZWMpLgoKQSBrdm0tdW5pdC10ZXN0cyBzZXJpZXMgYWRkaW5nIHNlcGMgbW9kaWZpY2F0aW9uIGZv
ciBleGVjdXRpb24gZGl2ZXJ0aW9uCmFtb25nc3Qgb3RoZXIgZml4ZXMgYW5kIG5ldyB0ZXN0cyB3
aWxsIGJlIHNlbmQgYXMgd2VsbC4KCkNsw6ltZW50IEzDqWdlciAoMik6CiAgbGliOiBzYmk6IHNz
ZTogQ2hlY2sgc2JpX2hhcnRfcHJvdGVjdGlvbl90ZW1wX21hcF9yYW5nZSgpIHJldHVybiB2YWx1
ZQogIGxpYjogc2JpOiBzc2U6IFVzZSBpbnRlcnJ1cHRlZCBzZXBjIHZhbHVlIHRvIHJlc3RvcmUg
ZXhlY3V0aW9uCgogbGliL3NiaS9zYmlfc3NlLmMgfCAxNiArKysrKysrKysrKystLS0tCiAxIGZp
bGUgY2hhbmdlZCwgMTIgaW5zZXJ0aW9ucygrKSwgNCBkZWxldGlvbnMoLSkKCi0tIApDbMOpbWVu
dCBMw6lnZXIKCi0tIApvcGVuc2JpIG1haWxpbmcgbGlzdApvcGVuc2JpQGxpc3RzLmluZnJhZGVh
ZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9vcGVuc2Jp
Cg==
