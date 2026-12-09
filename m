Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796808874;
	b=dDIUzDuMHjCGWZTbs2z5VBVUOanArjGgII9iXjs5fFN0Uyz0ZPpldpFnut6gpLuK4mpV
	 qF0ZioDEG5tG+ngj0MHBT8S6hcCZjCEOoiyeXD1F2+rYqMycB1quUS8kPRzFJqC7SPTLj
	 sun7RPn3DnOPEzwm7OV2YAEjRsPeBqrkYrsVCMfoNbfE9GGGJScF1b6l8MCPeWtrlSevJ
	 rXYntskRQ10BdSrV+F3VjGJ5pokTOD1LG6EleUXPstEZvRwwsyLQGNMUCr+aOcyie3ew5
	 D44PPlvgPh97jQgiEe6k+0At93+SDm3EsXOE1vgYuFBmCv7H1FT96m2r6E1FHPpj+DA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796808874;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=30rZ1UaXuvbyFzcw7weKixxzaqRpoTEI5kUgXLphlO0=;
	b=SLeKUBLzLvOXOGJSIzqlcXBEZyvAUID2dY2210X8zq8qpRIxXtgMqO8Vrf2+CYJsp7w+
	 zA/oebjqvqqSJ2+G9GaXH7KZQVWi4mM6PeYZZq7ca5aTEXNxvN2IqSkXQrrsyYIwh9FHw
	 x/khfY6rbIu52rlWk+6lLvCUm0C5OIdQ2beO1KU8zfbBBa2iAw01MEkNStY/ljDZ3Xb/2
	 6Lw+ggx4IGTVPfIfaqNpjO3/czLnfnNjlE67YKW7ZWMIPFoOonuDO2rFSp7ps5UAOa8WX
	 3CcyK3JgA4V9IyAlHH997+/qr6xDMOoe1NND3a0fTKzwCdY4yG0DRMlQsv7Mvw2wdNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=acFEnHfJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 948E4606A33E
	for <mptcp@lists.linux.dev>; Wed,  9 Dec 2026 09:34:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=acFEnHfJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 373C71F00A10
	for <mptcp@lists.linux.dev>; Wed,  9 Dec 2026 09:34:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796808874;
	bh=30rZ1UaXuvbyFzcw7weKixxzaqRpoTEI5kUgXLphlO0=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=acFEnHfJt0x+FXaQe0UUyltzyvXIDWoJ/p6XILDxDi1MyE6O9p29gvVyqI22n4MdE
	 SU80T/rlAoN+nDiah3/dl/hl3ymfjQxhMQlWZhN/u81efTX0L6hVtF/RQuzapDtwRQ
	 +2u197kMsfS8O9yfbbTnxR8kJWjiL0U1foTPOMB5uhfncsDVlaQC8CVFhBT0qVTiPZ
	 BqXW+vDvDnHIKWpuwNLkvPdy6PleytAQZcSgMqZfH2jw+GafdR2nbl/cpVvZL0ayUW
	 /3xZEPqNjn6OdJD8Ifc0a1xZYwjF8JwV6sQWgdfnMBe+1kMrQl1gCqnspukph/LrsZ
	 D/DXiNxv78HeA==
From: Geliang Tang <geliang@kernel.org>
To: mptcp@lists.linux.dev
Subject: [PATCH mptcp-next v14 02/11] mptcp: use local variable subflow in sendmsg_frag
Date: Wed,  9 Dec 2026 17:34:18 +0800
Message-ID: <e28e34289fa467f2d7bd3468e96611683b7db2e1.1796808587.git.tanggeliang@kylinos.cn>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1796808587.git.tanggeliang@kylinos.cn>
References: <cover.1796808587.git.tanggeliang@kylinos.cn>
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

The local variable 'subflow' is already defined in mptcp_sendmsg_frag(),
but some places still use mptcp_subflow_ctx(ssk) to get the subflow
context. Use 'subflow' instead to avoid the repeated calls.

No functional change intended.

Signed-off-by: Geliang Tang <tanggeliang@kylinos.cn>
---
 net/mptcp/protocol.c | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index 6238acd1e640..8e710d09e3b3 100644
--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -1487,8 +1487,8 @@ static int mptcp_sendmsg_frag(struct sock *sk, struct sock *ssk,
 	/* Once the infinite mapping is sent, the MSS no longer includes its DSS
 	 * option: send it in a single segment.
 	 */
-	if (unlikely(mptcp_subflow_ctx(ssk)->send_infinite_map &&
-		     !mptcp_subflow_ctx(ssk)->old_data_pending))
+	if (unlikely(subflow->send_infinite_map &&
+		     !subflow->old_data_pending))
 		copy = info->mss_now;
 
 	/* after a fallback, the subflow got all data below snd_nxt already */
@@ -1599,8 +1599,8 @@ static int mptcp_sendmsg_frag(struct sock *sk, struct sock *ssk,
 
 	/* old data mapped again: no fallback until acked with MPTCP opts */
 	if (unlikely(before64(data_seq, msk->snd_nxt))) {
-		mptcp_subflow_ctx(ssk)->old_data_end = tp->write_seq;
-		mptcp_subflow_ctx(ssk)->old_data_pending = 1;
+		subflow->old_data_end = tp->write_seq;
+		subflow->old_data_pending = 1;
 	}
 
 	/* on skb reuse we just need to update the DSS len */
@@ -1612,7 +1612,7 @@ static int mptcp_sendmsg_frag(struct sock *sk, struct sock *ssk,
 
 	memset(mpext, 0, sizeof(*mpext));
 	mpext->data_seq = data_seq;
-	mpext->subflow_seq = mptcp_subflow_ctx(ssk)->rel_write_seq;
+	mpext->subflow_seq = subflow->rel_write_seq;
 	mpext->data_len = copy;
 	mpext->use_map = 1;
 	mpext->dsn64 = 1;
@@ -1623,7 +1623,7 @@ static int mptcp_sendmsg_frag(struct sock *sk, struct sock *ssk,
 
 	if (zero_window_probe) {
 		MPTCP_INC_STATS(sock_net(ssk), MPTCP_MIB_WINPROBE);
-		mptcp_subflow_ctx(ssk)->rel_write_seq += copy;
+		subflow->rel_write_seq += copy;
 		mpext->frozen = 1;
 		if (READ_ONCE(msk->csum_enabled))
 			mptcp_update_data_checksum(skb, copy);
@@ -1635,11 +1635,11 @@ static int mptcp_sendmsg_frag(struct sock *sk, struct sock *ssk,
 		mptcp_update_data_checksum(skb, copy);
 
 	/* the infinite map implies a fallback: wait for old data acks */
-	if (mptcp_subflow_ctx(ssk)->send_infinite_map &&
-	    !mptcp_subflow_ctx(ssk)->old_data_pending)
+	if (subflow->send_infinite_map &&
+	    !subflow->old_data_pending)
 		mptcp_update_infinite_map(msk, ssk, mpext);
 	trace_mptcp_sendmsg_frag(mpext);
-	mptcp_subflow_ctx(ssk)->rel_write_seq += copy;
+	subflow->rel_write_seq += copy;
 
 	/* if this is the last chunk of a dfrag with MSG_EOR set,
 	 * mark the skb to prevent coalescing with subsequent data.
-- 
2.55.0

