Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796269817;
	b=Q1+k4rtQjNzowwcvfM+23xI+rmPYGoynd5PLk+4p6svOWVCNZq/bweUD4V8lZVcUA3wa
	 uUgGHA0kzOSBQ/UYDQo9ZE13AKyAIR6SLDSlsWP8YAlrLZW2AGNFKhzxiZ8BMa3m1f3xQ
	 a2rvE3R1QGl2eK0NjfBV50E4IlNZwFZbTr6ebfoRDVSpZUm4moCHWCuT0HudZISJ31+KV
	 s5Hde4DTmTQp/1jrL5Gm/gwF0oWr4A0owCj7MPda3Bd8QX2FBWde/QCHX0o3TZk80aUI+
	 L0/S+115vuO1VpnocloZw0yhTCmHt61TTiATzU6zd3qTzmJsgyGprio8xxknwmpV7Jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796269817;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=401QnKBGjjh1GZDo/di+HoDz5RM51wQdynKxyA6nAgI=;
	b=F/0IeNjvX5eeZuqUiFkI/ydzsf9shgzVM7jzvu7Zhgp93vg6C1VJs9ykbXtDKCFFCKjB
	 3xztojd1dHQ6o67DEo44FTovKhJzYs9vV+YBYIpKYZuQoADquSE6SbMInEHKC9E8a3iKi
	 8JsWrM+gOqRUeA0z2mIV+AaR8YaApWOiL25vcteCSHK2ez0KGjTTQqq/c9Ll2HMZ3I+HU
	 4xeUd+laSQNc2uBqA3WHnj97YvR7SjLVFEnJaMllxzgn8GPHFEWWHnKvQGlBPXtQtODUP
	 GjYR63cSJ9sMgRUCt5BS3PUqUk1tVe1LH4esECfJA+JXKfnZHEEbADdKDHE9tafV74g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aiW5I8j7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E47E606A32D
	for <mptcp@lists.linux.dev>; Thu,  3 Dec 2026 03:50:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aiW5I8j7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1519E1F00893
	for <mptcp@lists.linux.dev>; Thu,  3 Dec 2026 03:50:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796269817;
	bh=401QnKBGjjh1GZDo/di+HoDz5RM51wQdynKxyA6nAgI=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=aiW5I8j7ZmJjsA8evOK+GPBnxus6QX7mbl49sw/g+xTXdD5uLlYm4cJfp3j7mQEUx
	 XLXLagbpLJPaxdNNiGJpg6Z0PTBlX8JbpyeQvUoTDSKnwmW4pXa7sDWYeWXjkvBp6A
	 /StazXyM6VSzjLfcfKdfVSOxM+nsNQbptCsvpytDl3z0PaTxY89NJOHzECmrKkkMwI
	 xtyWKLmBxFryNUc0KUE18YJSKijDFPmMovZBPvB0gR8EH4Ivfc666eAm0XaboBK0Gc
	 +iL8AivG3Yoyf7OPeOHGU11CGUuoaKC2hwqtryC0GwQP8cIEuMsebcKh1d/AprPIWS
	 RiiXCuyIO1IwA==
From: Geliang Tang <geliang@kernel.org>
To: mptcp@lists.linux.dev
Subject: [PATCH mptcp-next v9 1/4] mptcp: track app-limited state in mptcp_sendmsg
Date: Thu,  3 Dec 2026 11:50:08 +0800
Message-ID: <c3e60721e7f0792f7860d3a8eca19803bbc1a50c.1796269554.git.tanggeliang@kylinos.cn>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1796269554.git.tanggeliang@kylinos.cn>
References: <cover.1796269554.git.tanggeliang@kylinos.cn>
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
before the data copy loop, when the send queue reflects the state from
the previous push. In __mptcp_push_pending(), if msk->app_limited is
set, call tcp_rate_check_app_limited() on each scheduled subflow before
pushing data. The subflow lock is already held, so no extra locking is
needed. This allows BBR and similar congestion controllers to ignore
rate samples taken while the connection is genuinely application-limited.

Signed-off-by: Geliang Tang <tanggeliang@kylinos.cn>
---
 net/mptcp/protocol.c | 20 ++++++++++++++++++++
 net/mptcp/protocol.h |  3 ++-
 2 files changed, 22 insertions(+), 1 deletion(-)

diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index b9c6e5a615c8..56ecb38652d9 100644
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
@@ -2112,6 +2115,20 @@ static void mptcp_rps_record_subflows(const struct mptcp_sock *msk)
 	}
 }
 
+static void mptcp_rate_check_app_limited(struct sock *sk)
+{
+	struct mptcp_sock *msk = mptcp_sk(sk);
+	unsigned long flags, cb_flags;
+
+	flags = READ_ONCE(msk->flags);
+	cb_flags = READ_ONCE(msk->cb_flags);
+
+	msk->app_limited = msk->write_seq == msk->snd_nxt &&
+			   !mptcp_send_head(sk) &&
+			   !test_bit(MPTCP_WORK_RTX, &flags) &&
+			   !test_bit(MPTCP_RETRANSMIT, &cb_flags);
+}
+
 static int mptcp_sendmsg(struct sock *sk, struct msghdr *msg, size_t len)
 {
 	struct mptcp_sock *msk = mptcp_sk(sk);
@@ -2142,6 +2159,9 @@ static int mptcp_sendmsg(struct sock *sk, struct msghdr *msg, size_t len)
 
 	timeo = sock_sndtimeo(sk, msg->msg_flags & MSG_DONTWAIT);
 
+	/* is sending application-limited? */
+	mptcp_rate_check_app_limited(sk);
+
 	if ((1 << sk->sk_state) & ~(TCPF_ESTABLISHED | TCPF_CLOSE_WAIT)) {
 		ret = sk_stream_wait_connect(sk, &timeo);
 		if (ret)
diff --git a/net/mptcp/protocol.h b/net/mptcp/protocol.h
index 7cdd0a7e8296..97c6e3281acc 100644
--- a/net/mptcp/protocol.h
+++ b/net/mptcp/protocol.h
@@ -349,7 +349,8 @@ struct mptcp_sock {
 			in_accept_queue:1,
 			free_first:1,
 			rcvspace_init:1,
-			fastclosing:1;
+			fastclosing:1,
+			app_limited:1;
 	u32		notsent_lowat;
 	int		keepalive_cnt;
 	int		keepalive_idle;
-- 
2.55.0

