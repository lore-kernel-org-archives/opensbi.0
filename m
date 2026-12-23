Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 035C8606A31A
	for <opensbi@archiver.kernel.org>; Wed, 23 Dec 2026 06:23:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jyEbVfB2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=yNBC1k0g8TNLk3Egz98RP0wDMYlGs/dfqbPjPGIe7GU=; b=jyEbVfB2tUp7BdnXfJyvTXtJwk
	SPMSeJhTsNuA2pak41Ip2Q4iempiafPW/BymVflCIr+iry3UXIDQRwFGx2CVqKkniaxbflKpH8bvj
	8Tmpy/4H2v2IDxWTcWl062ktTehocs5PpD19UTjkKIJ0Ls2RnKgQUrIkX4Ih24sGeT6dnMBd9cmNf
	1XTDo/etFS2cWPmJiihrGDn2X9pKllyLzaDeetzqpr9htl69s9jIOMcxaDILGsOyMQm8PryL5L7M1
	82aj60iqEbarmhD4gmq6dPPLJcrqAA9GJ8S9V4olik+Or5Ojtq/wPjPntumIZTRwV+p1f+t5GUEyw
	J8XpXENw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgFlI-0000000CZkb-13hf;
	Wed, 23 Dec 2026 06:23:44 +0000
Received: from mail-sh0chn02on20712.outbound.protection.partner.outlook.cn ([2406:e500:4420:2::712] helo=CHN02-SH0-obe.outbound.protection.partner.outlook.cn)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgFlD-0000000CZiC-3eGF
	for opensbi@lists.infradead.org;
	Wed, 23 Dec 2026 06:23:42 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=cARHC2/pXRmCikkZHgwuAo2lQNnPCapu099SOHNLPoUxjYgxGCCd9t2luOStlnV/XD+QfXLPU+jQ+ME/5nLHnsQ+godkQ8481hCr8B4M5N4m0+53T+OBLSaPW4JZxwcbE022hm9n3yDgWU30Uka62HAX+EIcDYQQMsheOEB+HzBalemSQgxf9EQAE0bPQwE2cpiFoXGSRIPao+k9yL3KvHmY/ascAAI842+8twjfTDUhsKqG6Ftnx9LQVwX2EqbFD8q3J9s+TeXyY5tLl49pwKQ1uAnavtW7aa6+Yr0IDwph1JqYYDDUq1NrUpzBsv/tP2vjgO0R4QedjfYRJK/5uA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=h7jMGhR0t2a8Ybp+Eiyb1ZptYaw8vey4SKCYtidF0iw=;
 b=V1zrWSHafXHe2mkBsa0GUBoDd88aB8ON8nQAFXEvwkXlXar6NyeJ436nsj0nL6JtmBzH1YNJjvB2NLn+oIzWxTgOOyi7nyHwfi4CQZhH6pZ/8owLOcHSqC38VwDTLMV8JJSe5L4bckmml8ypcm37kBTwonsYiVhLHSAWoMiL+Cqa3DK8Fa28KwCAIk6dcawo3oMSJnq/U9KGIQLLXt0Ac+7rZUYDtueSO3rN63qDs1QXcIvvhtLHpBoDnpxzV6fhKlwUlwYRQ9GFpMTTNtTuRVdPAIQ/6dAiohnG0P2hAp3OS3FTRPrmX3mT/Dhd7EuB6yvtdcdO5HDNXX+/+TnWrQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=starfivetech.com; dmarc=pass action=none
 header.from=starfivetech.com; dkim=pass header.d=starfivetech.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::18) by BJXPR01MB0726.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:1a::18) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.11; Wed, 23 Dec
 2026 06:23:21 +0000
Received: from BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 ([fe80::88f8:86eb:a080:3eca]) by
 BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn ([fe80::88f8:86eb:a080:3eca%6])
 with mapi id 15.21.0731.010; Wed, 23 Dec 2026 06:23:21 +0000
From: Joshua Yeong <joshua.yeong@starfivetech.com>
To: opensbi@lists.infradead.org
Cc: anup@brainfault.org,
	rahul.pathak@oss.qualcomm.com,
	Joshua Yeong <joshua.yeong@starfivetech.com>
Subject: [PATCH] lib: utils/mailbox: Make the RPMI message timeout configurable
Date: Wed, 23 Dec 2026 14:23:05 +0800
Message-ID: <20261223062305.2958817-1-joshua.yeong@starfivetech.com>
X-Mailer: git-send-email 2.43.0
X-ClientProxiedBy: NT0PR01CA0001.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c510::12) To BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c211:15::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BJXPR01MB0535:EE_|BJXPR01MB0726:EE_
X-MS-Office365-Filtering-Correlation-Id: 9298bcf0-0b53-4f4c-80d7-08df60bd3da1
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|52116014|56012099006|18002099003|261028144727099003|261022105027099003|261026121527099003|261026140227099003|261021135927099003|261021121427099003|261021123027099003|261102123227099003|261009223027099003|10067099003|38350700014;
X-Microsoft-Antispam-Message-Info: kmpj4o6C2lvwRC3WTuxMcv1vOAWR4metvdDNp4HXiposbUb9iHj+5jBHhh/X9bPLs7+yDYQBrAwOac/Pk48PzqZkgP/l83EieHFwRTRw8c4sJRDk1qPZ506BTFXwKQQm1AGyzoz4IVUcYWaWkok/oGgZazg77XVhG53eGj73yiMLP0TP3uJqW33TNKApNq3mqyPms0l37YBJ63UlQsQ7Cmp2PkGOVQxhcgRiCwweeJRe/ibM6hESWr9TLqjtChBlvzIDbC/rFONGQBCQ4l7M99Ctr6qP5iTmj524RMG0hS3CIMR/shPaam2wrk+p496SLTWBohIb2S/3TCJbm0Vxbcx48sNwT1BPbnmzIrpkgy9i5YIb5YR2vDtA0GcOGRaauXJjlsC1mWQeoQuOVplZQY3jk72vVzTld077BnQZQokLZR1r/NDLuXNauRg2pysYelA4+jHtU9YMUnUd7hOYEAX3DktMIabY6yP2TxD1mjt51YnomkuhNXqf6aQwX6boqRmPk4VD/tLh/G3F0D+d9ajKizSg+7V+BCerwvYvIhg2UFRMff86P3VCQagjImlS
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(52116014)(56012099006)(18002099003)(261028144727099003)(261022105027099003)(261026121527099003)(261026140227099003)(261021135927099003)(261021121427099003)(261021123027099003)(261102123227099003)(261009223027099003)(10067099003)(38350700014);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?rbyAYyPi8Vwvc3nUvtOQTLNAHAbN+VeQ/5iboxyR1CHJC6gwl6scTvpdhYAu?=
 =?us-ascii?Q?dtkU/zoLbsVyOvOj+g/eVlgz3XY/DaKfNC4d2frGQ9Ak5NYZ77fEYw2iT3um?=
 =?us-ascii?Q?VStPK8fKyNa/YCkwzkdELAyumzXeRB6mcemJRPxwex1Kg2sDmC25Jj/ItGlq?=
 =?us-ascii?Q?BDwj5b51RWCGEbSOTI7UmNvux7VRZINhySGXQeJo40GesQbt3sUveFvohV50?=
 =?us-ascii?Q?YVJrd/FzHelpEuo9zFhuZ9YKP/aZJXeMvObmVp30d7vRq9ft+zJW2VY4HwrK?=
 =?us-ascii?Q?+FIMwLMUt4NA2uAPxloVe282Dzt5G+JU4vVo58jO4rJIdDG5BgxzuwQrsI1Z?=
 =?us-ascii?Q?eTXO7Kbavz63sd7wtic0k2xqDhDe8JT17k1jZUNmFok3v+C8eYVgG2lAub0S?=
 =?us-ascii?Q?b02I/CA6wDW3ce2NeHx1hlUOT/7hsmz7z8T8955kcMKUBntjsMTq5x2RAge5?=
 =?us-ascii?Q?SUbm0XrzHaaZucjbyHDi+LN/uXWD7iRZ2JLiYW0pR2zxFwksfxPq1lZ/H/vi?=
 =?us-ascii?Q?kXulOmusKiw68JCHCB+x3CjrdFX+Ci5mgmPrZo+2z26wqZsZE1A4MV7j6mJi?=
 =?us-ascii?Q?E51QwgBU1JHCNBTpZMqpWLYqwGHx3a+eRoGbdJdvhSm5MM/tU1MPWxrIIP21?=
 =?us-ascii?Q?h/rdfu7mAC/Z7K7Izr7P3Jm12ycsyjarUCH16b3xGXFz/PTXjXsjF3Af82RO?=
 =?us-ascii?Q?hGr/Lo51lalBycqRHjdt1hCWkQhqt5vfQxv8q8ZtZQA2xoYMrYll8NQnX36z?=
 =?us-ascii?Q?0q2vVqCDCqzXV/YpM+wnHLPTGGBXqhnjmaYYCwSygigMMyK0z1gFYIRojGHx?=
 =?us-ascii?Q?H36NkXWcqee2hDRdrpYPcQ2zsl1wAGteSOY3G7evg/CvAHossTFOApBkn17U?=
 =?us-ascii?Q?pH4mRUKmfB/e2TG6TVhfXF5zWM5v+qWh+u7hWNh3AM/Fz/m9du+G6FInFPGO?=
 =?us-ascii?Q?XGhifAViX0KgoU3HTGM1Uk2YskMI4M/zr7TIlqsi5Q9oIzsaBJPYXrSzPP96?=
 =?us-ascii?Q?UNPXsjlWWzQCpn7jUcTBWqhqJP3T1mlzUB7D6i/XO/7Z55MdYEMBk9NFBkwW?=
 =?us-ascii?Q?cIVu27WSNUO+sPiiYv8aj3UnzDOxUg0Y8S1yrfHw34rhlcmiYiTZ7ErNnR9S?=
 =?us-ascii?Q?4s8SLl/0us8d0w2OBsyzbLiVTNT0hgC/LaZbvjRIlyY740J++JgmoJXUNo0G?=
 =?us-ascii?Q?syIFpwc3zqk/A/jQ1Hwa0mhRfJeJxnEbVxWnt0PmmXnTUEJ/S2xLVSuRiHpj?=
 =?us-ascii?Q?IZjfxovGlRTJJrbj0kXUR94yrlAs6c0u8gEv9ML93fgZIZ2rqWyunxu4LlIp?=
 =?us-ascii?Q?2LsdwDYLTTi/gDZzRfW1UhUk/2mDn2USeK/aUNJEelWZ7l8mRd6+s8D8Oj4G?=
 =?us-ascii?Q?1i9mkbKhuaUKavcxv9VgXjFmY/wLxljFHG9qYU/gTYzeVefd0+R+Tadhjl2E?=
 =?us-ascii?Q?YCUs29hR8WjMnsxMgEgIHZdea2DIG2jBM8kANC9KmRdg6ktDIPRbMP9PxYvH?=
 =?us-ascii?Q?DU9kvM3PK2B1ue+38FvG1bTT1uaInCwRyLP7q2Cs2YvkBcDOKHqCRC8TjKrt?=
 =?us-ascii?Q?wQrbk3R41JcWN4X2DTQPScv5Ccn6aNW8AFFHQ/umocsvxK8Ap7oDWZ+VZqnn?=
 =?us-ascii?Q?C6M+E2Xo8t6g//eeCKN+F1H0azwE0kQzEteFD+MfvD2Xep15Fo5CU1WHKAb4?=
 =?us-ascii?Q?UUVY/STclG5vPIvqM0NnqyfWmnhv8PGOTu3E3af+pN6l4UoRXZLmrWlkXgpx?=
 =?us-ascii?Q?snKHSN9a24wZT5RIYKFLzcDGx3b8pUc=3D?=
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9298bcf0-0b53-4f4c-80d7-08df60bd3da1
X-MS-Exchange-CrossTenant-AuthSource: BJXPR01MB0535.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 06:23:21.0990
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Y5bocVdJCDETsD7pIBGaFjO4BHVt+Y2LKL8yGPNn+TZnPLwKqkVdVMXZycGLnvV9nlGGhqk+RsbXHMdfk5nYDT6mxWnd8nM69V3yhm6cng8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BJXPR01MB0726
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_222340_901718_65E9F7AB 
X-CRM114-Status: UNSURE (   9.72  )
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

An RPMI message fails when the platform microcontroller does not respond
within 20 ms. That is too short for platforms where the communication can
be slow.

Add RPMI_MAILBOX_TIMEOUT_MS, with the current value as its default.

Signed-off-by: Joshua Yeong <joshua.yeong@starfivetech.com>
---
 include/sbi_utils/mailbox/rpmi_msgprot.h | 4 ++--
 lib/utils/mailbox/Kconfig                | 9 +++++++++
 2 files changed, 11 insertions(+), 2 deletions(-)

diff --git a/include/sbi_utils/mailbox/rpmi_msgprot.h b/include/sbi_utils/mailbox/rpmi_msgprot.h
index 987664c0..5ab177cf 100644
--- a/include/sbi_utils/mailbox/rpmi_msgprot.h
+++ b/include/sbi_utils/mailbox/rpmi_msgprot.h
@@ -84,8 +84,8 @@
 #define RPMI_QUEUE_HEADER_SLOTS		2
 
 /** Default timeout values */
-#define RPMI_DEF_TX_TIMEOUT			20
-#define RPMI_DEF_RX_TIMEOUT			20
+#define RPMI_DEF_TX_TIMEOUT			CONFIG_RPMI_MAILBOX_TIMEOUT_MS
+#define RPMI_DEF_RX_TIMEOUT			CONFIG_RPMI_MAILBOX_TIMEOUT_MS
 
 /** RPMI Notification event header constructor */
 #define RPMI_NOTIF_EVENT_HDR(eid, dlen)		((u32)(eid) << 16) | \
diff --git a/lib/utils/mailbox/Kconfig b/lib/utils/mailbox/Kconfig
index 6e7f2cdd..788663fc 100644
--- a/lib/utils/mailbox/Kconfig
+++ b/lib/utils/mailbox/Kconfig
@@ -26,4 +26,13 @@ config FDT_MAILBOX_RPMI_SHMEM
 
 endif
 
+config RPMI_MAILBOX_TIMEOUT_MS
+	int "RPMI message timeout (milliseconds)"
+	depends on MAILBOX
+	default 20
+	help
+	  How long to wait for the platform microcontroller to accept an
+	  RPMI message, and then to respond to it. Increase it for platforms
+	  where the communication can be slow.
+
 endmenu
-- 
2.43.0


-- 
opensbi mailing list
opensbi@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/opensbi
