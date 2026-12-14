Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A11DF606A31D
	for <opensbi@archiver.kernel.org>; Mon, 14 Dec 2026 16:54:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IIqISw6b;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=RfVc+MY+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=1uLQiBI/TfWT1urhwVPH4t89FJ/dBknySGzkamicaus=; b=IIqISw6b8UcrBMPNOnvazkXbAT
	rhe7rn+og2P21qWQ/rUtiel9ml6meTvClNZj6UeEkQ8h8WPg0M4Fpwhn4TkdQgVf3GznprrPYuz8D
	hjZpPPYKsbTO/1ZxViY0xVwFu7tjgduZW6h9fPGzFmSXW0ealH4mfMZ01DZhD3Qpk8zgit8NVeVmY
	QUyU0BXqGJfXVjruKvGTf1mkGjnskcD4a/llKPunQTqQwUjx3kdSwmMiseVoBOZ1S4IU4M9hM7I8l
	rpGPjWRfzZYD8vIvHHGOM6PENB2UPbWnqQD6cIV96ceXVt3mBSE/fyNYr/2ZISobG4hestDCf4uOW
	1ZD4yu0A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd9K9-00000008I2l-0tgN;
	Mon, 14 Dec 2026 16:54:53 +0000
Received: from out-239.mta1.migadu.com ([2001:41d0:203:375::ef] helo=mta1.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd9K6-00000008HzA-2ft2
	for opensbi@lists.infradead.org;
	Mon, 14 Dec 2026 16:54:52 +0000
X-Envelope-To: opensbi@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=dfaho+Z+eao2ytM0vprJpna3fmhV+fKyPEZmICS0clo=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797267287; v=1; x=1797872087;
 b=RfVc+MY+vpF/FpnGwD1OJcduqV9Diy73+OmnY2WRj1koln0Ou4/+F8amnd/C7jj0tTTXQTBj
 eviORg460qdv8ip0YTjn9YQYO7TTRA4lgUup35+/sbfkMb63gtT45X3fPODF/22TaMGb9Qm4wtG
 d5ZLupNcf+Q6Xlafcgc9edOg=
X-Envelope-To: opensbi@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id 9f3246f9423163eb;
	Mon, 14 Dec 2026 16:54:47 +0000
X-Mizu-Trace-ID: 9f3246f9423163eb
X-Migadu-Flow: FLOW_OUT
From: =?UTF-8?q?Cl=C3=A9ment=20L=C3=A9ger?= <clement.leger@linux.dev>
To: opensbi@lists.infradead.org
Cc: =?UTF-8?q?Cl=C3=A9ment=20L=C3=A9ger?= <clement.leger@linux.dev>,
	Anup Patel <anup@brainfault.org>
Subject: [PATCH 2/2] lib: sbi: sse: Use interrupted sepc value to restore execution
Date: Mon, 14 Dec 2026 17:54:31 +0100
Message-ID: <20261214165436.111932-3-clement.leger@linux.dev>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261214165436.111932-1-clement.leger@linux.dev>
References: <20261214165436.111932-1-clement.leger@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_085450_919540_2F230BBA 
X-CRM114-Status: UNSURE (   9.73  )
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhlIHNwZWMgYWxsb3dzIHRvIG1vZGlmeSB0aGUgaW50ZXJydXB0ZWQgU0VQQyB2YWx1ZSBzbyB0
aGF0IHRoZQpleGVjdXRpb24gY2FuIGJlIGRpdmVydGVkIHRvIHNvbWUgb3RoZXIgbG9jYXRpb24u
IEN1cnJlbnRseSwgcmF0aGVyIHRoYW4KcmVzdG9yaW5nIG1lcGMgZnJvbSB0aGUgaW50ZXJydXB0
ZWQgU0VQQywgaXQgd2FzIHJlc3RvcmVkIGZyb20gdGhlIFNFUEMKQ1NSICh3aGljaCBpcyB3cm9u
ZyBvciBhdCBsZWFzdCBub3QgbWF0Y2hpbmcgdGhlIHNwZWMpLiBJbnRlcnJ1cHRlZCBzZXBjCmlz
IG5vdyBzYXZlZCB1c2luZyByZWdzLT5tZXBjIGFzIHdlbGwgd2hpY2ggcmVmbGVjdCB0aGUgY29y
cmVjdAppbnRlcnJ1cHRpb24gcG9pbnQuCgpTaWduZWQtb2ZmLWJ5OiBDbMOpbWVudCBMw6lnZXIg
PGNsZW1lbnQubGVnZXJAbGludXguZGV2PgotLS0KIGxpYi9zYmkvc2JpX3NzZS5jIHwgNCArKy0t
CiAxIGZpbGUgY2hhbmdlZCwgMiBpbnNlcnRpb25zKCspLCAyIGRlbGV0aW9ucygtKQoKZGlmZiAt
LWdpdCBhL2xpYi9zYmkvc2JpX3NzZS5jIGIvbGliL3NiaS9zYmlfc3NlLmMKaW5kZXggMDQyMjE4
YWMuLmQ3MGYyYzljIDEwMDY0NAotLS0gYS9saWIvc2JpL3NiaV9zc2UuYworKysgYi9saWIvc2Jp
L3NiaV9zc2UuYwpAQCAtNTM1LDcgKzUzNSw3IEBAIHN0YXRpYyB2b2lkIHNzZV9ldmVudF9pbmpl
Y3Qoc3RydWN0IHNiaV9zc2VfZXZlbnQgKmUsCiAJaV9jdHgtPmE2ID0gcmVncy0+YTY7CiAJaV9j
dHgtPmE3ID0gcmVncy0+YTc7CiAJaV9jdHgtPmZsYWdzID0gc3NlX2ludGVycnVwdGVkX2ZsYWdz
KHJlZ3MtPm1zdGF0dXMpOwotCWlfY3R4LT5zZXBjID0gY3NyX3JlYWQoQ1NSX1NFUEMpOworCWlf
Y3R4LT5zZXBjID0gcmVncy0+bWVwYzsKIAogCXJlZ3MtPm1zdGF0dXMgJj0gfihNU1RBVFVTX1NQ
UCB8IFNTVEFUVVNfU1BJRSk7CiAJaWYgKHJlZ3MtPm1zdGF0dXMgJiBNU1RBVFVTX01QUCkKQEAg
LTU4Niw3ICs1ODYsNyBAQCBzdGF0aWMgdm9pZCBzc2VfZXZlbnRfcmVzdW1lKHN0cnVjdCBzYmlf
c3NlX2V2ZW50ICplLAogewogCXN0cnVjdCBzc2VfaW50ZXJydXB0ZWRfc3RhdGUgKmlfY3R4ID0g
JmUtPmF0dHJzLmludGVycnVwdGVkOwogCi0JcmVncy0+bWVwYyA9IGNzcl9yZWFkKENTUl9TRVBD
KTsKKwlyZWdzLT5tZXBjID0gaV9jdHgtPnNlcGM7CiAKIAlyZWdzLT5tc3RhdHVzICY9IH5NU1RB
VFVTX01QUDsKIAlpZiAocmVncy0+bXN0YXR1cyAmIE1TVEFUVVNfU1BQKQotLSAKMi41NS4wCgoK
LS0gCm9wZW5zYmkgbWFpbGluZyBsaXN0Cm9wZW5zYmlAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRw
Oi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL29wZW5zYmkK
