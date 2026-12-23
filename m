Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798044076;
	b=Ah6o6obdGi5P/tGk6LQ//jcHkipURZsUMDdrG05nNLkQG7zhxbTYFWTi/t7OQVcpjvMF
	 2B7fUifxMFIas/C7QExGvmAWYLlTlsI/5JJbw2KR5LbbYUWidrjk6RWElqzP2/iJpoHDt
	 LwOeBnURHdeoJJX0Xe9kl5S3Xjq3apqvEXtlpU0/wHK9RUsQ3zgNTDV2Qq014htC6A6Rj
	 y7muyonUdhloxNbRia93mT3yXjEr8Rxxmdy8982WbVWUYSI5Rwu7uI9bISUZTqlDC2NM3
	 w/4tHnLdavvCtV+TQghA7WPWP+P07AHC4ilhNOYcSLZn2mshFyP0ndFfNfHaCj++FIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798044076;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=VmYLngoF3kfs1a3bIIka70kWwoU5nLLxPrNWTPnRKnM=;
	b=DHDXIpm2RWU4pa6NewrASiQJ9VPBARDoPjPG8U4rENiPAnigiQn5l0MJZsWvNgOCJLXt
	 qZQFy6Ju1bd0/G4FxVrNCoxoXW6h3RpxQHelaUnFRS1t4l5PogsYKCiF9v1qIMEx71x+T
	 kNwJLhYoxNz+kbG0DhUYFv1mOaiz5caryb+zaORy6ljC1oi3fS9WeAV6cW7xh18dTl8Pl
	 X0muhpkOtkBiz0vAGU1aaEWKjlY9wPi1DCEHWtClB3g/FRya7AI48SoXqLcGCS0sdue6S
	 v7rBpmVY/DJ0Jfh+F4LmFq3+Pj7xXBo/xFw0vEn3am4d8bk7XqGIypDNMI5auueN9eQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JyWUi4VO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03223606A31A
	for <mptcp@lists.linux.dev>; Wed, 23 Dec 2026 16:41:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JyWUi4VO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6C3561F000D9;
	Wed, 23 Dec 2026 16:41:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798044075;
	bh=VmYLngoF3kfs1a3bIIka70kWwoU5nLLxPrNWTPnRKnM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=JyWUi4VODxNKqtvsYNLBwZuKyx0a3TyAkrxwemePID8qnO3WHllAgykFnfLrum8r0
	 vREJHA/MN3/yn8mDBegzIV4Ux5aHcBS2o/QKPSLVDEZIivUc8gTNUWAGNLie7vI0hk
	 CGQrALVgPSotgg8mra8gP1j7/JMYja/iMN6N8BMRSawqiFKKwPhVfV31JtUyx3WnP8
	 NxyNWJvIg1LgwosdcYAtx933njwpSX+P/rwBWdLwu2B6G7Xqpf9qBXxVrCOuzoNC/i
	 XQm1XAPw7bAYGHpEAsvXkUBvmH8v3l6AhLJKABDwdpoZBD4P6A8GVtYewfBgII7GyB
	 XdBwSKgY3vOHg==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Wed, 23 Dec 2026 17:40:33 +0100
Subject: [PATCH mptcp-net v2 10/16] mptcp: detach refused MP_JOIN subflows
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
Message-Id: <20261223-mptcp-cmason-fixes-extract1-v2-10-92406df01764@kernel.org>
References: <20261223-mptcp-cmason-fixes-extract1-v2-0-92406df01764@kernel.org>
In-Reply-To: <20261223-mptcp-cmason-fixes-extract1-v2-0-92406df01764@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=2759; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=VxD8WbjDEAK3myBb5/d/jwwMPT2pMfi+CW1t4fHRGfY=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLK1f85RvKhxK+blFoF8h0vej6Okap+mrV99mfOtVcYnj
 Yifh1LYOkpZGMS4GGTFFFmk2yLzZz6v4i3x8rOAmcPKBDKEgYtTACbCe5+RYd1cKeXpWVMcOddm
 scwrkTR8cz13jTWbAFuexOcPhn4XLBn+Sn82O9gV/qYyoflwwMbqqgbZ/mvM/r8bxFZU+ddYHG1
 nBwA=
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

