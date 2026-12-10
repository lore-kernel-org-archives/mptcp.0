Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796872872;
	b=ho6kRXdwK/ErC3Csc78CcuAvvwzdj0cCfR/xJvHqTFPYmWQ5HSYlL9+QgvcS1pRDfwEG
	 4E5C5m1kooyyufPikLKISBtFa+DZK9fNKhk/XjWTYYGFJjtqByvrfdpdvGDy6HeTpI0Wg
	 rLc1v1boe+7WYPhIMji5UHQP11w3QBlElwmtWbFoucC9auwTUDFUvuuNchMfeqicrqfbX
	 lH17z0YLE1yw+qY9oT+MlPlguk+0bab82zWmWwOWyIMQSKVtpgZt4tpF80O2FBMf15rpL
	 y4MOGPvbjl7fv/bHHLeI9jnoplG3eINeQAGmh/J7WwkmqoBxS3y1VUdC+QlakvYdpyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796872872;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=o5+LLU3ehD64JMKcB5FlIldZlJVMxjZUgBlFw+5UgBM=;
	b=D7gu/9nmQ1uT3R1GJ81qE2EfQwp05gYgujZ/XlYdcyw85ETQqTjfwC6sZynIXDLa0nD6
	 oPLDzIt8kRtN+m3xiEom8uUUKsAChJwMApZOt2yJKGqQJtZBE6FDxFndySqyu2LuEnmT2
	 YFGNGnJL07MkGeg1XJ8ct5Xf2xnkaNctsmUO0p0ptwZw710ltbidLAhateho0UMmLvoHj
	 OLfdGVTaXFKviNQzNM6LP5DSSmHZAnqukCL6b2YAncYJyhYua51Na5taSiV5BlphXC1RQ
	 AGsnpwAfOq/vm8Cfx6ukMOj5mFL/XLY43C7q4BSGels46n0v/7eo6uu0yOtcpP3T/qA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KwxbKvjw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBDD6606A31A
	for <mptcp@lists.linux.dev>; Thu, 10 Dec 2026 03:21:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KwxbKvjw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D65901F00A07
	for <mptcp@lists.linux.dev>; Thu, 10 Dec 2026 03:21:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796872872;
	bh=o5+LLU3ehD64JMKcB5FlIldZlJVMxjZUgBlFw+5UgBM=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=KwxbKvjwDMZw3JLRACbneciUlHKDHVmyPaJep0fe32Sgy1f9u/wlKiuZwiHFtRYoG
	 +OkBhKdbhy8Nhus2Fpj3j1H7gsgOL9nt+IHXIBA7MqsS4i0KlKdzYo1c/tacxXucYd
	 /AOnSCGxj/7PfJIklVz7+IWnfRTekCwW5TTrRgfa/x5kVSZHsJ3+fC9TRWrRN9yytv
	 a+288Hiwqvv7up1mGKcLs288D8n0nMB8ciHcljWVNbGas+E6/FGnQ+BoqllyB5NwxN
	 PMN8adyPlM5zuvFj43/ejdgOHpEx2NJULuqjXpmRiJLrEkHh5GyfWmeJJS/kukaPSE
	 60ZTwVIgzbqvw==
From: Geliang Tang <geliang@kernel.org>
To: mptcp@lists.linux.dev
Subject: [PATCH mptcp-next v15 01/14] mptcp: use local variable tp in sendmsg_frag
Date: Thu, 10 Dec 2026 11:20:54 +0800
Message-ID: <6b5030a19aced1f87d5ed61dd907f973dfba0bcc.1796872674.git.tanggeliang@kylinos.cn>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1796872674.git.tanggeliang@kylinos.cn>
References: <cover.1796872674.git.tanggeliang@kylinos.cn>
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

