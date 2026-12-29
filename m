Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798536618;
	b=FSP/v2udDfLekjI/FkYEdZgvsRZcDpHEbkcqmZ/cUXdUR91amgKATi5EL6R4fkXeztI0
	 /NuKlAh+2/vy9RKddU4831UVgfAw4vTkKaC00omYYZFvOxbt8dHhl/Zv+JAb9ufFJehHz
	 mx+TacrL/+dEaaWOKxOSorMRPJuqJJspksE7D0BKjEHlte12a8/gZEllgrLlXRQ/ZQQVw
	 LQUQqZ2hoECpr9XwINBN9+20deQ1BLIDae54/lCU9hTKzAZfeifdTlkTvvl0hq90Hy+/l
	 UgyHPT84dcsVYKdyh0vGYdyjJnHzcn2Gm6oEuP6YajTQ7bU5V3s/ODR0Sw4NC6fKQzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798536618;
	h=DMARC-Filter:X-UUID:X-CTIC-Tags:X-CID-P-RULE:X-CID-O-INFO:X-CID-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:
	 Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NjkAf0NuUuYEdIvE5eQj/Af4ASuRlaUiQeUE8F4iuAI=;
	b=nNSQvywbCGvYutM9LOkDuGdyePto/YDCO/I60Vpdn0W3gGv2c7W9STdUCCd8qpAM7kr4
	 fNBIALZuztm2Su92zLkbVFlkyBiI9XtxennCGKqJ0/OeHA4hge8YR6rrgoAr8SsaJiaPS
	 P1CR2fbPpkSCe/ypuIlxvO8J6XEh5FYJODLrpyfH4P8/QlZOwUkxm0Dr5n5ZckZ+Kwhy5
	 H/+mdFNrgm8C6d1pEz2d/3AvKWldaTN355AHRLpnloKA5wcMSy9RsdInpRUK4wQ1U0xt/
	 0u/2xBbwewqyTNjb1rlFotAOQqACRfmB24L8NTvmH9MPp6IXUEvdBjAHr54wn0HTD+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5E00606A31F
	for <mptcp@lists.linux.dev>; Tue, 29 Dec 2026 09:30:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5E00606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 6d7e0d5a036a11f29a56ed5b684f684d-20261229
X-CTIC-Tags:
	HR_CC_COUNT, HR_CC_DOMAIN_COUNT, HR_CC_NAME, HR_CC_NO_NAME, HR_CTE_8B
	HR_CTT_MISS, HR_DATE_H, HR_DATE_WKD, HR_DATE_ZONE, HR_FROM_DIGIT_LEN
	HR_FROM_NAME, HR_SJ_DIGIT_LEN, HR_SJ_LANG, HR_SJ_LEN, HR_SJ_LETTER
	HR_SJ_NOR_SYM, HR_SJ_PHRASE, HR_SJ_PHRASE_LEN, HR_SJ_WS, HR_TO_COUNT
	HR_TO_DOMAIN_COUNT, HR_TO_NAME, IP_TRUSTED, SRC_TRUSTED, SA_TRUSTED
	SA_EXISTED, SN_TRUSTED, SN_EXISTED, SPF_NOPASS, DKIM_NOPASS
	DMARC_NOPASS, UD_TRUSTED, CIE_BAD, CIE_GOOD, CIE_GOOD_SPF
	GTI_FG_BS, GTI_C_CI, GTI_FG_IT, GTI_RG_INFO, GTI_C_BU
	AMN_GOOD, ABX_MISS_RDNS
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:08b3a6e5-ce8c-4393-a425-4dce56bd9512,IP:10,
	URL:0,TC:0,Content:-25,EDM:25,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACT
	ION:release,TS:10
X-CID-INFO: VERSION:1.3.19,REQID:08b3a6e5-ce8c-4393-a425-4dce56bd9512,IP:10,UR
	L:0,TC:0,Content:-25,EDM:25,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTIO
	N:release,TS:10
X-CID-META: VersionHash:7db8b62,CLOUDID:0859e993abf0c9c2385ccfa3c677bc50,BulkI
	D:261229173008TPKMUZF6,BulkQuantity:0,SF:17|19|66|78|102|127|136|153|850|8
	65|898,TC:nil,Content:0|15|50|99,EDM:5|-100,IP:-2,URL:99|1,File:nil,RT:nil
	,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,B
	RR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR,TF_CID_SPAM_FAS,TF_CID_SPAM_FSD,TF_CID_SPAM_ULS
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 6d7e0d5a036a11f29a56ed5b684f684d-20261229
X-User: zhangminghui01@kylinos.cn
Received: from localhost.localdomain [(114.244.3.119)] by mailgw.kylinos.cn
	(envelope-from <zhangminghui01@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 22597853; Tue, 29 Dec 2026 17:30:04 +0800
From: Minghui Zhang <zhangminghui01@kylinos.cn>
To: Matthieu Baerts <matttbe@kernel.org>,
	Mat Martineau <martineau@kernel.org>,
	Geliang Tang <geliang@kernel.org>
Cc: Minghui Zhang <zhangminghui01@kylinos.cn>,
	mptcp@lists.linux.dev,
	Sashiko <sashiko-bot@kernel.org>
Subject: [PATCH mptcp-next v2] mptcp: reset sendmsg info when switching subflows
Date: Tue, 29 Dec 2026 17:29:51 +0800
Message-Id: <20261229092951.778075-1-zhangminghui01@kylinos.cn>
X-Mailer: git-send-email 2.25.1
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

BPF schedulers (currently only in the MPTCP tree) can mark several
subflows for one send; the in-kernel scheduler only picks one
sendable subflow at a time. If the previous subflow takes all the
data, or the next subflow cannot send, mss_now is not updated for the
next subflow. mptcp_push_release() may then call tcp_push() with the
previous MSS. The next subflow may still have queued data, so the
wrong MSS can be used.

Reset mss_now after releasing the previous subflow and before locking
the next one. mptcp_push_release() skips tcp_push() when mss_now is 0.
size_goal needs no reset: it is not used when mss_now is 0, and
tcp_send_mss() sets both.

Found by Sashiko AI review. Not triggered at runtime; no reproducer.
Compile-tested only with arm64 defconfig (CONFIG_MPTCP=y, GCC 10, W=1).

Reported-by: Sashiko <sashiko-bot@kernel.org>
Link: https://lore.kernel.org/all/sashiko-outbox-213616@kernel.org/
Signed-off-by: Minghui Zhang <zhangminghui01@kylinos.cn>
---
v2:
 - target mptcp-next; based on MPTCP export; drop Fixes and Cc: stable
 - reset only mss_now; size_goal need not be reset
 - explain the BPF scheduler case
 - v1 passed MPTCP CI build, static and KVM checks; Perf was unstable
 net/mptcp/protocol.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index abaacbfbf07c..cad9b043b270 100644
--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -1886,6 +1886,8 @@ void __mptcp_push_pending(struct sock *sk, unsigned int flags)
 					if (prev_ssk)
 						mptcp_push_release(prev_ssk, &info);
 
+					info.mss_now = 0;
+
 					/* Need to lock the new subflow only if different
 					 * from the previous one, otherwise we are still
 					 * helding the relevant lock
-- 
2.25.1

