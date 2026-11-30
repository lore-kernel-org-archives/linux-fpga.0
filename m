Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.166.238
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796062927;
	b=nol8GqZ/0QXraPVDyL0jUueZXlDUce1f6HWMu4CU4RK6TDe5kREbkFnIcvXWXh+Bko6l
	 hWtwbm5bjDAIgQsjPCZhI0PXuUy6Y+IcVpFyfZp06wYKaIFqbm2xNfcmlPkPONWTqvJoj
	 vQLDruxxBDRWefxGi3Jejosr8i4YNtYf25qH/QMSE0ByCSXFVPCKofnrjeyUzVvCiZNmz
	 39LMfyN672e3PIxh7RVTS3Gu+b9yxfGgQ+dYwb5QkVXZRlRMMEbo25i1iT10dxzuUmCQ4
	 lEPg9d/h8CA+PQGoRW9PvirDQvyJwqI2vCOcCNIA2qJw1FioV0PL65E66dAJumINO2w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796062927;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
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
	bh=/cdtP+CHAaDbfz/q1mU0A9NyKD2ZQFaEM94neSbDUcM=;
	b=advZT9BCQBUn/RSn9aF/8rt9qqWv4w7QWqarxtLKb74qTww1WAlns1vafpxBHoWVUBq8
	 duO2BZO3Gl7ONTnocOjgyccMxe5SxEBUsuiDEtT7Zt9nxnRWks2x8Th3iGFe8sI2SF5ZP
	 LJWYa2NpdDekEELeqds7GR9Qq9xhnl27dm6gEZAqsYskh2dOObEcy++xuXflPAjjV/J4H
	 9D96WM09+MJ1G5csHN6pFyufLpZ3y5GO7z/ajcsXfo/+QnslZhgYZglUKaP7+B3TnRnsI
	 nnHZS04gLUaRIlIhsiBweHsj+JyQk5ody+4MNyntteG9bC2OroDo/keAV4DeS4XkbzA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=windriver.com;
	spf=pass smtp.mailfrom=windriver.com;
	dkim=pass header.d=windriver.com header.i=@windriver.com header.a=rsa-sha256 header.s=PPS06212021 header.b=jeu9jUEf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.166.238
Received: from mx0a-0064b401.pphosted.com (mx0a-0064b401.pphosted.com [205.220.166.238])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58F05606A320;
	Mon, 30 Nov 2026 18:22:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58F05606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=windriver.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=windriver.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=windriver.com header.i=@windriver.com header.a=rsa-sha256 header.s=PPS06212021 header.b=jeu9jUEf
Received: from pps.filterd (m0250809.ppops.net [127.0.0.1])
	by mx0a-0064b401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUHmJYB733678;
	Mon, 30 Nov 2026 10:21:54 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=windriver.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	PPS06212021; bh=/cdtP+CHAaDbfz/q1mU0A9NyKD2ZQFaEM94neSbDUcM=; b=
	jeu9jUEfyQTH3TSSaAlrzdg01TAmM/z3cs02IMB5hZG516vJOeAjLjGEyV2wHjAL
	oV88dKf3iwxnBnorzSyR3G9+am+gIAz392ngE7NF4aBTKNWSweP4r8klzCostUlH
	g+u89lY6GhZSZHladjpgoQhZKxR875+9uvOkcVc7FmK5hWyjmb3DPJIP5dSIdbZ5
	HymrSzxaIc5lDPUagWYi/YU2Cqqy7NPIGxGQ+PLaR4FM3/kyjuE5xrQ7aLcbHpRF
	VrbPf2PWouQdKoDK1NbaM45F278AVRZZiYFCXfqQsw1ko5ru6hHGFfCQ09v4Q13y
	KSG6gMOSgBWDApqLhu6Qrg==
Received: from byapr05cu005.outbound.protection.outlook.com (mail-westusazon11020130.outbound.protection.outlook.com [52.101.85.130])
	by mx0a-0064b401.pphosted.com (PPS) with ESMTPS id 4j7ybhtrjy-2
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 30 Nov 2026 10:21:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=d5ymLnJxOdnUx9UPzV91OYMUp158AEqUZ7wUWKBgbN3GElfqaAuEWuDAoXLfmJJzGbtbXqy+uRHcjJKi4UuJ/ZFqJ9yQoayEBwbubKDJD2hQLrxlT6DTWKoHjPk0RXrTitGXHXJuzk2AA9HLiuvcf3nWvm/dISlQQh+ChrWYtM6Z/YyPf8yc/stjBOIx+tV1Qov6xxVwMvk1dqsO6ayS9FmhKYTZiDAMJAdcIy83rNWfvqPlE3F08InpUK0cs16AZbL7fNl1kdMgdXGZ3kFqEK4KumErUiybqhYQdcNxxSAi1h9r3alJujRDUPL9D6wZeuJ24rc+PCOw+R3wcYLAJg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/cdtP+CHAaDbfz/q1mU0A9NyKD2ZQFaEM94neSbDUcM=;
 b=TH1DgyIzdjludYNI3Cc+QMVpdLp647WatQqB3oOFvcnX2Q/L9xKuZTaw6u2h2LIjabCrGoHUnf/Amgf6WFsm+d3COmfIqv0LqutEHW4OlNHW7XpGg+QA6fdGU7ZV3i0RAxivQKBaXy8r/nXg3sf2V0no0X4yrQJRa/5nZvFtf65qMurE++vPFHfEY5KOa2bafHJ2k2s4JpU5xYmkgJb6cyBDO46DNZ1PPKdolWw/MjGJX9HzHq4t40pnSck8eelnDoonWCcWdbkD/yuewzCDwDZ5q1/7PUAO7nDDVFTyd8em+p6oTbWO9fDB/rfo4seaS5QOpbiCinpJ0WdjuDyBCg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=windriver.com; dmarc=pass action=none
 header.from=windriver.com; dkim=pass header.d=windriver.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=windriver.com;
Received: from SJ2PR11MB7546.namprd11.prod.outlook.com (2603:10b6:a03:4cc::8)
 by CH0PR11MB5316.namprd11.prod.outlook.com (2603:10b6:610:bf::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 18:21:50 +0000
Received: from SJ2PR11MB7546.namprd11.prod.outlook.com
 ([fe80::ca9b:dcf:8881:bced]) by SJ2PR11MB7546.namprd11.prod.outlook.com
 ([fe80::ca9b:dcf:8881:bced%4]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 18:21:50 +0000
From: "Ionut Nechita (Wind River)" <ionut.nechita@windriver.com>
To: Xu Yilun <yilun.xu@linux.intel.com>, Moritz Fischer <mdf@kernel.org>
Cc: Xu Yilun <yilun.xu@intel.com>, Tom Rix <trix@redhat.com>,
        Peter Colberg <peter.colberg@intel.com>, linux-fpga@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: [RFC PATCH v2 1/2] fpga: dfl: sync device file operations with feature device removal
Date: Mon, 30 Nov 2026 20:21:31 +0200
Message-ID: <20261130182132.56809-2-ionut.nechita@windriver.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130182132.56809-1-ionut.nechita@windriver.com>
References: <20261130182132.56809-1-ionut.nechita@windriver.com>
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
X-MS-Office365-Filtering-Correlation-Id: 3939fd89-610d-4e12-de12-08df4f0ecd5c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|52116014|376014|1800799024|10070799003|366016|23010399003|5023799004|11063799006|261009223027099003|22082099003|18002099003|10067099003|56012099006|261102130727099003|261028144727099003|261026121527099003|261026140227099003|261022075727099003|261021121427099003|261022105027099003|261102123227099003|261021123027099003|261022115727099003;
X-Microsoft-Antispam-Message-Info:
	D69NJyxPfYsU2bdTKrFNZ5Imto4ajEg5LKU5kxpaO8XyuuYU3plNZCZSm80tScwGz8U+ydn5qPHkE9Hblp9Xt8bSxuF1xy3ypXYxw10iMN4SBmoCuBdBk5dyOVJrNAzDSu89jL1L71htIB/W214LRZL+M+E5yUvQup5JHJwqCtkEfHbPirEsqleZine6JIinZO1pR8BZy+N6YnVTjRCeUZzeB7oLjA3yrvi8pk8NSD6mueZx4jSFqBZduQUMTUSMtR4ffCSSGKq2th4r16ZZQeY/wTNK/cGWQ8rt+y/9IOIa9fgMyXcNxxOlfL4psSMScyy4b/fCotCENWIcRoHTu6MPdbrEoVCp0CmG66XBizlqSSAOw3Rx2dmJOg9o4hW9KLAR9sg06NDGEMgBRhJ++WQX0j6EvBUTDVeS9/2jGhyBf3ly+sVKHOxc6igt3VBSxTza6tr2QOHzJccMIus20RP5Kgm/CktOOFJL9EeStuo2GGoihH5geaZfYgcv/nWoUAZewgZucLU4q3cpenzvd380ahquT4UQPO9o9qNp3hSHe/olVYDyMSQ1zxH/nZkk6WdtQT4QmighfcCkQVb5yOxK7tB/NqqEcEAmBsQMtLqU6mQ40gWEfM8EY7g1+EM90FTNnjxJ6kMpYOkTSeCf2QMgMsHfiLCsA6jLusRPxcQ=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ2PR11MB7546.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(52116014)(376014)(1800799024)(10070799003)(366016)(23010399003)(5023799004)(11063799006)(261009223027099003)(22082099003)(18002099003)(10067099003)(56012099006)(261102130727099003)(261028144727099003)(261026121527099003)(261026140227099003)(261022075727099003)(261021121427099003)(261022105027099003)(261102123227099003)(261021123027099003)(261022115727099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?8KYVNZEDHzbt+0AKKSHF8lvLI7fdoFHjWqLUBQ8EE+dN+vY5Zn284WGmPELY?=
 =?us-ascii?Q?sEnF9Iwg2f+48O1HAPar0kmJL4GvdG8K3lYtSxh7v17ixYGsXr6l0UiS4N4Q?=
 =?us-ascii?Q?s2HWklI52m3tQcXJtBfGlV+WG2MmNEdNgjJXBWK3JEJZbmTb0BanVexpr5ce?=
 =?us-ascii?Q?oalCLn/9yfSec5I+UU5eZ+N+tKOxqkX7OB9Fo27+d2v4+0mZlv57+V41Jbo1?=
 =?us-ascii?Q?9UB2Bctdb7LljUlIS3VmWoJ+97MdPX8q3cvhVZtYw/oJTQYmeR0by/hwUUrX?=
 =?us-ascii?Q?tsOj27uqQVlwd7DeNU+OjN/DmkwNrGut1OEBEjr/+9x2tQkc3SoyIlw8CKX3?=
 =?us-ascii?Q?DWU/hNrBO5HMeaUq+mASyhejPGzwpa/+MYStybv1esiypeDmf4tYp9d65cyt?=
 =?us-ascii?Q?Zhucq99u1W17kjVMPIo5I/qJ9FxlqKuL8Ghs9QPtsiI04JMFIuINcxKkT7op?=
 =?us-ascii?Q?ebORKH0aWMmNRPKvrkcLEc4VDHoZ7jKWh95FILvB6Cea3yg4XS+vLbvvddqh?=
 =?us-ascii?Q?sDXOLGXIodVBrtH3xDNIDbZehirnRlNnoFmXtk4V+2wmw1X+aDkGenCJ/MTa?=
 =?us-ascii?Q?SGV7qRDpsc0qhRJqFD6F+bLznIKOTtwAQuRdEv6MSc9LuOyi+ym04yqHWVRW?=
 =?us-ascii?Q?hpGEm7HOAvMYjnu2ZYvBgTPTT8eQ8wYYixNdariF1ByW++Qcmv3W34i7cJ5E?=
 =?us-ascii?Q?4b5oc7F5MbwiTDuXsny3QlWg59Puy9Hdz3EIV359o8U04zZEtgHEIFmAPTLf?=
 =?us-ascii?Q?lFpYMz1SF9mtRNc4ik5uMLxojoeXSPE6hXZXBqdIoFTejgVtekcP6VqOv0y0?=
 =?us-ascii?Q?tfMwGDm1nPylpx7XQZS91tyMHuCQCbwSx6md69zY2eTecbY17B3YIR0bjnmU?=
 =?us-ascii?Q?48V8KnwCXINo94S7Zmd7GsRD/0bUOAQ7f4nlHopUaawf4ZeDtzl6b7zRt77G?=
 =?us-ascii?Q?nDsoqQwCeAfytDlz/aXEEKlsWolyAi4yc+SQ3NoFBY0SJVCv9nM6VtqLvvbx?=
 =?us-ascii?Q?iA1PgBgCoGtqYnd++EQuxKzXl9/HPlmE9zxL2i5okyUQX3CgoTeABgZmIHmL?=
 =?us-ascii?Q?YL6tkkS3NAK2MRR3IqCUCA2mYCAWFBUf0ms0dr4tXiXDyREFLK3xbc6Q3qkr?=
 =?us-ascii?Q?x6g8OFR9yFNfnF6dZ4SB1qvczNXFFcFYF6KuxISVirauLNzKyv+bcmvWsQ/J?=
 =?us-ascii?Q?9qtrt1rReTSMyKho/wrnYjLaXS9t8ZtpEAsz4nS78qkRx6MsQiLOaStNr9e8?=
 =?us-ascii?Q?NLuiI1Z+wNquMAfq0C3ZkR24A+jhzVc0i7U1K1DUOVU4gBVyZwerTUPS2GF0?=
 =?us-ascii?Q?Wjbhkeq8wROiwY1ojkOsqc61bBNAgBvRWw+bWyGpyxL7MfLz4yAsKAkRw1zf?=
 =?us-ascii?Q?ZeVhidkEZM91uwcCqU58PAv0ZL2xgiK8K0Qld4/ih/KQ0usXUNqAa7PvxcaZ?=
 =?us-ascii?Q?dQvNs/IqgFPxf9WM2c3uaKXKfCHX10jhA8xFUI/5JSvSLfAuecmxdBSkdLvB?=
 =?us-ascii?Q?7ps9pSjESt+G/nxV61b6KTVXpXFQRFgpj5LV2bhEc3eX+LkL2DvAc7Tx4/tV?=
 =?us-ascii?Q?BF6pz2fR5d0A0ketCOynKbJ41j2hUbeVnR98wPq/0f5q2pTtTUQOR78uD+ul?=
 =?us-ascii?Q?3pejHcFOZBHVrLFk7X/sZ6QnrYYYUI69hruZGO33z+LWIWNww7LrwX/gzxB5?=
 =?us-ascii?Q?iZhUatu9HRLwQCToyqFF7fnChxs79R9RX3+vHQ1fvw2TQwdNSy0g+SsaYVVX?=
 =?us-ascii?Q?i5jb8HVNLxJHJ7XLKTPvFUELRfnxKG2DZV5S06IMYJvhrQxLRmbtfQ6gia1e?=
X-MS-Exchange-AntiSpam-MessageData-1: bdfvwwArryH/CSaoBaLDpvwJVNH8zK68HLE=
X-Exchange-RoutingPolicyChecked:
	k40VpIEsA6eczRxTWpQWQH0EjhU+R5yEMnIdmFIAGI5jqfykxV6J25h78YpLsBa88uMLw18d4D1pB92cORf+x0kn6QIsvxFfsRw7wwyM1Zw2c3j0bmFdcLSSNE6g+JDhPQ/Zv5o1+iRWgj2GJq3poSXDhfECWJ12UZQCINy7aHRYuqA/o9FpQXaFNYKYsnLOk5ib5VqjaqboPgDpUtDiPB1LHtEC6b+bNmy5uv5MtO5U/SvkCttCLEOvSLndIGeD+Xp8h0cU24cm/FFMx9DNX5r98YpluTtv/ggdGUGTO0adejfJ5A4ie0OUedTpIo50Vh7EGP2V3MztVCONBj7RZA==
X-OriginatorOrg: windriver.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3939fd89-610d-4e12-de12-08df4f0ecd5c
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR11MB7546.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 18:21:50.8235
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8ddb2873-a1ad-4a18-ae4e-4644631433be
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: sMpEQ2AjL4ww3WreKbhzhZl8nPMEc3EbKYd/grBHu0HmnFpy3ohUuLmxISMqyjY0NzfIusawd1vrJvaMg16F8/j0QQq25Wjq6K5zBK55tr4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH0PR11MB5316
X-Authority-Analysis: v=2.4 cv=TbEDJhQh c=1 sm=1 tr=0 ts=6b0dbec2 cx=c_pps
 a=X2L/u1ma8r2rsimHZpPbHg==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=zJRp6_cAMcgA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=bi6dqmuHe4P4UrxVR6um:22 a=iKiJcTA2PjBS6x5JeXcw:22 a=t7CeM3EgAAAA:8
 a=evQNSItjA-b92rbyaSsA:9 a=FdTzh2GWekK77mhwV6Dw:22
X-Proofpoint-ORIG-GUID: pSzUSSrQecQKdpnlsDtFqCdDMkvy6q_8
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA3MyBTYWx0ZWRfXw6aNnDnWFTp6
 p68GZge5Y3w88T+/DubcHHLNHdbJvZN5iXZyvXuQMcfmE95FdO+U9/PeUyO9+kAgHxnbL4ykR2F
 ovuM8NTbiiYFKPSpfOVJTIniWhFAjsQ0Wl2gWu4NfOAG66iufPNu3tc2UCKRlNllEbHd0IEJlXs
 W0/W+qZG18GfLWZIc9xk94tWRv0IP7mJCA8jA538UorrDXO9xguhTgndr813nl+eZXemWuPCJr7
 uulCsLoY6MpoQ/jwd6dA0WLYu1REg+jZkwhhArmlHgg3O5WGLUUM7ZT1G9kAuGg8vQ+bhdCccHW
 Nv/F2jkcq6wTobz5+hYmtmCUHUrJff+dCwgBNyBRE4ScBr87bwVMlS8Vf0tkn0Qr7EPifbCyruu
 AVlkI996Dqkjp76j7lwPFI4AYBWG5eQMGr4FSrMctBgmgWYm4isYdqokLSNp654n8b4Zv+BMJ7C
 Ykacar+w1XEXRS4n8og==
X-Proofpoint-GUID: pSzUSSrQecQKdpnlsDtFqCdDMkvy6q_8
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA3MyBTYWx0ZWRfXzWv8+lPefZAz
 glotXMRGORkWeQJs/Zdj8M1vgCQ6LRZ871/+uOC0heESScy9cWfOW9f7hd6mvWy/8J7ZmDPUhho
 bHqr+z9qFxcoR8euSOb+7K+lzy4GQEFtjT6mHojdnqZ0YHXj+UMm
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 priorityscore=1501 bulkscore=0 adultscore=0
 suspectscore=0 clxscore=1011 malwarescore=0 lowpriorityscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300073

From: Ionut Nechita <ionut.nechita@windriver.com>

The device file of an FME or a port can stay open after its feature
device is removed, for example when the card is removed for an FPGA
image reload. The file operations keep using the feature device data,
which is allocated with devm on the parent PCI device and freed when
dfl-pci is unbound, so a later ioctl, mmap or release() accesses freed
memory. Nothing orders the operations in progress against the removal
either.

Add a rw_semaphore to the feature platform data, which an open file
keeps alive, and hold it for read around the file operations. When the
cdev ops are unregistered, take it for write and mark them unregistered:
operations in progress finish first, later ones fail with -ENODEV, and
release() no longer touches the device.

The DMA map ioctl takes mmap_lock with the semaphore held, and mmap is
called with mmap_lock held, so mmap only trylocks the semaphore.

Fixes: 39ea74e33edc ("fpga: dfl: factor out feature device data from platform device data")
Signed-off-by: Ionut Nechita <ionut.nechita@windriver.com>
---
 drivers/fpga/dfl-afu-main.c | 75 ++++++++++++++++++++++++-------
 drivers/fpga/dfl-fme-main.c | 48 ++++++++++++++++----
 drivers/fpga/dfl.c          | 88 ++++++++++++++++++++++++++++++++++++-
 drivers/fpga/dfl.h          | 26 ++++++++---
 4 files changed, 203 insertions(+), 34 deletions(-)

diff --git a/drivers/fpga/dfl-afu-main.c b/drivers/fpga/dfl-afu-main.c
index 245468b7b9220..1caf60a19687c 100644
--- a/drivers/fpga/dfl-afu-main.c
+++ b/drivers/fpga/dfl-afu-main.c
@@ -602,31 +602,40 @@ static struct dfl_feature_driver port_feature_drvs[] = {
 
 static int afu_open(struct inode *inode, struct file *filp)
 {
-	struct dfl_feature_dev_data *fdata = dfl_fpga_inode_to_feature_dev_data(inode);
-	struct platform_device *fdev = fdata->dev;
+	struct dfl_feature_platform_data *pdata = dfl_fpga_inode_to_pdata(inode);
+	struct dfl_feature_dev_data *fdata;
 	int ret;
 
+	fdata = dfl_fpga_dev_ops_enter(pdata);
+	if (!fdata)
+		return -ENODEV;
+
 	mutex_lock(&fdata->lock);
 	ret = dfl_feature_dev_use_begin(fdata, filp->f_flags & O_EXCL);
 	if (!ret) {
-		dev_dbg(&fdev->dev, "Device File Opened %d Times\n",
+		dev_dbg(&fdata->dev->dev, "Device File Opened %d Times\n",
 			dfl_feature_dev_use_count(fdata));
-		filp->private_data = fdev;
+		filp->private_data = pdata;
 	}
 	mutex_unlock(&fdata->lock);
 
+	dfl_fpga_dev_ops_exit(pdata);
+
 	return ret;
 }
 
 static int afu_release(struct inode *inode, struct file *filp)
 {
-	struct platform_device *pdev = filp->private_data;
+	struct dfl_feature_platform_data *pdata = filp->private_data;
 	struct dfl_feature_dev_data *fdata;
 	struct dfl_feature *feature;
 
-	dev_dbg(&pdev->dev, "Device File Release\n");
+	/* The device is gone, and so may be fdata. */
+	fdata = dfl_fpga_dev_ops_enter(pdata);
+	if (!fdata)
+		return 0;
 
-	fdata = to_dfl_feature_dev_data(&pdev->dev);
+	dev_dbg(&fdata->dev->dev, "Device File Release\n");
 
 	mutex_lock(&fdata->lock);
 	dfl_feature_dev_use_end(fdata);
@@ -640,6 +649,8 @@ static int afu_release(struct inode *inode, struct file *filp)
 	}
 	mutex_unlock(&fdata->lock);
 
+	dfl_fpga_dev_ops_exit(pdata);
+
 	return 0;
 }
 
@@ -760,17 +771,15 @@ afu_ioctl_dma_unmap(struct dfl_feature_dev_data *fdata, void __user *arg)
 	return afu_dma_unmap_region(fdata, unmap.iova);
 }
 
-static long afu_ioctl(struct file *filp, unsigned int cmd, unsigned long arg)
+static long __afu_ioctl(struct dfl_feature_dev_data *fdata, unsigned int cmd,
+			unsigned long arg)
 {
-	struct platform_device *pdev = filp->private_data;
-	struct dfl_feature_dev_data *fdata;
+	struct platform_device *pdev = fdata->dev;
 	struct dfl_feature *f;
 	long ret;
 
 	dev_dbg(&pdev->dev, "%s cmd 0x%x\n", __func__, cmd);
 
-	fdata = to_dfl_feature_dev_data(&pdev->dev);
-
 	switch (cmd) {
 	case DFL_FPGA_GET_API_VERSION:
 		return DFL_FPGA_API_VERSION;
@@ -802,17 +811,33 @@ static long afu_ioctl(struct file *filp, unsigned int cmd, unsigned long arg)
 	return -EINVAL;
 }
 
+static long afu_ioctl(struct file *filp, unsigned int cmd, unsigned long arg)
+{
+	struct dfl_feature_platform_data *pdata = filp->private_data;
+	struct dfl_feature_dev_data *fdata;
+	long ret;
+
+	fdata = dfl_fpga_dev_ops_enter(pdata);
+	if (!fdata)
+		return -ENODEV;
+
+	ret = __afu_ioctl(fdata, cmd, arg);
+
+	dfl_fpga_dev_ops_exit(pdata);
+
+	return ret;
+}
+
 static const struct vm_operations_struct afu_vma_ops = {
 #ifdef CONFIG_HAVE_IOREMAP_PROT
 	.access = generic_access_phys,
 #endif
 };
 
-static int afu_mmap(struct file *filp, struct vm_area_struct *vma)
+static int __afu_mmap(struct dfl_feature_dev_data *fdata,
+		      struct vm_area_struct *vma)
 {
-	struct platform_device *pdev = filp->private_data;
 	u64 size = vma->vm_end - vma->vm_start;
-	struct dfl_feature_dev_data *fdata;
 	struct dfl_afu_mmio_region region;
 	u64 offset;
 	int ret;
@@ -820,8 +845,6 @@ static int afu_mmap(struct file *filp, struct vm_area_struct *vma)
 	if (!(vma->vm_flags & VM_SHARED))
 		return -EINVAL;
 
-	fdata = to_dfl_feature_dev_data(&pdev->dev);
-
 	offset = vma->vm_pgoff << PAGE_SHIFT;
 	ret = afu_mmio_region_get_by_offset(fdata, offset, size, &region);
 	if (ret)
@@ -847,6 +870,24 @@ static int afu_mmap(struct file *filp, struct vm_area_struct *vma)
 			size, vma->vm_page_prot);
 }
 
+static int afu_mmap(struct file *filp, struct vm_area_struct *vma)
+{
+	struct dfl_feature_platform_data *pdata = filp->private_data;
+	struct dfl_feature_dev_data *fdata;
+	int ret;
+
+	/* mmap_lock is held, see dfl_fpga_dev_ops_tryenter() */
+	fdata = dfl_fpga_dev_ops_tryenter(pdata);
+	if (!fdata)
+		return -ENODEV;
+
+	ret = __afu_mmap(fdata, vma);
+
+	dfl_fpga_dev_ops_exit(pdata);
+
+	return ret;
+}
+
 static const struct file_operations afu_fops = {
 	.owner = THIS_MODULE,
 	.open = afu_open,
diff --git a/drivers/fpga/dfl-fme-main.c b/drivers/fpga/dfl-fme-main.c
index b5f22d97742e5..10473dd13bfc3 100644
--- a/drivers/fpga/dfl-fme-main.c
+++ b/drivers/fpga/dfl-fme-main.c
@@ -604,29 +604,40 @@ static long fme_ioctl_check_extension(struct dfl_feature_dev_data *fdata,
 
 static int fme_open(struct inode *inode, struct file *filp)
 {
-	struct dfl_feature_dev_data *fdata = dfl_fpga_inode_to_feature_dev_data(inode);
-	struct platform_device *fdev = fdata->dev;
+	struct dfl_feature_platform_data *pdata = dfl_fpga_inode_to_pdata(inode);
+	struct dfl_feature_dev_data *fdata;
 	int ret;
 
+	fdata = dfl_fpga_dev_ops_enter(pdata);
+	if (!fdata)
+		return -ENODEV;
+
 	mutex_lock(&fdata->lock);
 	ret = dfl_feature_dev_use_begin(fdata, filp->f_flags & O_EXCL);
 	if (!ret) {
-		dev_dbg(&fdev->dev, "Device File Opened %d Times\n",
+		dev_dbg(&fdata->dev->dev, "Device File Opened %d Times\n",
 			dfl_feature_dev_use_count(fdata));
-		filp->private_data = fdata;
+		filp->private_data = pdata;
 	}
 	mutex_unlock(&fdata->lock);
 
+	dfl_fpga_dev_ops_exit(pdata);
+
 	return ret;
 }
 
 static int fme_release(struct inode *inode, struct file *filp)
 {
-	struct dfl_feature_dev_data *fdata = filp->private_data;
-	struct platform_device *pdev = fdata->dev;
+	struct dfl_feature_platform_data *pdata = filp->private_data;
+	struct dfl_feature_dev_data *fdata;
 	struct dfl_feature *feature;
 
-	dev_dbg(&pdev->dev, "Device File Release\n");
+	/* The device is gone, and so may be fdata. */
+	fdata = dfl_fpga_dev_ops_enter(pdata);
+	if (!fdata)
+		return 0;
+
+	dev_dbg(&fdata->dev->dev, "Device File Release\n");
 
 	mutex_lock(&fdata->lock);
 	dfl_feature_dev_use_end(fdata);
@@ -637,12 +648,14 @@ static int fme_release(struct inode *inode, struct file *filp)
 						  feature->nr_irqs, NULL);
 	mutex_unlock(&fdata->lock);
 
+	dfl_fpga_dev_ops_exit(pdata);
+
 	return 0;
 }
 
-static long fme_ioctl(struct file *filp, unsigned int cmd, unsigned long arg)
+static long __fme_ioctl(struct dfl_feature_dev_data *fdata, unsigned int cmd,
+			unsigned long arg)
 {
-	struct dfl_feature_dev_data *fdata = filp->private_data;
 	struct platform_device *pdev = fdata->dev;
 	struct dfl_feature *f;
 	long ret;
@@ -673,6 +686,23 @@ static long fme_ioctl(struct file *filp, unsigned int cmd, unsigned long arg)
 	return -EINVAL;
 }
 
+static long fme_ioctl(struct file *filp, unsigned int cmd, unsigned long arg)
+{
+	struct dfl_feature_platform_data *pdata = filp->private_data;
+	struct dfl_feature_dev_data *fdata;
+	long ret;
+
+	fdata = dfl_fpga_dev_ops_enter(pdata);
+	if (!fdata)
+		return -ENODEV;
+
+	ret = __fme_ioctl(fdata, cmd, arg);
+
+	dfl_fpga_dev_ops_exit(pdata);
+
+	return ret;
+}
+
 static int fme_dev_init(struct platform_device *pdev)
 {
 	struct dfl_feature_dev_data *fdata = to_dfl_feature_dev_data(&pdev->dev);
diff --git a/drivers/fpga/dfl.c b/drivers/fpga/dfl.c
index 6f5fa7b2fc54f..f1b7e22954c6c 100644
--- a/drivers/fpga/dfl.c
+++ b/drivers/fpga/dfl.c
@@ -45,6 +45,17 @@ static const char *dfl_pdata_key_strings[DFL_ID_MAX] = {
 	"dfl-port-pdata",
 };
 
+/*
+ * An FME ioctl can release a port, which unregisters the port's cdev ops
+ * while the FME's ops_rwsem is held for read.
+ */
+static struct lock_class_key dfl_ops_rwsem_keys[DFL_ID_MAX];
+
+static const char *dfl_ops_rwsem_key_strings[DFL_ID_MAX] = {
+	"dfl-fme-ops",
+	"dfl-port-ops",
+};
+
 /**
  * struct dfl_dev_info - dfl feature device information.
  * @name: name string of the feature platform device.
@@ -645,6 +656,10 @@ int dfl_fpga_dev_ops_register(struct platform_device *pdev,
 {
 	struct dfl_feature_platform_data *pdata = dev_get_platdata(&pdev->dev);
 
+	down_write(&pdata->ops_rwsem);
+	pdata->ops_unregistered = false;
+	up_write(&pdata->ops_rwsem);
+
 	cdev_init(&pdata->cdev, fops);
 	pdata->cdev.owner = owner;
 
@@ -663,15 +678,80 @@ EXPORT_SYMBOL_GPL(dfl_fpga_dev_ops_register);
 /**
  * dfl_fpga_dev_ops_unregister - unregister cdev ops for feature dev
  * @pdev: feature dev.
+ *
+ * The device file may still be open. Wait for the file operations in
+ * progress and make the later ones fail, so that none of them reaches
+ * the feature device once it is gone.
  */
 void dfl_fpga_dev_ops_unregister(struct platform_device *pdev)
 {
 	struct dfl_feature_platform_data *pdata = dev_get_platdata(&pdev->dev);
 
 	cdev_del(&pdata->cdev);
+
+	down_write(&pdata->ops_rwsem);
+	pdata->ops_unregistered = true;
+	up_write(&pdata->ops_rwsem);
 }
 EXPORT_SYMBOL_GPL(dfl_fpga_dev_ops_unregister);
 
+/**
+ * dfl_fpga_dev_ops_enter - begin a file operation on a feature device
+ * @pdata: platform data of the feature device.
+ *
+ * Keep the cdev ops from being unregistered until dfl_fpga_dev_ops_exit().
+ *
+ * Return: the feature device data, or NULL if the cdev ops have been
+ * unregistered. In that case the feature device data must not be used.
+ */
+struct dfl_feature_dev_data *
+dfl_fpga_dev_ops_enter(struct dfl_feature_platform_data *pdata)
+{
+	down_read(&pdata->ops_rwsem);
+	if (pdata->ops_unregistered) {
+		up_read(&pdata->ops_rwsem);
+		return NULL;
+	}
+
+	return pdata->fdata;
+}
+EXPORT_SYMBOL_GPL(dfl_fpga_dev_ops_enter);
+
+/**
+ * dfl_fpga_dev_ops_tryenter - dfl_fpga_dev_ops_enter() for mmap
+ * @pdata: platform data of the feature device.
+ *
+ * An ioctl can take mmap_lock with the ops held, e.g. to account pinned
+ * pages. With mmap_lock already held, do not wait behind an unregister
+ * that waits for that ioctl: fail if the cdev ops are being unregistered.
+ *
+ * Return: the feature device data, or NULL.
+ */
+struct dfl_feature_dev_data *
+dfl_fpga_dev_ops_tryenter(struct dfl_feature_platform_data *pdata)
+{
+	if (!down_read_trylock(&pdata->ops_rwsem))
+		return NULL;
+
+	if (pdata->ops_unregistered) {
+		up_read(&pdata->ops_rwsem);
+		return NULL;
+	}
+
+	return pdata->fdata;
+}
+EXPORT_SYMBOL_GPL(dfl_fpga_dev_ops_tryenter);
+
+/**
+ * dfl_fpga_dev_ops_exit - end a file operation on a feature device
+ * @pdata: platform data of the feature device.
+ */
+void dfl_fpga_dev_ops_exit(struct dfl_feature_platform_data *pdata)
+{
+	up_read(&pdata->ops_rwsem);
+}
+EXPORT_SYMBOL_GPL(dfl_fpga_dev_ops_exit);
+
 /**
  * struct build_feature_devs_info - info collected during feature dev build.
  *
@@ -863,7 +943,7 @@ binfo_create_feature_dev_data(struct build_feature_devs_info *binfo)
  */
 static int feature_dev_register(struct dfl_feature_dev_data *fdata)
 {
-	struct dfl_feature_platform_data pdata = {};
+	struct dfl_feature_platform_data pdata = {}, *ppdata;
 	struct platform_device *fdev;
 	struct dfl_feature *feature;
 	int ret;
@@ -890,6 +970,12 @@ static int feature_dev_register(struct dfl_feature_dev_data *fdata)
 	if (ret)
 		goto err_put_dev;
 
+	ppdata = dev_get_platdata(&fdev->dev);
+	init_rwsem(&ppdata->ops_rwsem);
+	lockdep_set_class_and_name(&ppdata->ops_rwsem,
+				   &dfl_ops_rwsem_keys[fdata->type],
+				   dfl_ops_rwsem_key_strings[fdata->type]);
+
 	ret = platform_device_add(fdev);
 	if (ret)
 		goto err_put_dev;
diff --git a/drivers/fpga/dfl.h b/drivers/fpga/dfl.h
index 9a65617bb8702..b8db43519f6d6 100644
--- a/drivers/fpga/dfl.h
+++ b/drivers/fpga/dfl.h
@@ -24,6 +24,7 @@
 #include <linux/iopoll.h>
 #include <linux/io-64-nonatomic-lo-hi.h>
 #include <linux/platform_device.h>
+#include <linux/rwsem.h>
 #include <linux/slab.h>
 #include <linux/uuid.h>
 #include <linux/fpga/fpga-region.h>
@@ -345,10 +346,19 @@ struct dfl_feature_dev_data {
  *
  * @cdev: cdev of feature dev.
  * @fdata: dfl enumeration data for the dfl feature device.
+ * @ops_rwsem: held for read by the file operations, for write when the cdev
+ *	       ops are unregistered.
+ * @ops_unregistered: set when the cdev ops are unregistered.
+ *
+ * The platform data lives as long as the feature device, which an open
+ * device file keeps alive. @fdata does not: it belongs to the parent device
+ * and may be freed once the feature device is removed.
  */
 struct dfl_feature_platform_data {
 	struct cdev cdev;
 	struct dfl_feature_dev_data *fdata;
+	struct rw_semaphore ops_rwsem;
+	bool ops_unregistered;
 };
 
 static inline
@@ -418,15 +428,17 @@ int dfl_fpga_dev_ops_register(struct platform_device *pdev,
 			      const struct file_operations *fops,
 			      struct module *owner);
 void dfl_fpga_dev_ops_unregister(struct platform_device *pdev);
+struct dfl_feature_dev_data *
+dfl_fpga_dev_ops_enter(struct dfl_feature_platform_data *pdata);
+struct dfl_feature_dev_data *
+dfl_fpga_dev_ops_tryenter(struct dfl_feature_platform_data *pdata);
+void dfl_fpga_dev_ops_exit(struct dfl_feature_platform_data *pdata);
 
-static inline struct dfl_feature_dev_data *
-dfl_fpga_inode_to_feature_dev_data(struct inode *inode)
+static inline struct dfl_feature_platform_data *
+dfl_fpga_inode_to_pdata(struct inode *inode)
 {
-	struct dfl_feature_platform_data *pdata;
-
-	pdata = container_of(inode->i_cdev, struct dfl_feature_platform_data,
-			     cdev);
-	return pdata->fdata;
+	return container_of(inode->i_cdev, struct dfl_feature_platform_data,
+			    cdev);
 }
 
 #define dfl_fpga_dev_for_each_feature(fdata, feature)			    \
-- 
2.56.1

