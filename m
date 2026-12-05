Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796455535;
	b=BWu853xb9teRYI72tUxWSiWySnr/msty8d43KdCxuoIv7CD3oFwRIX+QSb8nPfDB88Ol
	 /WqbSAsF2rTHGQo1PGEd6mCmHUeHcZfJfG/LtCE34nPlea8oRUKm2rBoITSxgU4aEta8O
	 RevO2wn0ICuDxLfn5/jocdjM/B7RZqyrMpftbElHtlNfMiMUlqFoYmW1BLCMfCQ4xJCgP
	 7zt3A/bkC8NV1ouUzvZXt1WGbqoNqLLviGVPlPF5sDQyR2nhv2gZoDdHuBWr9qrlmms54
	 17wem3l0SzKqLdpvZqgzA+O4VHp1mtIXOGwNsBqwHdMbbjPg8FNI6iEYnLX+RjB9rBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796455535;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ZwgfuFFpFDtLTbC/ZiQFQCz8NcCQ3hej6lvrY+ug1Gk=;
	b=NFH1wtjZroZ8Q4e0bsO1XBzcZNAVsTrcI74ss7vBY7fHzMsMI9k5tyznDPPTQY4yhabV
	 TZx8dX54CZCORjK5kkrnHfkCs/QGmAg4J8FEWERM9Rsc0CWCwOlHlokEUqhEkylt+eWKJ
	 CDu9BL4+OZ1NFX+aWTokgscJw2qLKHX3D3fn95s0n8Us4G4T2qwOLwlar4bMtSj/uQEUA
	 Iuyf5qBqY7zic6BNNIcEdZjRqJr3Y2pK/rue3u5DNhED/i+4UHdKaiuXnxTmhMKRUoW4u
	 Y07pi6L96ZZ+qvCdwyd/Gx3t8dfzh/FvKwEQj9jTSCw48IyUdudR3eaB77oONVVuosQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HSJerTnH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DD3C606A322
	for <mptcp@lists.linux.dev>; Sat,  5 Dec 2026 07:25:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HSJerTnH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CDD2D1F00A11
	for <mptcp@lists.linux.dev>; Sat,  5 Dec 2026 07:25:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796455534;
	bh=ZwgfuFFpFDtLTbC/ZiQFQCz8NcCQ3hej6lvrY+ug1Gk=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=HSJerTnHBXvRr4TEEzZzywZLKjbxCewzvnc94itGALk2YrxOLO4mgE8363Oy+eNax
	 zS4BYt2UBzQ4Pus2cyVfSPYR7Lu1KUVh+cjZujquniOuSrh2e87BuI7K/qpMQ/vRk3
	 /Kywdlf5/fTYCfAigEb/xedlzngKVgrW7LwtNcT4lHO6EdOIfe1Gp0jg0w1i2yvplX
	 /LGBBQSMY3OZnq8RKvOhvR5knUWmVlvoGbmC8cQ1of8CuAySiCRzrOIZeZ3zHtF1U0
	 QvuKvWpvgFO9ewqL/yp9//nVOIF439seoFwnQa98+RoPRKFZqJyJw/8uvuI9S6QC0/
	 7m5V40+Dvys3A==
From: Geliang Tang <geliang@kernel.org>
To: mptcp@lists.linux.dev
Subject: [PATCH mptcp-next v12 1/4] mptcp: track app-limited state in mptcp_sendmsg
Date: Sat,  5 Dec 2026 15:25:25 +0800
Message-ID: <605d991d94090eda7a72b085b85cacfd76ec7c26.1796455402.git.tanggeliang@kylinos.cn>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1796455402.git.tanggeliang@kylinos.cn>
References: <cover.1796455402.git.tanggeliang@kylinos.cn>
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

MPTCP sends bypass tcp_sendmsg(), so subflows never get the
application-limited marking that rate estimators like BBR rely on.

Add mptcp_rate_check_app_limited() to check the MPTCP-level conditions
(write_seq == snd_nxt, no pending dfrags, no pending retransmission or
recovery) at sendmsg entry. The decision is carried by a stack-local
one-shot bool through struct mptcp_sendmsg_info, and each subflow's
new check_app_limited flag records whether its transmit queue is
drained. mptcp_sendmsg_frag() consumes both on the locked subflow,
calls tcp_rate_check_app_limited() and clears the per-subflow flag.

The local bool is reset before waiting for memory, and every
asynchronous push and retransmission path passes app_limited=false,
so only a synchronous push in the same sendmsg can act on the decision.
The per-subflow flags are fully refreshed by each successful
mptcp_rate_check_app_limited() run, so any flag left behind by an
unconsumed sendmsg is inert.

Signed-off-by: Geliang Tang <tanggeliang@kylinos.cn>
---
 net/mptcp/pm.c       |  2 +-
 net/mptcp/protocol.c | 60 ++++++++++++++++++++++++++++++++++++++------
 net/mptcp/protocol.h |  4 ++-
 3 files changed, 56 insertions(+), 10 deletions(-)

diff --git a/net/mptcp/pm.c b/net/mptcp/pm.c
index ba4de4a7fd2b..c06773440770 100644
--- a/net/mptcp/pm.c
+++ b/net/mptcp/pm.c
@@ -1113,7 +1113,7 @@ mptcp_pm_subflow_chk_stale(const struct mptcp_sock *msk, struct sock *ssk)
 			 * we can possibly use backup subflows now, and subflow selection
 			 * is cheap under the msk socket lock
 			 */
-			__mptcp_push_pending(sk, 0);
+			__mptcp_push_pending(sk, 0, false);
 			return;
 		}
 	}
diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index b9c6e5a615c8..1c6dc621191f 100644
--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -1335,6 +1335,7 @@ struct mptcp_sendmsg_info {
 	u16 sent;
 	unsigned int flags;
 	bool data_lock_held;
+	bool app_limited;
 };
 
 static size_t mptcp_check_allowed_size(const struct mptcp_sock *msk,
@@ -1578,6 +1579,12 @@ static int mptcp_sendmsg_frag(struct sock *sk, struct sock *ssk,
 	}
 	copy = avail;
 
+	if (info->app_limited && subflow->check_app_limited &&
+	    !zero_window_probe) {
+		tcp_rate_check_app_limited(ssk);
+		subflow->check_app_limited = false;
+	}
+
 	if (can_coalesce) {
 		skb_frag_size_add(&skb_shinfo(skb)->frags[i - 1], copy);
 	} else {
@@ -1852,12 +1859,14 @@ static int __subflow_push_pending(struct sock *sk, struct sock *ssk,
 	return err;
 }
 
-void __mptcp_push_pending(struct sock *sk, unsigned int flags)
+void __mptcp_push_pending(struct sock *sk, unsigned int flags,
+			  bool app_limited)
 {
 	struct sock *prev_ssk = NULL, *ssk = NULL;
 	struct mptcp_sock *msk = mptcp_sk(sk);
 	struct mptcp_sendmsg_info info = {
-				.flags = flags,
+		.flags = flags,
+		.app_limited = app_limited,
 	};
 	bool copied = false;
 	int push_count = 1;
@@ -2112,9 +2121,39 @@ static void mptcp_rps_record_subflows(const struct mptcp_sock *msk)
 	}
 }
 
+static bool mptcp_rate_check_app_limited(struct sock *sk)
+{
+	struct mptcp_sock *msk = mptcp_sk(sk);
+	struct mptcp_subflow_context *subflow;
+	bool app_limited;
+
+	if (msk->write_seq != msk->snd_nxt || mptcp_send_head(sk) ||
+	    test_bit(MPTCP_WORK_RTX, &msk->flags))
+		return false;
+
+	mptcp_data_lock(sk);
+	app_limited = !test_bit(MPTCP_RETRANSMIT, &msk->cb_flags) &&
+		      !(msk->recovery &&
+			before64(msk->snd_una, msk->recovery_snd_nxt)) &&
+		      (__mptcp_check_fallback(msk) ||
+		       after64(mptcp_wnd_end(msk), msk->snd_nxt));
+	mptcp_data_unlock(sk);
+	if (!app_limited)
+		return false;
+
+	mptcp_for_each_subflow(msk, subflow) {
+		struct sock *ssk = mptcp_subflow_tcp_sock(subflow);
+
+		subflow->check_app_limited = sk_wmem_alloc_get(ssk) <
+					     SKB_TRUESIZE(1);
+	}
+	return true;
+}
+
 static int mptcp_sendmsg(struct sock *sk, struct msghdr *msg, size_t len)
 {
 	struct mptcp_sock *msk = mptcp_sk(sk);
+	bool app_limited = false;
 	struct page_frag *pfrag;
 	size_t copied = 0;
 	int ret = 0;
@@ -2152,6 +2191,10 @@ static int mptcp_sendmsg(struct sock *sk, struct msghdr *msg, size_t len)
 	if (unlikely(READ_ONCE(sk->sk_err) || (sk->sk_shutdown & SEND_SHUTDOWN)))
 		goto do_error;
 
+	/* is sending application-limited? */
+	if (msg_data_left(msg))
+		app_limited = mptcp_rate_check_app_limited(sk);
+
 	pfrag = sk_page_frag(sk);
 
 	while (msg_data_left(msg)) {
@@ -2223,7 +2266,8 @@ static int mptcp_sendmsg(struct sock *sk, struct msghdr *msg, size_t len)
 
 wait_for_memory:
 		sk_set_nospace(sk);
-		__mptcp_push_pending(sk, msg->msg_flags);
+		__mptcp_push_pending(sk, msg->msg_flags, app_limited);
+		app_limited = false;
 		ret = sk_stream_wait_memory(sk, &timeo);
 		if (ret)
 			goto do_error;
@@ -2237,7 +2281,7 @@ static int mptcp_sendmsg(struct sock *sk, struct msghdr *msg, size_t len)
 			if (dfrag)
 				dfrag->eor = 1;
 		}
-		__mptcp_push_pending(sk, msg->msg_flags);
+		__mptcp_push_pending(sk, msg->msg_flags, app_limited);
 	}
 
 out:
@@ -2246,7 +2290,7 @@ static int mptcp_sendmsg(struct sock *sk, struct msghdr *msg, size_t len)
 
 do_error:
 	if (copied) {
-		__mptcp_push_pending(sk, msg->msg_flags);
+		__mptcp_push_pending(sk, msg->msg_flags, app_limited);
 		goto out;
 	}
 
@@ -2863,7 +2907,7 @@ static void __mptcp_close_ssk(struct sock *sk, struct sock *ssk,
 out:
 	__mptcp_sync_sndbuf(sk);
 	if (need_push)
-		__mptcp_push_pending(sk, 0);
+		__mptcp_push_pending(sk, 0, false);
 
 	/* Catch every 'all subflows closed' scenario, including peers silently
 	 * closing them, e.g. due to timeout.
@@ -3400,7 +3444,7 @@ static void mptcp_worker(struct work_struct *work)
 
 	if (mptcp_close_tout_expired(sk) && mptcp_orphan_keep(sk)) {
 		mptcp_start_tout_timer(sk);
-		__mptcp_push_pending(sk, 0);
+		__mptcp_push_pending(sk, 0, false);
 	}
 
 	/* TCP will close the subflow, as with its own orphans */
@@ -4154,7 +4198,7 @@ static void mptcp_release_cb(struct sock *sk)
 		if (flags & BIT(MPTCP_FLUSH_JOIN_LIST))
 			__mptcp_flush_join_list(sk, &join_list);
 		if (flags & BIT(MPTCP_PUSH_PENDING))
-			__mptcp_push_pending(sk, 0);
+			__mptcp_push_pending(sk, 0, false);
 		if (flags & BIT(MPTCP_RETRANSMIT))
 			__mptcp_retrans(sk);
 		if (spool_bl && __mptcp_move_skbs(sk, &skbs, &moved)) {
diff --git a/net/mptcp/protocol.h b/net/mptcp/protocol.h
index 7cdd0a7e8296..a3735383d513 100644
--- a/net/mptcp/protocol.h
+++ b/net/mptcp/protocol.h
@@ -617,6 +617,7 @@ struct mptcp_subflow_context {
 	bool	close_event_done;   /* has done the post-closed part,
 				     * protected by msk socket lock
 				     */
+	bool	check_app_limited;  /* protected by msk socket lock */
 	u32	lent_mem_frag;
 	u32	remote_nonce;
 	u32	local_nonce;
@@ -856,7 +857,8 @@ void __mptcp_subflow_fully_established(struct mptcp_sock *msk,
 				       const struct mptcp_options_received *mp_opt);
 bool __mptcp_retransmit_pending_data(struct sock *sk);
 void mptcp_check_and_set_pending(struct sock *sk);
-void __mptcp_push_pending(struct sock *sk, unsigned int flags);
+void __mptcp_push_pending(struct sock *sk, unsigned int flags,
+			  bool app_limited);
 bool mptcp_subflow_data_available(struct sock *sk);
 void __init mptcp_subflow_init(void);
 void mptcp_subflow_shutdown(struct sock *sk, struct sock *ssk, int how);
-- 
2.55.0

