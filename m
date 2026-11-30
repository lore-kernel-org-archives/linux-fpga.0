Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.166.238
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796062922;
	b=QsAlew2PCSe//s7thkh+WPX9Jj0L0EJI2DT2VeCuxWk1jZJvLdPF7b0YiqQwvowaNWmx
	 xgGnxK30dwhTgpwq5xuEhCfEWrB0VaVJk9vcMYq1Ujzu78pfB8xuWNg3WoHC5cbBRqO46
	 wzBywlTUNAAVpBBFixMqF29aSSgLCCp9qtuMox6bxWr5/JY4tcswV+OZkOsxXhH/G+KhM
	 gfTa4RshWQFbX/JJ+CCxC0y24FhORVUyAIwr1BuuIXGSDON6fXqwRcI13RebG3KGbB14d
	 icFh2xkoHPYFc4m49h8LptTEH+Hf+vq7TCDSVW5mwT3yLDqOgcDT2CH6527uPuCBTHg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796062922;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:Content-Transfer-Encoding:
	 Content-Type:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:
	 X-MS-Exchange-AntiSpam-MessageData-1:X-Exchange-RoutingPolicyChecked:
	 X-OriginatorOrg:X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=rD8XWpH+jYLFqumebuTtKTcVze9rf9IFXJZRWd75G8w=;
	b=ZBLKh+QPPHxl+fWhlRQNZJiouMcn08eSpznJlv4G3v7+ZYhYjEk9A6lyANerWmZqfKDU
	 7nhDFo9LAKxkhu5TvPXtcr/qxK9P4SvgfAd0n0mx8wJ4CqHJo23Zr6g4fKQYbzUH+MhzW
	 gUEZIb+1Bt8qDN16N816WNexUiaSXrpa3qRMaT3g1r17jMyZjD7C7QTvr9E1YMYTCt0U7
	 NbRxjzTliogcd2fJZv6CGX3ihQUSNPywr2RWvHzqaeoZT6uVTWDqx+CiaRaCGGD2IWtua
	 HkTxY/GYPzvjNv18bHtZqMWB75mSYW6bNLuyedTJXYGAXmnybCABgz+gjcZzJVNba1g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=windriver.com;
	spf=pass smtp.mailfrom=windriver.com;
	dkim=pass header.d=windriver.com header.i=@windriver.com header.a=rsa-sha256 header.s=PPS06212021 header.b=YRjSHedr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.166.238
Received: from mx0a-0064b401.pphosted.com (mx0a-0064b401.pphosted.com [205.220.166.238])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2325606A320;
	Mon, 30 Nov 2026 18:22:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2325606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=windriver.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=windriver.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=windriver.com header.i=@windriver.com header.a=rsa-sha256 header.s=PPS06212021 header.b=YRjSHedr
Received: from pps.filterd (m0250809.ppops.net [127.0.0.1])
	by mx0a-0064b401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUHmJYA733678;
	Mon, 30 Nov 2026 10:21:53 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=windriver.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:message-id:mime-version:subject:to; s=PPS06212021; bh=rD8XWpH+j
	YLFqumebuTtKTcVze9rf9IFXJZRWd75G8w=; b=YRjSHedrRARjXfAvHaPVH3a9g
	M2LLEIIsmAqV95Gsrw6YyhwyAaRefX4rdeaX+eBplBE+k+NtkxImgMjgy9qPdRjn
	YgjEt7u6VDDgM33jAqmiyDU5jB65FSZAIsSv9qLPJwojSS4T0yYt8nt7GLxV8n5C
	h/wjXNpQ/BRSkR5tUIXRLI9mxUUR9TpQl4rWR773gizjqLwg0Z50NQ04Yq4IkYqX
	+EbW+kEJjbcLs0DW6AcwyIRRaVY7vweZLgcHleqDlEfXGXEUeZaXYTy6ZY8EmPfn
	9XVKrNCvurbNkw2XG5F5dF4TpvMUnpN1YYNAGtMXsndJvFa/P9X3OS96GnxEQ==
Received: from byapr05cu005.outbound.protection.outlook.com (mail-westusazon11020130.outbound.protection.outlook.com [52.101.85.130])
	by mx0a-0064b401.pphosted.com (PPS) with ESMTPS id 4j7ybhtrjy-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 30 Nov 2026 10:21:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Afr+8MRAHyHHAeZDYP9AFCBlvTnj6ms+PnafPTCZ+/VGCtn1nfeSJyhU4Yfw5u4Ev4fg/swA6sKEevQ1RTRxc1DR5dAuTIlqPIXXoBW/fOQjAKRl/Xh2x8OwfzuMazk0ZSIeavyjqk2PcPcQbG4p8z9VR3ieXZsAkltfyNKsYvwzVUX9dbYzNZ0TO6Y4Vl9sBPb7q9hO6AhXzkHIcgzODHNbNi8ywo+bA97SySv9wm7YwJ76CTNEwz9VXspvnT7bWde90b4kzUQy6I3oD7vdvK460QMIb+iENBcltOm3hu9LdLyDHXgr4h3Xg47vKGfSPL62wA3pqsvXqlLD+3RV9w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=rD8XWpH+jYLFqumebuTtKTcVze9rf9IFXJZRWd75G8w=;
 b=pQyBHQSuQAl2jOhi1ICZVA2VjQ1wduSrfhmBTFK/bzZnrOIZr9P/XNq9nM6i7p2USbO9g9cGzShi3YYa08gyN+oG9gIj5B6pt6VlPGengslBeE/gvTGOX6ep0527pgBDbLrFwQQNtY82is83W7F8sQTjNloVIjkwRDkcBGlBtzu80VnBshfWYinR4mrYBg0C7tD+CHU1cM/jrAJIL9Gr89lGA2oFsOPvmpEWJVi2EgMtmCAGGJ3AccumP5vgspCGjGGWaCCZTkMFqB/avDFortqSsvmxe6qv4lgpVXw8KVCkP9sF7bNf0MmLLIX18CIS1sc00TewZaWFgRP88ZnXbA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=windriver.com; dmarc=pass action=none
 header.from=windriver.com; dkim=pass header.d=windriver.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=windriver.com;
Received: from SJ2PR11MB7546.namprd11.prod.outlook.com (2603:10b6:a03:4cc::8)
 by CH0PR11MB5316.namprd11.prod.outlook.com (2603:10b6:610:bf::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 18:21:48 +0000
Received: from SJ2PR11MB7546.namprd11.prod.outlook.com
 ([fe80::ca9b:dcf:8881:bced]) by SJ2PR11MB7546.namprd11.prod.outlook.com
 ([fe80::ca9b:dcf:8881:bced%4]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 18:21:48 +0000
From: "Ionut Nechita (Wind River)" <ionut.nechita@windriver.com>
To: Xu Yilun <yilun.xu@linux.intel.com>, Moritz Fischer <mdf@kernel.org>
Cc: Xu Yilun <yilun.xu@intel.com>, Tom Rix <trix@redhat.com>,
        Peter Colberg <peter.colberg@intel.com>, linux-fpga@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: [RFC PATCH v2 0/2] fpga: dfl: sync device file operations with feature device removal
Date: Mon, 30 Nov 2026 20:21:30 +0200
Message-ID: <20261130182132.56809-1-ionut.nechita@windriver.com>
X-Mailer: git-send-email 2.56.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: VI1PR0102CA0026.eurprd01.prod.exchangelabs.com
 (2603:10a6:802::39) To SJ2PR11MB7546.namprd11.prod.outlook.com
 (2603:10b6:a03:4cc::8)
X-Mailing-List: linux-fpga@vger.kernel.org
List-Id: <linux-fpga.vger.kernel.org>
List-Post: <mailto:linux-fpga@vger.kernel.org>
List-Help: <mailto:linux-fpga+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fpga+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fpga+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fpga+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ2PR11MB7546:EE_|CH0PR11MB5316:EE_
X-MS-Office365-Filtering-Correlation-Id: 82282fcf-3145-4e8c-7763-08df4f0ecb74
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|52116014|376014|1800799024|10070799003|366016|23010399003|5023799004|11063799006|6133799003|261009223027099003|18002099003|10067099003|56012099006|261028144727099003|261026140227099003|261022075727099003|261021121427099003|261022105027099003|261102123227099003|261021123027099003|261022115727099003;
X-Microsoft-Antispam-Message-Info:
	d/U9FSa8An4u5TLSuAuajbf+s4y5t4/D9f86ZgcRdCCXYSFhSCBKgmk2FNiAkV/KJ7mSVsUXF+FZKwMpS1sGjcJa3AExztkMaZQlUDDqtagBfd1tVnQuGg3Pa/PTrLZD37zpUlPdknTL9jDxZU4uuAzMM9ZqoUWnUGaO1qXWPIBVbjrZEyyDmHEUXPNPf8REsLLcWRlTWoCrYtm3YFMvwV5SXxre0Jt0agnnzqgYbwQ1zBC+YOXY0hUeGemXrz6SvJTN/i6jg2ndZx6YDzZX9N5YpOIlK/Pm+pv2et0BVRuED200BFCvL8vyYT3YnOm0xQlyCacRfKgfXchtc6HVW1tNOwsT9NEn9b5eJ7HuqWDk7Ms9eslqmARlOnCRj+xTJiO9OVWZLNAWwesWavKrT9EY6V1AREiIV4kpAuBlAEihLmNmVzIYnsJFfhkRamABtU4b6p+AJ0+iLVHLtVHIiFPMprEfMlTtbXXrDeRLW5OuIBC5m4vkttMJkpEPvfiPA0j9WCYhqw7BTt1SOS0ETwhFtQmd7IqalMm2PKX0fyb6z0a//OTjTCiF0P/OsHdwPWCnXlcUYRSvWEu9GOuffzM3NNMSh6Wt36uUt7B4SxB/7SCAYXBSRPko8BPwSpA4
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ2PR11MB7546.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(52116014)(376014)(1800799024)(10070799003)(366016)(23010399003)(5023799004)(11063799006)(6133799003)(261009223027099003)(18002099003)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261022075727099003)(261021121427099003)(261022105027099003)(261102123227099003)(261021123027099003)(261022115727099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?Ff/OCSRyia5qO5fNlyvgH8MyHWjl8To4utxmrM2+Zi2OgMjK6Wt0uqy3UHPf?=
 =?us-ascii?Q?B0mJUqhvWyDhW2izlOdNE65YnLXCQ48F0o+fXPu8WqiiveK4EG62Df0An4vi?=
 =?us-ascii?Q?2t8DXGhT+LeOw1a0MxYjVWav6XA3XJyMo1YpNPQf1QqZkLaFiq8TxWvbXXvy?=
 =?us-ascii?Q?ytqMjLEM6VQtUHZSBNptBOny37rLEj0H9vtnri1WAhFB1JY8m/DqRCy2WSJD?=
 =?us-ascii?Q?xn1GfRYUfcbpZbMJYFKlCahYkOxZOuylWwaf0rqD5OaaySgAtIpN4r7/+qXm?=
 =?us-ascii?Q?RpAMAtl7Xi7dApwj4Aj126YG3pyDLT09XMwKicMntCSBuoivh+zFefV4Ffvz?=
 =?us-ascii?Q?q4NkqDMsjIORoMyErHNo7SXdwjq700vpfRMX9ROKY3kv1cO+hxN3ZGJxo94e?=
 =?us-ascii?Q?kX/Unz8sjR3tqj0NWbNt2tMmuQxwzx3ByFU6PED5nvsbpEcs3xSdlb0rczvY?=
 =?us-ascii?Q?TwhtAFzl7owW0F20PZrqxzBJzvg9PgmoPY5UJKw2aJJBf4Ee/tgHWRJGkPOK?=
 =?us-ascii?Q?VGQckShi1z9Sm+xvmSCciRVwIyQ3GUnyjYwEwe7jWvP+sD6g/KFy2v2VA9XS?=
 =?us-ascii?Q?8TvO64l7ZVqlYimfNO09JwXv6RL6y1xTJ+OJa5gsLxcQPHaojQMaF35Jzp6i?=
 =?us-ascii?Q?jbiWtheTKpk8Q0SumTo5Izh6gLb1Psop2+EwIhj4Pg2buDnPobzZN0R8z1Di?=
 =?us-ascii?Q?6sPDk4wSriW4ST6i5ctHzm1ur4cJkk1cmD81hkz/5c/y54w42jSyAMYY1BSb?=
 =?us-ascii?Q?nWr8V3o3nqHxtH39jk6TIgEJLWx981bbLaP9GUuAnkbXo9H8B/BpwJRZmqNT?=
 =?us-ascii?Q?7sX4JyrJ/dgyEFF7guNn/6Dpvl+Afwq/HmsjHf4g8tkILfiKLv9gP7fFSyBy?=
 =?us-ascii?Q?jT3IDaGhBrUIB0qf8VnDk/S5Q9BpkKOxEBXXqsFjjdNb9+pjP33qNL025mkp?=
 =?us-ascii?Q?yuTN9NMYRudFLxcUkC8vcqUixWSNG0CnTUuHq0f2HyaCUH8EEPJQ3BtQJqq0?=
 =?us-ascii?Q?RiMKuuW64ZdFzzSMyNWV0x5+2hGOm/I2JOYvjWuqCdTZYe2LAUI5GUELOTtx?=
 =?us-ascii?Q?YrnvvpLVhseztIeF0QhpHyIq2KhOE7HHQVaw9dBQu4dkmX1gbivvctemlfVI?=
 =?us-ascii?Q?1WY872AmxZWbm2thv0NxUb86glUXK3PxArs+aWNc4yqXqGwCya+Qadcrqhia?=
 =?us-ascii?Q?PHO2TTgTa/9N+SMoxEjWD1K5zWHAEYsxctnXvk7hw54HGBg6jNsx87XAKL+t?=
 =?us-ascii?Q?FOWas7S+vtGjlpgHcrer86fyk5UGAjGXy5iSWZCmKnqLqBo9JPh9NTK2GgnB?=
 =?us-ascii?Q?963md/EjqZiA91xIUJOxrdv2BeljM35G2NBllmEsqfP8Ym7QpXT0JX5xMJaW?=
 =?us-ascii?Q?zkGPWXcCrgIX4VmYWioQ9LixDUoN5iB1gfbG+M6nKfjKt/bTK62EIA44gDVi?=
 =?us-ascii?Q?wrBtoUpKNrN0YM50XODedvTyTjlMn9K48o5NhdsOYvI599z6M0DxdOh3jnon?=
 =?us-ascii?Q?E25QFtezaJvx/pgifdkukxlGn91x0AMcqiL+lr9WCCaSgMOkckwaWO3YpE31?=
 =?us-ascii?Q?jYfdKPmfG4BNi742Z/kyxXUv6MVVSaWu34xKpgWfNbA3RYlfhuW8s4kI5j6G?=
 =?us-ascii?Q?mQlKeO5yMIUQBh6Xk8cmZjS2EZBM3lJQ3xBGUtc66Jrvd+I3YmsrFnjvqJPm?=
 =?us-ascii?Q?pVtE5RY6paBoOz2UapCzTMX1rCT5/Eg0xCAQrmf52BzCp2zHk/KD1d/LytrB?=
 =?us-ascii?Q?McgBycyktU2PrhHwiWvXPoM4UaTi//tWewcg0m5Xd74lCD8/3wPOJdDKKjEn?=
X-MS-Exchange-AntiSpam-MessageData-1: Faon9EGJr1ScSG/ovENp6+M10IX0gckVlzc=
X-Exchange-RoutingPolicyChecked:
	OYQUb99SIwVG+nC5tfKlNG14KftdXjJPWw13WgfGBbviqdh3Gf2Y+B40mCwmo2+iPZYCtE0i1D0VFZ1zgQmFcTDX8+1n4CxTqols3PMQWVGMfg6IZhtIqufu4+HCXQRn9o3Y+bWlWIZiMJBhIVwqSGVeTsY2jv1VE61hrFKkWZEstq0dOCL4AwIb9fC8Wgn5svogKBkqovdW+JDu10fVXKx/gWVHmOMPuv7SJ3yYYlFjmOHtZQszbaQKVY/UNMUuqXXVi6OxTosrV2KYKavVQtJcQVCeycay5P1o9wL0KrtB8C9WhuUYdyon88p50VbIkD7XMSixMZV182fyKN9jwg==
X-OriginatorOrg: windriver.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 82282fcf-3145-4e8c-7763-08df4f0ecb74
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR11MB7546.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 18:21:47.8580
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8ddb2873-a1ad-4a18-ae4e-4644631433be
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: /jSy1RFvfkyJpA1+AtW4xCYVnqKfy1rhiiNThDkSozpvbsNm7TTY/4TVXpf4Ks1EZZ+wBj6O4Pp82/6D5dg9Vu6oXRTRVKd03fSXQzj6+UI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH0PR11MB5316
X-Authority-Analysis: v=2.4 cv=TbEDJhQh c=1 sm=1 tr=0 ts=6b0dbec1 cx=c_pps
 a=X2L/u1ma8r2rsimHZpPbHg==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=zJRp6_cAMcgA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=bi6dqmuHe4P4UrxVR6um:22 a=iKiJcTA2PjBS6x5JeXcw:22 a=VwQbUJbxAAAA:8
 a=t7CeM3EgAAAA:8 a=4kbwi9S5G5nbrSKQl4UA:9 a=FdTzh2GWekK77mhwV6Dw:22
X-Proofpoint-ORIG-GUID: vAvbvRY8wkaXctOADIzwxJnsC_uY_SA8
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA3MyBTYWx0ZWRfX0QrumkIjpMjz
 I+WaGhOC68yU8Oii3YWr85dSnao1AbbvqS9iQ8dbIl4oXDqqSN2u2aWodHl0hPvmzVwIlwhKxoG
 MKAhcgPhBcKOFWi3IlNO73dr0lYV/zYl6jBU8csBbY1OLMfVGYhpImEXcV4MArtr0+aRvtMsQLq
 OISebG6heLX/oHMPPTAvnw9gGCkz1w4P7qIWUTfZBxs72gM1A/ywl39p0r62QcZyzsaYFNfa0B2
 sSlbDKe0ZFS0VVVYpTpBOmI2rtdSgQTyxX2+UcHJQBOjmKlqopLMzFxyMSqrTcOUtzYyUdpGPe2
 t86OO/P3iMxwCo1UOd2Tv4uu98KsSzJyWnPSf9MAblUnYzsKhgCumx0fSpcaUPCLU26bZdYrX7N
 OOsjd4SvgDV1YuKn0eoITKMXb9U3pitHZ8JCMl0Xtsbkfk8VK+tvPW/fybRep4j5u2UT7g5yIzw
 Eu3tPv6tMqhmxrzZusQ==
X-Proofpoint-GUID: vAvbvRY8wkaXctOADIzwxJnsC_uY_SA8
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA3MyBTYWx0ZWRfX2IyXnoTYCjyF
 6V7BO+BbYCbeIDoYQK1gcQgSoaYw6ORjCQsEqZOGyMzhGJqV0XucxfolVAGCJfNg2EDrtN4FrZT
 4BE2ka0XcS7AePoHGhC0S0W8l5OqEefWvrvYPFsvsbvJndErQDjt
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 priorityscore=1501 bulkscore=0 adultscore=0
 suspectscore=0 clxscore=1011 malwarescore=0 lowpriorityscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300073

The eventfd triggers bound through the FME and port device files are
only released when the last user closes the file. If the card is
removed while a file is held open with a trigger bound, for example for
an FPGA image reload on an Intel FPGA PAC N3000, dfl-pci frees the
MSI-X vectors with the handlers still requested.

v1 released the triggers from dfl_fpga_dev_feature_uinit(). As Yilun
pointed out, nothing there synchronizes with the ioctls: they read
feature->ops without a lock, so a SET_IRQ ioctl in flight could bind a
trigger again right after the cleanup. Looking closer, the file
operations are not synchronized with the removal at all, and since the
feature device data was moved to devm on the PCI device, a release(),
ioctl or mmap after dfl-pci is unbound uses freed memory.

Patch 1 synchronizes the file operations with the unregistration of the
cdev ops, through a rw_semaphore in the feature platform data, which an
open file keeps alive. Patch 2 releases the irq triggers there, which
is the v1 fix on top of that.

This is an RFC because it has not been tested on hardware yet. It is
built with W=1 (allmodconfig, PROVE_LOCKING=y) on next-20261127, and
applies to and builds on a 6.18-based tree. I plan to test it on an
N3000 later this week, removing the card with the FME and port files
held open and irqs bound, and with SET_IRQ racing the removal, and to
send a non-RFC version with the results. Comments on the approach are
welcome meanwhile.

Not covered here:
- MMIO mappings set up through mmap before the removal are not revoked.
- Unbinding and rebinding only the dfl-fme or dfl-port platform driver
  with the file open still reuses a cdev that is in use, as before.

v1: https://lore.kernel.org/all/20261124145734.38683-1-ionut.nechita@windriver.com/

Changes in v2:
- Synchronize the file operations with the removal (new patch 1).
- Release the triggers when the cdev ops are unregistered, under the
  new lock, instead of in dfl_fpga_dev_feature_uinit().

Ionut Nechita (2):
  fpga: dfl: sync device file operations with feature device removal
  fpga: dfl: release irq triggers when the device file ops are
    unregistered

 drivers/fpga/dfl-afu-main.c | 75 +++++++++++++++++++++-------
 drivers/fpga/dfl-fme-main.c | 48 ++++++++++++++----
 drivers/fpga/dfl.c          | 98 ++++++++++++++++++++++++++++++++++++-
 drivers/fpga/dfl.h          | 26 +++++++---
 4 files changed, 213 insertions(+), 34 deletions(-)


base-commit: e5aad2bdbbee783611d32599f89cea3f12f9593d
-- 
2.56.1

