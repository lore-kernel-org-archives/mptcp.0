Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796019965;
	b=Zv91FoyZhPFyPi1S0y4qC86633NQ0XfBwozBsVOOMpSEJ/69vxFpATULK1hZi3iSGS2j
	 rjmcfxFGucb337wrdaGTZ1qpfqRxisG4M3cSPBU/xcr+k7qMe5qe9I8PegRxUTKqDZvWP
	 rmew/O5pv2IEiHYi4vOZIQCnTNPbtgkSulhvxzMDzxyA949awCxW4NMpb3CaY63OuWruz
	 FoedyXXTGHEGQHMTGYv11CA5iO4pH3a0+AFGi0ycq212Z6te/Ygbm1IX0YbHfmZHquY/A
	 gnMxbpiL+DJ8d7n8xEFibz5yUo4nehx+rkcXJ5PON2eGyNrTyEhQNPJNH7p00lrzadg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796019965;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Ap7707klPv+vmEZBh5fby+dORv5RC8n+vuOuJjZygDA=;
	b=X/CR3Y6Y+ZzLIjL0O5IfG/7jZSVZMm7C8iTYAxj48m8GJzrYDHlSBgpgO/l5PdKFerBL
	 7m9BhjE9Qk1WsYyV9BDDV7+iXveiK3qtYXmENWC3r6wHFEZUezw9xdgNldHYFEA0Z7Blk
	 D+/9WD3IuRUX086CcgCIrDivDsI2gFMk2TuPQxZNEuKtUhHhtISZgNFWbb4+5+6NEoyEH
	 Wcim9CoW/HzpuV9Ye5Z2xOePwAhdWKSV9HQaVUUw2uTpvtcWuWD9JNVsl65PCXzP7m9sE
	 +3OYcXEf6TiU68u+Z3EXMFsFzAldfNnt6m66KQEAHJ3vMbPMIRDrmOGdEHWJsnvi+vQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FpYchY+k;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCD05606A31C
	for <mptcp@lists.linux.dev>; Mon, 30 Nov 2026 06:26:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FpYchY+k
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9651A1F000C1;
	Mon, 30 Nov 2026 06:26:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796019965;
	bh=Ap7707klPv+vmEZBh5fby+dORv5RC8n+vuOuJjZygDA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FpYchY+koNBuUXc9qqN8btQE7zzJa0d5OHwBKIbkzuuyLhL5vYO2IKTWKsGeHGiXO
	 ghk6mK0EfM1Mo8dvew4RjOSFyYQfq1lLKCvVJoL8AQRA70ZKqeuxH+xOcJKr4/t1OB
	 I5khGs/BDDbO7E9RdheXf5XjoVFWwHzbHqAwEdvghSN+g0zbyZEzApkFGI6MrM0bXE
	 thM4llz6oaY5PC0cK8yL/iTUdTZ1indWQf7KBenCKUEcHoXNw4Qc3pyL132N7C/u74
	 iOwrAVkd+I7ZRk6ApwV/FXQ+LgeyiPFz+dF74PvkDHiT/plOs3QV7FoSJwWRSU2B53
	 iyuZIugBWWyYQ==
From: Geliang Tang <geliang@kernel.org>
To: mptcp@lists.linux.dev
Cc: Geliang Tang <tanggeliang@kylinos.cn>
Subject: [PATCH mptcp-next v12 2/7] mptcp: remove redundant orig_offset in carve_data_frag
Date: Mon, 30 Nov 2026 14:25:49 +0800
Message-ID: <4abc2fd5208171daf9b21dfacac7ce8b8e56eca5.1796019473.git.tanggeliang@kylinos.cn>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1796019473.git.tanggeliang@kylinos.cn>
References: <cover.1796019473.git.tanggeliang@kylinos.cn>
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

From: Geliang Tang <tanggeliang@kylinos.cn>

mptcp_carve_data_frag() already receives struct page_frag via its 'pfrag'
parameter, making the separate 'orig_offset' parameter redundant since it
merely duplicates pfrag->offset.

Simplify the function signature by removing this unnecessary parameter
and directly accessing the offset from struct pfrag internally.

Signed-off-by: Geliang Tang <tanggeliang@kylinos.cn>
---
 net/mptcp/protocol.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index 58cb11b25253..ab86f8ee1f03 100644
--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -1310,9 +1310,9 @@ static bool mptcp_page_frag_refill(struct sock *sk, struct page_frag *pfrag)
 }
 
 static struct mptcp_data_frag *
-mptcp_carve_data_frag(const struct mptcp_sock *msk, struct page_frag *pfrag,
-		      int orig_offset)
+mptcp_carve_data_frag(const struct mptcp_sock *msk, struct page_frag *pfrag)
 {
+	int orig_offset = pfrag->offset;
 	int offset = ALIGN(orig_offset, sizeof(long));
 	struct mptcp_data_frag *dfrag;
 
@@ -2176,7 +2176,7 @@ static int mptcp_sendmsg(struct sock *sk, struct msghdr *msg, size_t len)
 			if (!mptcp_page_frag_refill(sk, pfrag))
 				goto wait_for_memory;
 
-			dfrag = mptcp_carve_data_frag(msk, pfrag, pfrag->offset);
+			dfrag = mptcp_carve_data_frag(msk, pfrag);
 			frag_truesize = dfrag->overhead;
 		}
 
-- 
2.55.0

