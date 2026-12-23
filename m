Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798044075;
	b=1HyJaFHgpMUhuxQnJITNVEO+h8EBpUWfHpF5UV5YtkmRkzfviiJ3Rm4GAGak0HUZVw0O
	 q2xSfq1RBBwyKJcvXmfIwWx4AxwWFWoE8FsEcTnBZ3AwkFukJx+2f/UNHPxoR6NeQqxeL
	 9g7v/PPDMtQJidPN52C3eGNPKwr53wavxpdQIh60Nomn+9bKnGtrylCr4JgqMjfX2zjdt
	 kUjt4FaWHQXu7SvYKqQJ8yBPUCQ6HJ+n+dKT77wuLsDfWXI3OKGtNkMn3BWaUKAGsA6rB
	 q8JScNzxCq9zwxAJ7cMqHzGHtMLKw8vWINXXYB7YvMC9DUUKZvpuf7oL+Jlqv8YC+kA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798044075;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=oeX0N7iXLQMpA/RLCTZJLILFdr9EtPkJYbHMgObL38M=;
	b=UO8+t5QyulG/VFmIC4jXb0rqA/RZzsF3jMeOw4EiJkhMNrIVe7A3sL7kM9F8ChsIlZp9
	 T/l2s62KwEXY2MrmwiGtgo8221zW9fTmvSRZA9qIC7tZR7PVJkOT4dxEzXaRgXuBfg4uu
	 OOEAig9qibEyap7b9EXBpQ71RHfUfMcQXs2rCkB1aizuaHw7ZEk3qEpxBD+34r0t95dEw
	 GVOqi5hk2qO/SPA0hYjJfn+xAd6YxKgnChCJ5RBtOQxJTsOXG3jJarOwRy1oykgzio0Jt
	 90htx+3Vd7RJBog6QFUxGkPw4m82tRgr7Tvi8uelZ0dBEXdjUr8djWHdbb/BNKO51iA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WbuLiC4S;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F20B606A31A
	for <mptcp@lists.linux.dev>; Wed, 23 Dec 2026 16:41:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WbuLiC4S
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 99F091F000D9;
	Wed, 23 Dec 2026 16:41:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798044075;
	bh=oeX0N7iXLQMpA/RLCTZJLILFdr9EtPkJYbHMgObL38M=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=WbuLiC4SNRetfc9QIGoxe8VrbS+y9aaQ7IlIPavxoJ2nhVpLmXXqiPjhUhpmeK0n9
	 8mGF9ZvFHydS7MbtLq1vaJFFM955CAjfRmSqqMgQ2sKPcZ1/cliAqSYiYWU9hivQaq
	 jFnmKW+oHn3WR36SkPJGlyTXn7ZlgqB5hDDLhtQuZZRMjrcL2HIgjC1fH+FoxqsuX1
	 SK9jRnpZdJ2NCuQpaIRlyWpfLpWY/iSIYecg6XNLDS2k/SqbknNFSNk8jBYWJt7asc
	 XwzuLM9Na4JsT6oPUlJhNL8Labh928eCdvfnmuI6tR+Yflgn6j7BGJVlpYhjlHtum9
	 Twpuq05HwGmzw==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Wed, 23 Dec 2026 17:40:32 +0100
Subject: [PATCH mptcp-net v2 09/16] mptcp: close subflows closed while in
 the join list
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261223-mptcp-cmason-fixes-extract1-v2-9-92406df01764@kernel.org>
References: <20261223-mptcp-cmason-fixes-extract1-v2-0-92406df01764@kernel.org>
In-Reply-To: <20261223-mptcp-cmason-fixes-extract1-v2-0-92406df01764@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=2830; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=JE8TX8L6wjZ8RJWriNDE/2qbll4w+TuWNeRxGVSDi5I=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLK1f86x6TpZw8Qh7bic/6Hc5E8VqS79G/2XSSvsyHgxb
 3/0bymRjlIWBjEuBlkxRRbptsj8mc+reEu8/Cxg5rAygQxh4OIUgIkY7mX4H5FUEymz60WQ2cn4
 wwrF/CFXVNVe2q98fOzfeg1rG7nZDowM07sFF4mc2qPWuigyiKNFzdgu73Ubp+/sXdfnnzxQxdH
 ICAA=
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

If a passive MP_JOIN subflow gets established while the MPTCP socket is
owned by the user, it is added to a list, flushed when the socket is
released. If this subflow is closed in between, e.g. reset by the peer,
the worker is scheduled to close it. But if the worker is the owner of
the MPTCP socket, it can process this event before the flush, without
seeing this subflow: it is then not closed, until another subflow is.

This subflow is then still counted by the path manager. If the other
subflows had been closed before, the close timeout is also stopped when
this one is added: the connection is then kept without usable subflow,
until the application closes it.

To fix this, schedule the worker again when such a subflow is added, as
done when a subflow is closed, but also when it is refused: the reset is
then skipped.

This issue has been found by an AI code review agent, while reviewing
other patches, and confirmed with a debug patch keeping the worker busy
once, and a Packetdrill script: in the meantime, an MP_JOIN subflow is
established, then reset. Without this patch, it was still counted:

  mpj_join_list_reset.pkt:33: error executing `ss -HMni | grep -q "subflows:" && exit 1 || exit 0` command: non-zero status 1

Fixes: 3e5014909b56 ("mptcp: cleanup MPJ subflow list handling")
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
Since v4: new, for an issue found by a review agent

Note (Clashiko): a subflow in TCP_CLOSE_WAIT with an incomplete mapping
is still not closed when the checksums are used. This is not new, and
only a misbehaving peer can cause that, on its own subflow.
---
 net/mptcp/protocol.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index 72fb5433a44f..de1897928a2b 100644
--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -1120,6 +1120,7 @@ static void __mptcp_flush_join_list(struct sock *sk, struct list_head *join_list
 {
 	struct mptcp_subflow_context *tmp, *subflow;
 	struct mptcp_sock *msk = mptcp_sk(sk);
+	bool closed = false;
 
 	list_for_each_entry_safe(subflow, tmp, join_list, node) {
 		struct sock *ssk = mptcp_subflow_tcp_sock(subflow);
@@ -1128,8 +1129,14 @@ static void __mptcp_flush_join_list(struct sock *sk, struct list_head *join_list
 		list_move_tail(&subflow->node, &msk->conn_list);
 		if (!__mptcp_finish_join(msk, ssk))
 			mptcp_subflow_reset(ssk);
+		if ((1 << ssk->sk_state) & (TCPF_CLOSE | TCPF_CLOSE_WAIT))
+			closed = true;
 		unlock_sock_fast(ssk, slow);
 	}
+
+	/* the close event might have been consumed while it was queued */
+	if (closed && !test_and_set_bit(MPTCP_WORK_CLOSE_SUBFLOW, &msk->flags))
+		mptcp_schedule_work(sk);
 }
 
 static bool mptcp_rtx_timer_pending(struct sock *sk)

-- 
2.55.0

