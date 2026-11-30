Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796019963;
	b=mFhEjwlsgfqtil4gYn02chcaBaxOSR0rdy/nXtzlDEVt4YI0VPoqMazT4oyvbNFbADBG
	 29dT08otJ9ixarpJE9Z1auY/X1Z9UOSjccGXpePUBf8D5PmKjjnvUI2GuVPGt0NAoSYZJ
	 5P3aaM9zvaQKquLvEewK2H7xxgu3dmZGnXwzAt6r6xkZhu3bnLouF140B6+GT0YXzmLFj
	 0g/PF4FQbzsEtpySjVZtRJPKxWNYgiXDZSjHVfUcfj6oLzvFBnezpeeka/q+LkDVEBThw
	 rrA1J/vn6Bo/2zLC2+cMDYtU6Pny+RQrUgeCRE9IGFyPharNGurl9Gx4atawYvnwTog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796019963;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=rwmDO50JdSSZa4KToTppcqe0GiUcZ1ElviKzrjZvwrI=;
	b=tDpFvLZaGOXpHW/ygvG4NG39X4wI+nrvTQJjknR3mKci2SifYLuG6YF4OAoL7VGS9SAs
	 nyEvbM8nQiQjhfL85tgBNOYlEWqg1IT0CMFjmNsZEjGDONJE4T8Uur5wYtlYMOrlcoNED
	 UlR3yhvT83pzvcWG/ZHOVriHQD/69wYmtsa1xwaKooTlw86lqeBHd0g5MGunb1nL4ptv2
	 penLPDQIHLONMdbvkFPnDsOo1xOpkRCzR1dOz6820J4yPZkaSTkEE18tRB2nTEgUNat7s
	 Dx5h88vYK5lNrbXmrP5WcMX0GxYKwA98mVN+5mAjmRHD1hR7BYqrFlBVpQu9incMLcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="lO/J99Qh";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 558A9606A31C
	for <mptcp@lists.linux.dev>; Mon, 30 Nov 2026 06:26:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lO/J99Qh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3EA951F00898;
	Mon, 30 Nov 2026 06:26:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796019962;
	bh=rwmDO50JdSSZa4KToTppcqe0GiUcZ1ElviKzrjZvwrI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lO/J99Qhg6xnbyB0EOU/8NJnC99VS+twfq9GMsvN7lBb139nJToohljo5yMt8XPcN
	 NsIlcsi57KjO6ritsV5brBMYyOdktJjg1WTvxhTc/Yfj0MdErGLSKjTRcWc0RH0OuD
	 QKLTZus/sn6JjAJhHJtUrqcEy7ktrpsP5mx9eWQ5Dxzr3Vjvp0PNSuCwP99tFgImXx
	 6jXs8YxQTRQoNKmrQipy6mPZ/JiqxJLdb0IoOS5QVUceRv7nnir5igTIKLmyiXfdiN
	 q7PQzDyjyWZ2sJuGG5o9tXWsh/6eGdNXdo0soCwiUPHmnmgX0ywbq0EaQj9kbiEKCC
	 AnzFza3ZEcHHg==
From: Geliang Tang <geliang@kernel.org>
To: mptcp@lists.linux.dev
Cc: Geliang Tang <tanggeliang@kylinos.cn>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH mptcp-next v12 1/7] mptcp: use local variable tp in sendmsg_frag
Date: Mon, 30 Nov 2026 14:25:48 +0800
Message-ID: <5ea9abd443e8c9a73c094ce92610200f438a7a58.1796019473.git.tanggeliang@kylinos.cn>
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

In mptcp_sendmsg_frag(), tcp_sk(ssk) is called multiple times.
Introduce a local variable 'tp' to hold the tcp_sock pointer and
use it throughout the function. This improves code readability,
with no functional change.

Suggested-by: Paolo Abeni <pabeni@redhat.com>
Signed-off-by: Geliang Tang <tanggeliang@kylinos.cn>
---
 net/mptcp/protocol.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index b9c6e5a615c8..58cb11b25253 100644
--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -1456,6 +1456,7 @@ static int mptcp_sendmsg_frag(struct sock *sk, struct sock *ssk,
 	u64 data_seq = dfrag->data_seq + info->sent;
 	int offset = dfrag->offset + info->sent;
 	struct mptcp_sock *msk = mptcp_sk(sk);
+	struct tcp_sock *tp = tcp_sk(ssk);
 	bool zero_window_probe = false;
 	struct mptcp_ext *mpext = NULL;
 	bool can_coalesce = false;
@@ -1505,14 +1506,14 @@ static int mptcp_sendmsg_frag(struct sock *sk, struct sock *ssk,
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
 
@@ -1590,7 +1591,7 @@ static int mptcp_sendmsg_frag(struct sock *sk, struct sock *ssk,
 	skb->truesize += copy;
 	sk_wmem_queued_add(ssk, copy);
 	sk_mem_charge(ssk, copy);
-	WRITE_ONCE(tcp_sk(ssk)->write_seq, tcp_sk(ssk)->write_seq + copy);
+	WRITE_ONCE(tp->write_seq, tp->write_seq + copy);
 	TCP_SKB_CB(skb)->end_seq += copy;
 	tcp_skb_pcount_set(skb, 0);
 
-- 
2.55.0

