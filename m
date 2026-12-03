Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796281243;
	b=r9S3D0Ov4vxd+hWY6BQT4I9ySmREQrxGUW8aU3jhPxPkVkunE0ZNYl6HFZBOaIr69tYx
	 YAnn01Fgkvzi9wiuvXiK0JVqgWkRAWyivk/AShYan++HLIc4TJu6Vh6tvbx0gnA6Bi625
	 C9VPg4VMBr2sAM7HUF+3iQzj51v8jk3J3sCCkdhCGHCFgc0ZZOlBR1uT1QpiqAtWpFu4x
	 Uo2QE16IcvNAMkLu58G2B/Q/t7+8QywPUL7BG2roVL6au4yTgGUpIkscZmwn878fEh3c/
	 K9Uurum2S6/b+CqYAlB7Bc+ZDFY9GlFfQNnJmYvlH0Z/T0Iq2m4ET9CcN0UE3Xsg5jQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796281243;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Rw706f5CAlQVZWxrZBV4oJOYhh9WM336WdGx0icLG80=;
	b=Gnhw2xBN2TzhqO6tNxGqW/+z3wS6/f7SnJnALFbe10c2wIkqpeA7ubhcipOAS81UIPxO
	 LGSmsjjN4iIjsmUkBidh1ywMWOYlTlpBEmdq0uuAVJoEDzQNlMYFSb0Z2TraTXJ+E08yC
	 0+ywAXESmuSwiqk162IqLurOGV9mvPFIpXA3XrJ5dM7lo7LnMpuIe+bGv33Bqtw++YCDq
	 11/CuMJ8sH4XsIpD86EE3oG45kldGw/XdxHlFWrHZZYTw6dFBrO6Xs1u2rzeWaZAOoPKu
	 YIyK8BE1TsFgFUF3FyiaoziGY4jCw44q8mRTlUSnIjrQymSCZXxkwnpfeM5XrnLxzUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CPYUT4ZH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F06C606A333
	for <mptcp@lists.linux.dev>; Thu,  3 Dec 2026 07:00:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CPYUT4ZH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 285651F00899
	for <mptcp@lists.linux.dev>; Thu,  3 Dec 2026 07:00:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796281243;
	bh=Rw706f5CAlQVZWxrZBV4oJOYhh9WM336WdGx0icLG80=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=CPYUT4ZHeCKIzB/2HF/TxE0ynfH9YeS0TxtRh5X2co9T54CYKdPX9IlD/CFPql8yF
	 NNk2Yi1+BvatoLNJb97siy/SGrT2lMEuEFDtWdeNMLb8YzzZ/3pim9nv5RkOsnLlM5
	 b7vjWnZZxcnqF4Tt62+JqV5IFnNj83vGrR/9+ZK2qp2BN+rFzsVH/RepV45QmKk9gj
	 bqQ6BYx/n3LHr0EkulBvhSYXbv5fwInHTuWamfQlUZdTEIBht1v16ToJWBDIcmEOS6
	 B6R6AbNxEagApAsCBnw821h3y+RyWvjMdVttgtJWFZUFMlZZBMdtt7dIbdhcDdTuWY
	 Mwhnk8BRMog5g==
From: Geliang Tang <geliang@kernel.org>
To: mptcp@lists.linux.dev
Subject: [PATCH mptcp-next v10 1/4] mptcp: track app-limited state in mptcp_sendmsg
Date: Thu,  3 Dec 2026 15:00:29 +0800
Message-ID: <3311ba5fb214546589dbeddb9051eee19201c63d.1796281059.git.tanggeliang@kylinos.cn>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1796281059.git.tanggeliang@kylinos.cn>
References: <cover.1796281059.git.tanggeliang@kylinos.cn>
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
scheduled subflow, then clear the flag so it is consumed only once.
This mirrors TCP's once-per-sendmsg check and prevents later pushes
from re-marking the subflow while unsent dfrags are still queued, which
would let BBR treat non-app-limited samples as application-limited.

Signed-off-by: Geliang Tang <tanggeliang@kylinos.cn>
---
 net/mptcp/protocol.c | 22 ++++++++++++++++++++++
 net/mptcp/protocol.h |  3 ++-
 2 files changed, 24 insertions(+), 1 deletion(-)

diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index b9c6e5a615c8..7e0bafef6735 100644
--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -1815,6 +1815,11 @@ static int __subflow_push_pending(struct sock *sk, struct sock *ssk,
 	struct mptcp_data_frag *dfrag;
 	int len, copied = 0, err = 0;
 
+	if (msk->app_limited) {
+		tcp_rate_check_app_limited(ssk);
+		msk->app_limited = 0;
+	}
+
 	while ((dfrag = mptcp_send_head(sk))) {
 		info->sent = dfrag->already_sent;
 		info->limit = dfrag->data_len;
@@ -2112,6 +2117,20 @@ static void mptcp_rps_record_subflows(const struct mptcp_sock *msk)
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
@@ -2142,6 +2161,9 @@ static int mptcp_sendmsg(struct sock *sk, struct msghdr *msg, size_t len)
 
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

