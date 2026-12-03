Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796308340;
	b=A8eUwxqcFcYZY6vpkAztolkUyMGvClk+JWHAVe98pKDYE5QyrbPKu4oT5maiJJAkQQ7G
	 Nxz91PuqE7RZpitmkrVf0MUnFyD6IylZTJYdjkqZx3XiToAS+ZEdY9r1Y36G+7y4lztz5
	 DW9kv/IS9SPV6hNGfrysnww/Ujt52pfZSjvd4jPMrYdpVjL/3T69ncrX9vZ9M63IDiN92
	 kDB8YpHHGCcdCXKKmjp4ttDx5w4QO4drS2wJyd0isLn4Af2rR3E/QuH8zE9k350OErrMd
	 3+T8XisWXrq+nzW1P5sMs7YVtdv65TCteW3ckx0h/2nbHQZyy7zcPNHaGoL3Xwn3zVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796308340;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=i+G2JLP9Eg3J3nLAS1nzNq1TShk1Xc6qoUiCiT7+SW8=;
	b=fzxRXrffwQ5iCX0ue1x1pB66GW8G63VXuVTkdl9UY66nbFKh016Wd9iQ//7Ak1o2IIgD
	 9F1h4S1KE/RBKrtKczqdqVbcdC804+AdQvIphVl/WvJzNOazekZSrB/Ddj8IxI/jt6SMN
	 Ev0lWbhGlYQhrqOVfAttGuDN10a7e1ddTTDlYA3kZcUN7Hctpmh8afgWxFOmYYIPsYCPt
	 p7x/nbB+5eKTtMNIyXVHJaExp3t46IljIhwkLo94Pgi/Paku+GR7E4gf5p8H0c1CesOSi
	 XY/1IpmXg5t7phnMcEY7WeqZITBmU0HoQhf0+Vdz5iVUCM7E2cOb3lcm39XUu4Yahaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jArnZcEe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73C05606A322
	for <mptcp@lists.linux.dev>; Thu,  3 Dec 2026 14:32:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jArnZcEe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 59AC11F0089C
	for <mptcp@lists.linux.dev>; Thu,  3 Dec 2026 14:32:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796308340;
	bh=i+G2JLP9Eg3J3nLAS1nzNq1TShk1Xc6qoUiCiT7+SW8=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=jArnZcEeyRyrtcWqMDLMq4Ev6Cxclt5h/4sVqpMBXmwXCH6LFmXSPi+F9nL2ucKPh
	 DOwJxrim12ZZLvfjQBh8nwppWJS4cXUIpiw/dUJQI5hN0LxyYvA0I+nsKzHClecI1N
	 yi3Sx1+hXDDQ7SN2SwyBiENJKpbUvJa09yIgVMJJ7FGyM3KIDrwoFTgBOzBgtKLOb3
	 w3BpZRW5EYdIp3XBTzWqMaevG8Qaa9K/gbZE7FJ9srBDxGZ+6/izYixND/m5f3DMfn
	 7KVL5P+YSSoakcw2swfsWZ2HxUYH6io0oAqmyBnD6eDLz2mfCeVHcc/FeRZ+d8k3Xr
	 iH8/2z6ihm/Pg==
From: Geliang Tang <geliang@kernel.org>
To: mptcp@lists.linux.dev
Subject: [PATCH mptcp-next v11 1/4] mptcp: track app-limited state in mptcp_sendmsg
Date: Thu,  3 Dec 2026 22:32:11 +0800
Message-ID: <4fc318fc6b3764ff8ff0547f7a9d69ff707fa3b1.1796308130.git.geliang@kernel.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1796308130.git.geliang@kernel.org>
References: <cover.1796308130.git.geliang@kernel.org>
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

Add mptcp_rate_check_app_limited() that evaluates MPTCP-level conditions
(write_seq == snd_nxt, no pending dfrags, no pending retransmission)
and stores the result in msk->app_limited. Called from mptcp_sendmsg()
before the data copy loop. In __subflow_push_pending(), if
msk->app_limited is set, call tcp_rate_check_app_limited() on the
scheduled subflow. The flag is cleared in the wait_for_memory path and
on sendmsg exit, so it is evaluated once per sendmsg and later pushes
do not re-mark subflows while unsent dfrags are still queued, which
would let BBR treat non-app-limited samples as application-limited.

Signed-off-by: Geliang Tang <tanggeliang@kylinos.cn>
---
 net/mptcp/protocol.c | 25 +++++++++++++++++++++++++
 net/mptcp/protocol.h |  1 +
 2 files changed, 26 insertions(+)

diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index b9c6e5a615c8..4be1990e2a24 100644
--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -1815,6 +1815,9 @@ static int __subflow_push_pending(struct sock *sk, struct sock *ssk,
 	struct mptcp_data_frag *dfrag;
 	int len, copied = 0, err = 0;
 
+	if (msk->app_limited)
+		tcp_rate_check_app_limited(ssk);
+
 	while ((dfrag = mptcp_send_head(sk))) {
 		info->sent = dfrag->already_sent;
 		info->limit = dfrag->data_len;
@@ -2112,6 +2115,23 @@ static void mptcp_rps_record_subflows(const struct mptcp_sock *msk)
 	}
 }
 
+static void mptcp_rate_check_app_limited(struct sock *sk)
+{
+	struct mptcp_sock *msk = mptcp_sk(sk);
+	unsigned long flags;
+	bool retransmit;
+
+	flags = READ_ONCE(msk->flags);
+	mptcp_data_lock(sk);
+	retransmit = test_bit(MPTCP_RETRANSMIT, &msk->cb_flags);
+	mptcp_data_unlock(sk);
+
+	msk->app_limited = msk->write_seq == msk->snd_nxt &&
+			   !mptcp_send_head(sk) &&
+			   !test_bit(MPTCP_WORK_RTX, &flags) &&
+			   !retransmit;
+}
+
 static int mptcp_sendmsg(struct sock *sk, struct msghdr *msg, size_t len)
 {
 	struct mptcp_sock *msk = mptcp_sk(sk);
@@ -2142,6 +2162,9 @@ static int mptcp_sendmsg(struct sock *sk, struct msghdr *msg, size_t len)
 
 	timeo = sock_sndtimeo(sk, msg->msg_flags & MSG_DONTWAIT);
 
+	/* is sending application-limited? */
+	mptcp_rate_check_app_limited(sk);
+
 	if ((1 << sk->sk_state) & ~(TCPF_ESTABLISHED | TCPF_CLOSE_WAIT)) {
 		ret = sk_stream_wait_connect(sk, &timeo);
 		if (ret)
@@ -2224,6 +2247,7 @@ static int mptcp_sendmsg(struct sock *sk, struct msghdr *msg, size_t len)
 wait_for_memory:
 		sk_set_nospace(sk);
 		__mptcp_push_pending(sk, msg->msg_flags);
+		msk->app_limited = 0;
 		ret = sk_stream_wait_memory(sk, &timeo);
 		if (ret)
 			goto do_error;
@@ -2241,6 +2265,7 @@ static int mptcp_sendmsg(struct sock *sk, struct msghdr *msg, size_t len)
 	}
 
 out:
+	msk->app_limited = 0;
 	release_sock(sk);
 	return copied;
 
diff --git a/net/mptcp/protocol.h b/net/mptcp/protocol.h
index 7cdd0a7e8296..9dde6502a429 100644
--- a/net/mptcp/protocol.h
+++ b/net/mptcp/protocol.h
@@ -350,6 +350,7 @@ struct mptcp_sock {
 			free_first:1,
 			rcvspace_init:1,
 			fastclosing:1;
+	u8		app_limited:1;
 	u32		notsent_lowat;
 	int		keepalive_cnt;
 	int		keepalive_idle;
-- 
2.55.0

