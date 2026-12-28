Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798485995;
	b=fqJHTRtC4nhvGBWgivrL+Gk7kbqZHK4UPeN6ICYLCcB3E2sK9iT9aZIjIf46lA/xl7fs
	 Eb/sn8mOU3bTMHQs6/24uGvokNslvDV9Y33AY9bcoYPUbiYNS7aA5JuO/fsLk1rkmO2Vc
	 ltez7YtPOmn0KxASEfHe3FocNUFof0r5p3rIvOfsisfg/+Y3FYKPKJLDljX6nbLU+A2Ci
	 cB+QAuLKJOagDg4b5Rz/sVpmb/4sZtjgcYp3RbQHND9pp7TBBBISnk0imf2gPSQz8VDlO
	 PAK0IzgqS1+LSq0f+G8z7BROa0JupiD3RhdxpMUCHfl9Md5grPqlOUC1qIzS7pJj6PA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798485995;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=VmYLngoF3kfs1a3bIIka70kWwoU5nLLxPrNWTPnRKnM=;
	b=qXvNQEmCnhXCq9zM05qZQiA6EsRPFgQ8zUKY7Y9jO5qP912eLIYgWQkRXsBVwKSj7iyP
	 6umTuGPfWCN3Zh6kc1zS281QE2YOmtuZQeCB4GOh7JZfrU/7E6woeRxg5xM0xeJzeSiTI
	 HwyKQkbvxVSKvv7OvvWVRf+ZLAUhrspNxGBg2t1Mq22Q7Uvv+ZNI9s+z1/tZWFb/pVagy
	 6l1qOeEBnb2g0bfaVXvaw2K00zvMmv5wsiCrWnsXOX938o5bndR1MvjiWPbJC5zLQGgny
	 6kN7DDa9UPQrndhP7sJgf05I597Qb9gY+aiOLYrIHQQqlpj3OCsvNbIdgByVggOW2+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZEyM3F2N;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7617606A31F
	for <mptcp@lists.linux.dev>; Mon, 28 Dec 2026 19:26:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZEyM3F2N
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5F4BD1F000DA;
	Mon, 28 Dec 2026 19:26:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798485994;
	bh=VmYLngoF3kfs1a3bIIka70kWwoU5nLLxPrNWTPnRKnM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=ZEyM3F2NzWbybS4ucFlOdf/2hsXFIF1XZKZg821pVFCqIjtZJYNlYlLSsMYikl9pb
	 dqzWN1Y4WPFzhMfbb3tnuRn8yC5n8Z+sl1NV+zulpX1Te0HA4HbhARtvEpNPc3EsBw
	 hGl+D68X6CS56eF2SMX/xCZbVqWvwEE50/PSaKLvmZ3wZMxgRnwMgDSg76JQ/zrOov
	 A4TviBYYbdU0wvLNJO5e1rrhCZD3bueG6IE6th5pGSR3ywJUQLhaTEp+xCsuCzIXLl
	 ho9pTPd74fOaEfa57LtkdEVIvFwt0SsWHjHa6fvhS3sfp5OH/sdjwBOxv27Psf1Pmt
	 ufPlZEMc1A0WA==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Mon, 28 Dec 2026 20:25:53 +0100
Subject: [PATCH mptcp-net v4 11/19] mptcp: detach refused MP_JOIN subflows
 from the socket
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
Message-Id: <20261228-mptcp-cmason-fixes-extract1-v4-11-de3bfa0879d9@kernel.org>
References: <20261228-mptcp-cmason-fixes-extract1-v4-0-de3bfa0879d9@kernel.org>
In-Reply-To: <20261228-mptcp-cmason-fixes-extract1-v4-0-de3bfa0879d9@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=2759; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=VxD8WbjDEAK3myBb5/d/jwwMPT2pMfi+CW1t4fHRGfY=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLKNtt/8kMD2V393/8bQTMaQ5EkxIbuWcAu8UhRLTOY0/
 fVkld/RjlIWBjEuBlkxRRbptsj8mc+reEu8/Cxg5rAygQxh4OIUgIlYsTH8s7eJXZL/3JnPN+hx
 qkrUtKjAD2+X5v7YXnC64Y7Cok/+LYwMq8r40xPf/pOfxNl5SNv61Mb+Z/56dzZOE8v8av3OKy2
 LGQA=
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

Since the commit mentioned below, a passive MP_JOIN subflow added to the
join list, while the MPTCP socket is owned by the user, is attached to
this socket. If close() owns it, this subflow is not detached with the
other ones, then refused when flushing the list at the end of close():
it keeps pointing to the released socket, until the worker closes it.
Accessing this socket via this subflow in the meantime would be a
use-after-free.

To fix this, detach such subflows when they are refused.

This issue has been found by an AI code review agent (Sashiko), while
reviewing "mptcp: close the subflows from the join list", and confirmed
with a debug patch keeping the MPTCP socket locked in close(), and a
Packetdrill script: in the meantime, an MP_JOIN subflow is established,
while another subflow keeps the connection open. Without this patch,
the worker found this refused subflow still attached to the released
socket.

Fixes: e777a7fb06b1 ("mptcp: grafting MPJ subflow earlier")
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
Changes in v2: use RCU_INIT_POINTER(), and clearer comment. (Clashiko,
    Sashiko)
Since v4: new, for an issue spotted by Sashiko

Note (Clashiko): two other issues, not new, and without real impact, are
fixed by patches for mptcp-next: "mptcp: reset the inode of the subflows
on close" and "mptcp: graft subflows queued during accept()".
---
 net/mptcp/protocol.c | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index de1897928a2b..db4f31f8ffed 100644
--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -1127,8 +1127,14 @@ static void __mptcp_flush_join_list(struct sock *sk, struct list_head *join_list
 		bool slow = lock_sock_fast(ssk);
 
 		list_move_tail(&subflow->node, &msk->conn_list);
-		if (!__mptcp_finish_join(msk, ssk))
+		if (!__mptcp_finish_join(msk, ssk)) {
+			/* if grafted when queued: not orphaned by close() */
+			write_lock_bh(&ssk->sk_callback_lock);
+			sk_set_socket(ssk, NULL);
+			RCU_INIT_POINTER(ssk->sk_wq, NULL);
+			write_unlock_bh(&ssk->sk_callback_lock);
 			mptcp_subflow_reset(ssk);
+		}
 		if ((1 << ssk->sk_state) & (TCPF_CLOSE | TCPF_CLOSE_WAIT))
 			closed = true;
 		unlock_sock_fast(ssk, slow);
@@ -4395,9 +4401,7 @@ bool mptcp_finish_join(struct sock *ssk)
 			list_add_tail(&subflow->node, &msk->join_list);
 			__set_bit(MPTCP_FLUSH_JOIN_LIST, &msk->cb_flags);
 
-			/* In case of later failures, __mptcp_flush_join_list()
-			 * will properly orphan the ssk via mptcp_close_ssk().
-			 */
+			/* if refused, detached by __mptcp_flush_join_list() */
 			mptcp_sock_check_graft(parent, ssk);
 		}
 	}

-- 
2.55.0

