Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796799434;
	b=P/mMn2dqh7gE0e2x2bDv5RgLf2rWU3FRQ7Dv4ES8jgfTuHhyM5khvMImRaThy4DaRrcT
	 W2tIhq7B7YXNGSSYocsoS/R9sDNtQ9mNjYxmgFb9bB74oo4s08BHgBr6Y4MpXnG4M0u+R
	 DgYSJw2MhLIBN3/kaOSNXXpHmny9t5Lza1W4X2Ha/inawI1q+D8bTy1tGg9BaJG1UireX
	 tiotJQkbQ/z6+loBHusxHfy66Rg9szoQITmX2lsBZgxHGr/gugvvjV1OEGL4v+shRCNTf
	 UmhytCC6UVAb4IH4RrEEqjHOMD1JzSKEmH1EbILkh5yiNvA8B49AuRbOkp0k32e4r+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796799434;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=o5+LLU3ehD64JMKcB5FlIldZlJVMxjZUgBlFw+5UgBM=;
	b=MKGe30uqO6agqIVUEQJbVvoMM9aq55AW4JSjFBM2x6Oc7SnDG+aA9vBa/a2qLjb6tXrw
	 eyI13vAlb4SWoB5n1QH1NeBccs2OI1jgSiteaiJo/+cvK1WbBtjhIla695HUQvVXk6x9h
	 sLQVm/yBRXAfk42X93beWM4vY3B/e+9iESrXi5eg/YUGmi4ds1aF7vKENgmYIZvqL4Q8X
	 GUt9SeES/HqrZR3nUkRwh59CyKbQLpjNq8i8rh9bX/Ysix9OkTfnnZNsSRohohMaC8ULh
	 LvhQW3y5IUgFNesLQ7GgB1fhho2weRvhL/WH+qocWu0keMO5xR3NUYS3ufLBdnqwVfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i675hfJp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9560F606A31D
	for <mptcp@lists.linux.dev>; Wed,  9 Dec 2026 06:57:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i675hfJp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3D1191F00A06
	for <mptcp@lists.linux.dev>; Wed,  9 Dec 2026 06:57:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796799434;
	bh=o5+LLU3ehD64JMKcB5FlIldZlJVMxjZUgBlFw+5UgBM=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=i675hfJpRyvpsjw5RWl4KqBOj/NgXM4rdrdOsLlFITogxy/9zACaS0nyuMS9wD0ZM
	 RRtlTNRDOYi7o1AGgx78pMe/JaOYyPsKro+ySB/Q856dOEwtL9SsMlEVLAmvWmnsSh
	 GNvPkasX5ueo3SEuUEQVh4spbhRTHozwtvv4SoEu1A6x9fbLZ+tOv+bhdRguaCV8U/
	 kDtITquPm2xKUUn72K+YuHLf9jrRyCHXhcR1xJHjR5oizk4FCSXB/falRote7yxU4r
	 5zpt2A4UePck9h6ofZXBwdSO+w/tvcqhHhXlBcl0Ejvvx3z26R3Jj+Z+YMi2i/Xvd9
	 49ghdGweXHLzA==
From: Geliang Tang <geliang@kernel.org>
To: mptcp@lists.linux.dev
Subject: [PATCH mptcp-next v13 01/10] mptcp: use local variable tp in sendmsg_frag
Date: Wed,  9 Dec 2026 14:56:59 +0800
Message-ID: <01234bb0982ed46323651e80baceb7e61d710890.1796798997.git.tanggeliang@kylinos.cn>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1796798997.git.tanggeliang@kylinos.cn>
References: <cover.1796798997.git.tanggeliang@kylinos.cn>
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

In mptcp_sendmsg_frag(), tcp_sk(ssk) is called multiple times.
Introduce a local variable 'tp' to hold the tcp_sock pointer and
use it throughout the function. This improves code readability,
with no functional change.

Suggested-by: Paolo Abeni <pabeni@redhat.com>
Signed-off-by: Geliang Tang <tanggeliang@kylinos.cn>
---
 net/mptcp/protocol.c | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index 14fca55d4619..6238acd1e640 100644
--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -1458,6 +1458,7 @@ static int mptcp_sendmsg_frag(struct sock *sk, struct sock *ssk,
 	u64 data_seq = dfrag->data_seq + info->sent;
 	int offset = dfrag->offset + info->sent;
 	struct mptcp_sock *msk = mptcp_sk(sk);
+	struct tcp_sock *tp = tcp_sk(ssk);
 	bool zero_window_probe = false;
 	struct mptcp_ext *mpext = NULL;
 	bool can_coalesce = false;
@@ -1507,14 +1508,14 @@ static int mptcp_sendmsg_frag(struct sock *sk, struct sock *ssk,
 		mpext = mptcp_get_ext(skb);
 		if (!mptcp_skb_can_collapse_to(data_seq, skb, mpext)) {
 			TCP_SKB_CB(skb)->eor = 1;
-			tcp_mark_push(tcp_sk(ssk), skb);
+			tcp_mark_push(tp, skb);
 			goto alloc_skb;
 		}
 
 		i = skb_shinfo(skb)->nr_frags;
 		can_coalesce = skb_can_coalesce(skb, i, dfrag->page, offset);
 		if (!can_coalesce && i >= READ_ONCE(net_hotdata.sysctl_max_skb_frags)) {
-			tcp_mark_push(tcp_sk(ssk), skb);
+			tcp_mark_push(tp, skb);
 			goto alloc_skb;
 		}
 
@@ -1561,7 +1562,7 @@ static int mptcp_sendmsg_frag(struct sock *sk, struct sock *ssk,
 	 */
 	if (unlikely(before64(data_seq, msk->snd_nxt) &&
 		     !test_bit(MPTCP_JOINED, &msk->flags) &&
-		     after(tcp_sk(ssk)->snd_una, subflow->opt_ack_seq))) {
+		     after(tp->snd_una, subflow->opt_ack_seq))) {
 		tcp_remove_empty_skb(ssk);
 		MPTCP_INC_STATS(sock_net(ssk), MPTCP_MIB_FALLBACKFAILED);
 		subflow->reset_transient = 0;
@@ -1592,13 +1593,13 @@ static int mptcp_sendmsg_frag(struct sock *sk, struct sock *ssk,
 	skb->truesize += copy;
 	sk_wmem_queued_add(ssk, copy);
 	sk_mem_charge(ssk, copy);
-	WRITE_ONCE(tcp_sk(ssk)->write_seq, tcp_sk(ssk)->write_seq + copy);
+	WRITE_ONCE(tp->write_seq, tp->write_seq + copy);
 	TCP_SKB_CB(skb)->end_seq += copy;
 	tcp_skb_pcount_set(skb, 0);
 
 	/* old data mapped again: no fallback until acked with MPTCP opts */
 	if (unlikely(before64(data_seq, msk->snd_nxt))) {
-		mptcp_subflow_ctx(ssk)->old_data_end = tcp_sk(ssk)->write_seq;
+		mptcp_subflow_ctx(ssk)->old_data_end = tp->write_seq;
 		mptcp_subflow_ctx(ssk)->old_data_pending = 1;
 	}
 
-- 
2.55.0

