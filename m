Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796203565;
	b=UWecAuZ0/X5p4PyA4h34vx4Ae/jzcxAgqSrLO+7YPML+hAkhZ3wcKKowhaAniNvaWi3f
	 HVIokhWAZZJ++iVGqX6zXngjG2+ZZMFlFR9sLU3vnlecCp3rNXsWQJGrmE6n3RhmiqDzN
	 zcBhyoHEMnlZka5Jpuya6kuUUJIO79W6nj7tbu9dpMZ0d0+MBTiESCYsJWssP0JlnC33b
	 HJ2RejY5JzBH+w4SMADv2Axs/aMImcCXvi108JAB9d3NdZjLZsFn1VHaAoO2RdLNFCWAX
	 DdQ/Wgc5eTRTk5yPJ0eo9CiDW3bIut/7/+n5OAl75XePIRMWU20yVhZ1Gc3rOrlHnTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796203565;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=HXc8McMaH2yIExvoqtj/3lUCMjrwubEYKnlYCbHrYFs=;
	b=ur12JoAfc4Ib9oa70xy/B6hoCLSY9b/0+tbh6J2qUKUXPckXxsHHc8RTnTekRoOuNAnR
	 AM9GITgGlWtFdijuXSMrAQf+LJV9UT3aFyh0W43fojysKv4TeFsBlGNZQrATNENiGJioe
	 xk7I81UoziSAeYiWQ+vFMe4QFj27E42n+I4dyXmRBzR86oL6rktN6qYgW1bX/18fupZIp
	 68T13u66pPRY8Ibz6alji0tfb/RiAC48bmIvSrXzItJpcoItht6NjNse3spEr9k+IG28D
	 r39P2KYG4BzN7R7PDp3H1rnEvJMheifeQbXRNhwusJYb+JLGTuPM1IytwrZdrMsDHrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XiAB1Jly;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28555606A32C
	for <mptcp@lists.linux.dev>; Wed,  2 Dec 2026 09:26:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XiAB1Jly
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CE4DA1F0089F
	for <mptcp@lists.linux.dev>; Wed,  2 Dec 2026 09:26:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796203564;
	bh=HXc8McMaH2yIExvoqtj/3lUCMjrwubEYKnlYCbHrYFs=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=XiAB1JlyATvGcrxMXFHcwTXlf+kAl2fSJhBfqA8r4vLYBlYyGOnb1e5YHVnMy9Uoe
	 vERrSJL6NkQuRnL9sxGYBSyyrMHIiTIQSVfPl6+S5y3w3NKiQXx2l9JsI/mBjAsjh9
	 GL2dxskz6EjIkZ1Mm7Ys6DndpMXdpEZrKhBiElfIuiV78C9ZBoLxPjj8Z8ZBwqvV3H
	 yMtnvp0kXy9B75391km2BQo8yxioXecgs+mfTQQBkzzGhguCbOE/2jz2QBtmQhaoA6
	 hm/tmUerTjJ4j7EdtgJzgIoVmi1IGv7RB8vJ3MNNUVr9eKZpb6UD5PY8t1iFlPh9A9
	 O11JD9xRejP/w==
From: Geliang Tang <geliang@kernel.org>
To: mptcp@lists.linux.dev
Subject: [PATCH mptcp-next v30 4/9] mptcp: fix TFO SIOCINQ overflow in mptcp_inq_hint
Date: Wed,  2 Dec 2026 17:25:40 +0800
Message-ID: <cf64772fec8311fe93fa7e67973cc4e2da2f7d49.1796202728.git.tanggeliang@kylinos.cn>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1796202728.git.tanggeliang@kylinos.cn>
References: <cover.1796202728.git.tanggeliang@kylinos.cn>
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

On passive TFO the head skb's map_seq is -skb->len, so mptcp_inq_hint()
computing "ack_seq - map_seq" yields iasn + len, usually >= INT_MAX, and
SIOCINQ/FIONREAD/TCP_CM_INQ report INT_MAX. This also breaks receive
buffer autotuning via mptcp_rcv_space_adjust().

Use mptcp_data_avail() (bytes_received - bytes_consumed) instead. Add the
FIN byte (+1) when SOCK_DONE is set, or when not in fallback and
mptcp_data_fin() reports ack_seq caught up; the fallback path is excluded
since subflow_sched_work_if_closed() sets rcv_data_fin on any subflow
close (including RST), which would count a spurious FIN byte.

Fixes: f03afb3aeb9d ("mptcp: drop __mptcp_fastopen_gen_msk_ackseq()")
Co-developed-by: Paolo Abeni <pabeni@redhat.com>
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
Signed-off-by: Geliang Tang <tanggeliang@kylinos.cn>
---
 net/mptcp/protocol.c | 20 +++++++-------------
 1 file changed, 7 insertions(+), 13 deletions(-)

diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index c7c65ba86b3f..c400c6edd034 100644
--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -2487,22 +2487,16 @@ static bool mptcp_move_skbs(struct sock *sk)
 static unsigned int mptcp_inq_hint(const struct sock *sk)
 {
 	const struct mptcp_sock *msk = mptcp_sk(sk);
-	const struct sk_buff *skb;
+	u64 hint_val = mptcp_data_avail(msk);
 
-	skb = skb_peek(&sk->sk_receive_queue);
-	if (skb) {
-		u64 hint_val = READ_ONCE(msk->ack_seq) - MPTCP_SKB_CB(skb)->map_seq;
+	if (hint_val >= INT_MAX)
+		return INT_MAX;
 
-		if (hint_val >= INT_MAX)
-			return INT_MAX;
+	if (sock_flag(sk, SOCK_DONE) ||
+	    (!__mptcp_check_fallback(msk) && mptcp_data_fin(sk, NULL)))
+		hint_val += 1;
 
-		return (unsigned int)hint_val;
-	}
-
-	if (sock_flag(sk, SOCK_DONE))
-		return 1;
-
-	return 0;
+	return (unsigned int)hint_val;
 }
 
 static int mptcp_recvmsg(struct sock *sk, struct msghdr *msg, size_t len,
-- 
2.55.0

