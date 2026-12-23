Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98122606A333
	for <opensbi@archiver.kernel.org>; Wed, 23 Dec 2026 06:49:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rkeKdiHL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=E9MLyMIgyhj6cP87FkSu5mA2TeX97UzxSXie10sq/8E=; b=rkeKdiHL/Yfzfv00y+GOvilADj
	Q5EzL88/5I3jcyQWu8okZXkpRsVPzgAnt2cvdd2oUtxlfDm1A85b2SashF5tBYcL9/YUzW8taMRd9
	AUZ6/wz+LPmnXZQ9/PHkand88FOr7PGUBRdTXzNwzEVBBsYF2GlCRIEeolaRM2XuO3498YGfCJrhX
	UHHKADlgsQ5PWEu9QLJwNlYJpnHYD98nyyl/pBpvJtM8FfPnak4pV+oI07P2lXYFKYZzkNbTBa+DW
	mwjz/JSVPMP6/oZt7QWAT6aTL/rE8y9iph0k2sfUuMJmB2Qa76TpiMoHUROSuuoK+Zkyrvr1xOEhc
	ysBJwfeA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgG9i-0000000Ce7s-1CWK;
	Wed, 23 Dec 2026 06:48:58 +0000
Received: from mail-bjschn02on20713.outbound.protection.partner.outlook.cn ([2406:e500:4440:2::713] helo=CHN02-BJS-obe.outbound.protection.partner.outlook.cn)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgG9f-0000000Ce10-1bIt
	for opensbi@lists.infradead.org;
	Wed, 23 Dec 2026 06:48:56 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=NtgVADEi/tlqlYRumDxQUiu9cpdtiZGbMa6DAEv7rgthKDhLk6A7560Ucgu9oHKcCEVdMdiagV9zQZPNFxHWRol5YWfOWaxhEfoqtTA6zXfTMya2mjnrSeGYcMsHr3fBcvFGovlNNMdKk9+AzIxH5RHsgN8oiu4RsMGt2RzH7zLlmz4C6PfeWDwaonOzZ4+IHkqnzkGvo+QGa5u02ogHV6QozcrNhIx6Uy3ngOUC5ODadXvluluAKcNPZQDYUv88iQUBlDwA5Y6jj00iPoHdZnFWJ2k1G06T5Pi8KQ2B9wmoN1v0vn0EhwnW3GuSDbrh9unKZH/EJfhUg3vlY8TfAQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Jq5xt1dyk45MbfPN02m2/eCFSemZqhjp6y/IBSpr+KI=;
 b=R3juomTSRlotfpaqRa+n6UtZP5fRuXUXrq7bIeg9/tAvplSOAHieIQFSzAeQHulWhABGMPnc9mPJ6RfVwqrOcKsOwzKc/Nrx/54ASNZGe02U4la2tU9MvfR2cmz4oCXBUXDGQ52NfoO+MnMgGRVs9oCuPQfRlTTe3WZXH7NChQj0ETlnGx+s3M5XyicSErIpbZZh4aZoP5z0BBKKp7qxquHdgZoEWRRC/Axh/8aw5RF3ypkC1KIIgqhFHlU9z1zlXuCG14wQ/xfjR//FsFP0C8PRjOBCzl30kXCVcDSXN9T0fpVqDH04jfVnAV4sCaS8WSSU42T5CzYu69ZLDZ2HNg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=starfivetech.com; dmarc=pass action=none
 header.from=starfivetech.com; dkim=pass header.d=starfivetech.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::18) by BJXPR01MB0501.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:16::22) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.11; Wed, 23 Dec
 2026 06:48:29 +0000
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 ([fe80::88f8:86eb:a080:3eca]) by
 BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn ([fe80::88f8:86eb:a080:3eca%6])
 with mapi id 15.21.0731.010; Wed, 23 Dec 2026 06:48:29 +0000
From: Joshua Yeong <joshua.yeong@starfivetech.com>
To: opensbi@lists.infradead.org
Cc: anup@brainfault.org,
	Joshua Yeong <joshua.yeong@starfivetech.com>
Subject: [PATCH 4/5] lib: sbi: Build the CPPC code only when it is enabled
Date: Wed, 23 Dec 2026 14:48:05 +0800
Message-ID: <20261223064806.2959081-5-joshua.yeong@starfivetech.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223064806.2959081-1-joshua.yeong@starfivetech.com>
References: <20261223064806.2959081-1-joshua.yeong@starfivetech.com>
X-ClientProxiedBy: NT0PR01CA0035.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c510:c::12) To BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BJXPR01MB0535:EE_|BJXPR01MB0501:EE_
X-MS-Office365-Filtering-Correlation-Id: 6dc72e4c-8e25-4a00-879c-08df60c0c060
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|52116014|23010399003|1800799024|376014|5023799004|56012099006|18002099003|22082099003|38350700014|261021123027099003|261021121427099003|261102123227099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info: cvw8IJTpP5ebPkwUK5pro3krlpBhjakDaCZG7ael5Y+dGSawtIguExuE/d+BlIh95ymUMdmjVtRdEqdGAbNG8JD7E5yZH/qyzo7N0RXFociWJxE83i2isgX6GACA7awuBAmhJqDXu4D4DBLpr5iQHWNmIFEnaof/JS3n0khf2RiD3cC3zw4OozQHs4O5LIBBQvenTQdhpTIRIVxp0JcNEn3HkfZU1rm8o1EXpFgosZ4rEl1Vc8wYpf1G6LsEdeY2MbNcHrIcbdpRs4Qj27y8JU3Rju1MpSDROI4AqHug/xLbcUluTbqHAMgexvC2VUVB5WyCyALtOyyvRI1dNIhxP9zyxEbBd2vjhhADpUK1x1/BRariKdpOI7S/WZH98Vwc6RLHbRaOiTAE8htr9R1IcNAv3PeVI1vj7mMUHVbGTW/JMBJBpwtFBq6BT6O7oQY87Zuy3IktKwK81s3WQRvBke+hfH5pbHmXncum6NdvxQcf3J6zHRXaFGir6SF563fOSaojopasf2rmQ9gCcoiSb74ByBLpstz7ESUjwUVjq7li9RqqMRRxEJKFg7ZaDAGi
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn;PTR:;CAT:NONE;SFS:(13230040)(366016)(52116014)(23010399003)(1800799024)(376014)(5023799004)(56012099006)(18002099003)(22082099003)(38350700014)(261021123027099003)(261021121427099003)(261102123227099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?6nOjlGNpaAYc487mgOE1LjmoCl+gyGBN6nubmpUERbref/hz57zBEC2kmEFM?=
 =?us-ascii?Q?mSOU9yxncapeifeBAT0x0oAFCpujvQY6pQii9R+2LsC6SREHsJUoWILD9QRF?=
 =?us-ascii?Q?IbTyKrJtcjMucjT39qHncLKyK4fkZZhzrxF5+ft+Zegfo9fbPuYZg4WN/erx?=
 =?us-ascii?Q?VXV3aDfoyGt0l6JKy5NVXKQvj3tOiMT8FAR0YZ0UG1VKOHFSuJM+G+rcbWB0?=
 =?us-ascii?Q?OTIU7UB/fAyokridnOWoSXeYlaDluGHJfpzqkzwe0zDRXiDS54aqycf8L8gL?=
 =?us-ascii?Q?RjoStDk5Yryz3v16G3d5bPy9lE/q3pqEoQR8S461ojeCdQMNyUX9ueg673TB?=
 =?us-ascii?Q?n79iiSvAx+LK5tp21cHC36RqysM2+gqnGG7qmT58YIKhK5o9eHuXcH32l9QI?=
 =?us-ascii?Q?cKDltimHWCNAvBoTv0VE662ZKW1h27sAIj3dgWzwtWKdI9oPbNEOQCZkDeXQ?=
 =?us-ascii?Q?3Xlu7cIRmUNNeTS8NIkkGPB51TvAXbujSJAQhX/qGqRzWi3CcEedVkEZsm1Z?=
 =?us-ascii?Q?gUvWimCiW6S3mOODXTLLveVtY6Ue/e7LqdfhP1mkoKntgAqdQp4YRtjs1xZu?=
 =?us-ascii?Q?gpEEbHZRY8jPWRDj86+Q+BNUHE0tHxQkEx+uFvZLUkFNWLHUNk3h0wYls2sn?=
 =?us-ascii?Q?3eJ3NqDVwyDRCUPjp5kVHkCvW3vN+inNJNS/X+3i7kITHuNOO7+GmO5cXVuu?=
 =?us-ascii?Q?6uiuVXNydVSY562gBQ3Y02TBjxMpOJRCvv+UbUDQlp4vHsKcCIp3gbWOwJ2l?=
 =?us-ascii?Q?1RqgDeCnavoxN4l9ILJunC2/Q8wPXzv/iKJMUQoOpOrkYa0fg0InN61SYJ4R?=
 =?us-ascii?Q?uq+8dI52t9z8/hEAPcvOUMQS9jrMVRNfP8iY9AKiZKQJCdK/MT4qbpCGqBdl?=
 =?us-ascii?Q?7HcfBFizW/HD6OV1kpwMC+D0piYElfW1M8O7iFU3BhOyzn7C7i8ZCtlKIw9d?=
 =?us-ascii?Q?Ti6DDF+h7cXlWITIq8ve4y9cmG0v3sk55EI8+oa86gM+NveM0/io6Y4o7gJj?=
 =?us-ascii?Q?2shgJ9McQHVW8XA/D5HPeqpFZyvhyYD8tbV+hPZhuFjTerX7ST+kOSWxA/lU?=
 =?us-ascii?Q?vU6mcAYYhOUrihXYWEr30L9hrKOz+1hBowO4bXW1WoCrVxFCIYXOSg+pgY8d?=
 =?us-ascii?Q?jjxUlX9Q3jUiIItoXYyxly1aHs9Pk0dHIqNlrGaZr2Jbwf7Vg4c9mtEXAtjd?=
 =?us-ascii?Q?+4bmdUyn7w0Mm/xABZt58igskuYe80aIO8nakW8XEunSWvrAIRUFTMYPUfcr?=
 =?us-ascii?Q?0KV35HFPyAyCLUL0fMFqXkmfj6nwRRLGrh+TmaVJmr7dIF5annc8IB906JNB?=
 =?us-ascii?Q?9Eqx4pdp63zinnDqbcxhu1+qIntA6PIIbKGk105kh3VsEdW3VQ+HbgnGwlWm?=
 =?us-ascii?Q?1YFOkaZMOuEE5eQC8AJ3+pwv8KhuuR7Z2l9lciiMnrWLkhm00IduPry1iuig?=
 =?us-ascii?Q?TfcQYNWKpzcc5xGP09Vf6DkkUlKefJJeu6t8Fi4vj3T1Q9vMhLe9qWj7a9at?=
 =?us-ascii?Q?h0mo/dREG2LU6ysDWg9xucvWepIxezCCjG6ZRWY6QsQ+Z7yM55AeeWnpZwvN?=
 =?us-ascii?Q?+VuBhO2vUKQVvzY8bmQ8WHEMsiFQhdv9SWixY6tK7aatVPQOMRncShScGHiq?=
 =?us-ascii?Q?IIp6gfm1PugWJUhIO7uNJO7pCSIF7VZRsBuVldszcmdX7fUEUl9C9v+t1bOi?=
 =?us-ascii?Q?zTm4DCyVUHV2ymJoNBZnc0q9XfuXsgyJ/o5xJc1slX06ye0kOYXWHEYg0l40?=
 =?us-ascii?Q?sh57vbvzJox2NW6qOAJLGPsKPt6xZ8Y=3D?=
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6dc72e4c-8e25-4a00-879c-08df60c0c060
X-MS-Exchange-CrossTenant-AuthSource: BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 06:48:28.9125
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: JZzzADWIqoeqxSdgoMzSbBaHnEWmdfvdPuEv7xeX9UEykry//Tdlzn1KCWx9xAMj/67MpSmy5R7BGm2OCv2/I75gHQA5P040+Ffy2yAUXDo=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BJXPR01MB0501
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_224855_426577_5EE6C266 
X-CRM114-Status: UNSURE (   9.49  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.9 (-)
X-BeenThere: opensbi@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <opensbi.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/opensbi/>
List-Post: <mailto:opensbi@lists.infradead.org>
List-Help: <mailto:opensbi-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/opensbi>,
 <mailto:opensbi-request@lists.infradead.org?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "opensbi" <opensbi-bounces@lists.infradead.org>
X-Spam-Status: No, score=-18.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Without SBI_ECALL_CPPC no supervisor can reach the CPPC device, but the
code that holds it is still built in. Build it only with the option.
A driver can still register its device: sbi_cppc_set_device() then does
nothing and sbi_cppc_get_device() returns NULL.

Signed-off-by: Joshua Yeong <joshua.yeong@starfivetech.com>
---
 include/sbi/sbi_cppc.h | 13 +++++++++++++
 lib/sbi/objects.mk     |  2 +-
 2 files changed, 14 insertions(+), 1 deletion(-)

diff --git a/include/sbi/sbi_cppc.h b/include/sbi/sbi_cppc.h
index edf73f52..140b4f7e 100644
--- a/include/sbi/sbi_cppc.h
+++ b/include/sbi/sbi_cppc.h
@@ -25,6 +25,8 @@ struct sbi_cppc_device {
 	int (*cppc_write)(unsigned long reg, uint64_t val);
 };
 
+#ifdef CONFIG_SBI_ECALL_CPPC
+
 int sbi_cppc_probe(unsigned long reg);
 int sbi_cppc_read(unsigned long reg, uint64_t *val);
 int sbi_cppc_write(unsigned long reg, uint64_t val);
@@ -32,4 +34,15 @@ int sbi_cppc_write(unsigned long reg, uint64_t val);
 const struct sbi_cppc_device *sbi_cppc_get_device(void);
 void sbi_cppc_set_device(const struct sbi_cppc_device *dev);
 
+#else
+
+static inline const struct sbi_cppc_device *sbi_cppc_get_device(void)
+{
+	return NULL;
+}
+
+static inline void sbi_cppc_set_device(const struct sbi_cppc_device *dev) { }
+
+#endif
+
 #endif
diff --git a/lib/sbi/objects.mk b/lib/sbi/objects.mk
index de33ab33..940cde79 100644
--- a/lib/sbi/objects.mk
+++ b/lib/sbi/objects.mk
@@ -106,6 +106,6 @@ libsbi-objs-y += sbi_ubsan.o
 endif
 libsbi-objs-y += sbi_unpriv.o
 libsbi-objs-y += sbi_expected_trap.o
-libsbi-objs-y += sbi_cppc.o
+libsbi-objs-$(CONFIG_SBI_ECALL_CPPC) += sbi_cppc.o
 libsbi-objs-$(CC_SUPPORT_VECTOR) += sbi_vector.o
 libsbi-objs-y += sbi_fp.o
-- 
2.43.0


-- 
opensbi mailing list
opensbi@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/opensbi
